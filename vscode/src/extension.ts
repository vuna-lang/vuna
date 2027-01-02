// Vuna VS Code extension: language registration, TextMate grammar wiring and CLI
// commands (`vuna check`, `vuna build`). The extension has no language
// server; the `vuna` executable is resolved lazily from `vuna.cliPath`, then PATH,
// then `<workspace>/result/bin/vuna` and `<workspace>/../result/bin/vuna`.

import { execFile } from 'node:child_process';
import * as fs from 'node:fs';
import * as os from 'node:os';
import * as path from 'node:path';
import { promisify } from 'node:util';

import * as vscode from 'vscode';

import { collectOutline, type OutlineKind, type OutlineNode } from './outline';

const execFileAsync = promisify(execFile) as (
  file: string,
  args: readonly string[],
  options: {
    cwd?: string;
    env?: NodeJS.ProcessEnv;
    timeout?: number;
    maxBuffer?: number;
    windowsHide?: boolean;
    encoding: 'utf8';
  },
) => Promise<{ stdout: string; stderr: string }>;

const LANGUAGE_ID = 'vuna';
const OUTPUT_CHANNEL_NAME = 'Vuna';
const BUILD_TERMINAL_NAME = 'vuna build';
const DEFAULT_TIMEOUT_MS = 120_000;

let outputChannel: vscode.OutputChannel | undefined;
let buildTerminal: vscode.Terminal | undefined;

interface CliResolution {
  command: string;
  origin: 'setting' | 'path' | 'workspace' | 'parent';
  version?: string;
}

interface ExecResult {
  code: number;
  stdout: string;
  stderr: string;
}

function outlineSymbolKind(kind: OutlineKind): vscode.SymbolKind {
  switch (kind) {
    case 'data':
      return vscode.SymbolKind.Enum;
    case 'newtype':
    case 'record':
      return vscode.SymbolKind.Struct;
    case 'class':
    case 'effect':
      return vscode.SymbolKind.Interface;
    case 'instance':
      return vscode.SymbolKind.Object;
    case 'axiom':
      return vscode.SymbolKind.Constant;
    case 'macro':
    case 'function':
      return vscode.SymbolKind.Function;
    case 'constructor':
      return vscode.SymbolKind.Constructor;
    case 'field':
      return vscode.SymbolKind.Field;
    case 'method':
    case 'operation':
      return vscode.SymbolKind.Method;
  }
}

function toDocumentSymbol(node: OutlineNode): vscode.DocumentSymbol {
  const range = new vscode.Range(node.startLine, node.startChar, node.endLine, node.endChar);
  const selectionRange = new vscode.Range(node.startLine, node.nameStart, node.startLine, node.nameEnd);
  const symbol = new vscode.DocumentSymbol(
    node.name,
    '',
    outlineSymbolKind(node.kind),
    range,
    selectionRange,
  );
  symbol.children = node.children.map(toDocumentSymbol);
  return symbol;
}

const outlineProvider: vscode.DocumentSymbolProvider = {
  provideDocumentSymbols(document) {
    return collectOutline(document.getText()).map(toDocumentSymbol);
  },
};

export function activate(context: vscode.ExtensionContext): void {
  outputChannel = vscode.window.createOutputChannel(OUTPUT_CHANNEL_NAME);
  context.subscriptions.push(
    outputChannel,
    vscode.window.onDidCloseTerminal((terminal) => {
      if (terminal === buildTerminal) buildTerminal = undefined;
    }),
    vscode.commands.registerCommand('vuna.checkFile', () => checkActiveFile()),
    vscode.commands.registerCommand('vuna.buildPackage', (resource?: vscode.Uri) =>
      buildPackage(resource),
    ),
    vscode.commands.registerCommand('vuna.showVersion', () => showVersion()),
    vscode.languages.registerDocumentSymbolProvider({ language: LANGUAGE_ID }, outlineProvider),
  );
  log('[vuna] extension activated');
}

export function deactivate(): void {
  outputChannel = undefined;
  buildTerminal = undefined;
}

function log(message: string): void {
  outputChannel?.appendLine(message);
}

function errorMessage(error: unknown): string {
  return error instanceof Error ? error.message : String(error);
}

function binaryName(): string {
  return process.platform === 'win32' ? 'vuna.exe' : 'vuna';
}

function primaryWorkspaceFolder(): vscode.WorkspaceFolder | undefined {
  const folders = vscode.workspace.workspaceFolders;
  if (!folders || folders.length === 0) return undefined;
  const activeUri = vscode.window.activeTextEditor?.document.uri;
  if (activeUri) {
    const folder = vscode.workspace.getWorkspaceFolder(activeUri);
    if (folder) return folder;
  }
  return folders[0];
}

function expandPath(value: string): string {
  let expanded = value;
  if (expanded === '~' || expanded.startsWith('~/') || expanded.startsWith('~\\')) {
    expanded = path.join(os.homedir(), expanded.slice(1));
  }
  if (path.isAbsolute(expanded)) return expanded;
  const workspace = primaryWorkspaceFolder();
  return path.resolve(workspace ? workspace.uri.fsPath : process.cwd(), expanded);
}

function isExecutable(file: string): boolean {
  try {
    const stat = fs.statSync(file);
    if (!stat.isFile()) return false;
    if (process.platform !== 'win32') fs.accessSync(file, fs.constants.X_OK);
    return true;
  } catch {
    return false;
  }
}

function childEnvironment(): NodeJS.ProcessEnv {
  return { ...process.env };
}

async function probe(command: string): Promise<{ exists: boolean; version?: string }> {
  try {
    const { stdout, stderr } = await execFileAsync(command, ['--version'], {
      timeout: 10_000,
      windowsHide: true,
      env: childEnvironment(),
      encoding: 'utf8',
    });
    const detail = `${stdout}${stderr}`.trim();
    const match = /\b(?:v)?(\d+\.\d+\.\d+)\b/.exec(detail);
    return { exists: true, version: match?.[1] ?? detail };
  } catch (error) {
    const failure = error as { code?: number | string; stdout?: string; stderr?: string };
    if (failure.code === 'ENOENT' || failure.code === 'EACCES') return { exists: false };
    return { exists: true, version: `${failure.stdout ?? ''}${failure.stderr ?? ''}`.trim() || undefined };
  }
}

async function resolveCli(): Promise<CliResolution> {
  const configured = vscode.workspace
    .getConfiguration('vuna')
    .get<string>('cliPath', '')
    .trim();
  if (configured) {
    const command = expandPath(configured);
    if (!isExecutable(command)) {
      throw new Error(`vuna.cliPath is not an executable: ${command}`);
    }
    const result = await probe(command);
    return { command, origin: 'setting', version: result.version };
  }

  const fromPath = await probe(binaryName());
  if (fromPath.exists) {
    return { command: binaryName(), origin: 'path', version: fromPath.version };
  }

  const workspace = primaryWorkspaceFolder();
  if (workspace) {
    const root = workspace.uri.fsPath;
    for (const candidate of [
      { command: path.join(root, 'result', 'bin', binaryName()), origin: 'workspace' as const },
      { command: path.join(root, '..', 'result', 'bin', binaryName()), origin: 'parent' as const },
    ]) {
      if (!isExecutable(candidate.command)) continue;
      const result = await probe(candidate.command);
      return { command: candidate.command, origin: candidate.origin, version: result.version };
    }
  }

  throw new Error(
    'could not find the vuna executable. Set "vuna.cliPath" or run ' +
      '`nix build .#src-vuna --out-link result` from the workspace root.',
  );
}

async function runVuna(args: string[]): Promise<ExecResult> {
  const resolution = await resolveCli();
  const cwd = primaryWorkspaceFolder()?.uri.fsPath ?? process.cwd();
  log(`[vuna] $ ${resolution.command} ${args.join(' ')}`);
  try {
    const { stdout, stderr } = await execFileAsync(resolution.command, args, {
      cwd,
      env: childEnvironment(),
      timeout: DEFAULT_TIMEOUT_MS,
      maxBuffer: 64 * 1024 * 1024,
      windowsHide: true,
      encoding: 'utf8',
    });
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    return { code: 0, stdout, stderr };
  } catch (error) {
    const failure = error as {
      code?: number | string;
      stdout?: string;
      stderr?: string;
      message?: string;
    };
    if (failure.code === 'ENOENT') {
      throw new Error(`cannot execute ${resolution.command}: no such file`);
    }
    const stdout = typeof failure.stdout === 'string' ? failure.stdout : '';
    const stderr = typeof failure.stderr === 'string' ? failure.stderr : '';
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    if (typeof failure.code === 'number') {
      return { code: failure.code, stdout, stderr };
    }
    throw new Error(failure.message ?? String(error));
  }
}

function activeVunaEditor(): vscode.TextEditor | undefined {
  const editor = vscode.window.activeTextEditor;
  if (!editor || editor.document.languageId !== LANGUAGE_ID) {
    void vscode.window.showWarningMessage('Vuna: open a .vuna file first.');
    return undefined;
  }
  return editor;
}

async function checkActiveFile(): Promise<void> {
  const editor = activeVunaEditor();
  if (!editor) return;
  try {
    const result = await runVuna(['check', editor.document.uri.fsPath]);
    if (result.code === 0) {
      void vscode.window.showInformationMessage('Vuna: check passed.');
    } else {
      outputChannel?.show(true);
      void vscode.window.showWarningMessage(
        `Vuna: check failed (exit code ${result.code}); see the "Vuna" output channel.`,
      );
    }
  } catch (error) {
    outputChannel?.show(true);
    log(`[vuna] ${errorMessage(error)}`);
    void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`);
  }
}

function findPackageDir(resource?: vscode.Uri): string | undefined {
  let start = resource?.fsPath;
  if (!start) start = vscode.window.activeTextEditor?.document.uri.fsPath;
  if (!start) start = primaryWorkspaceFolder()?.uri.fsPath;
  if (!start) return undefined;
  try {
    if (!fs.statSync(start).isDirectory()) start = path.dirname(start);
  } catch {
    start = path.dirname(start);
  }
  let dir = start;
  for (;;) {
    if (fs.existsSync(path.join(dir, 'vuna.toml'))) return dir;
    const parent = path.dirname(dir);
    if (parent === dir) return undefined;
    dir = parent;
  }
}

function quoteShell(value: string): string {
  if (process.platform === 'win32') return `"${value.replace(/"/g, '""')}"`;
  return `'${value.replace(/'/g, `'\\''`)}'`;
}

async function buildPackage(resource?: vscode.Uri): Promise<void> {
  const packageDir = findPackageDir(resource);
  if (!packageDir) {
    void vscode.window.showWarningMessage('Vuna: no vuna.toml found for this file.');
    return;
  }
  let resolution: CliResolution;
  try {
    resolution = await resolveCli();
  } catch (error) {
    void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`);
    return;
  }
  if (!buildTerminal) {
    buildTerminal = vscode.window.createTerminal({ name: BUILD_TERMINAL_NAME, cwd: packageDir });
  }
  buildTerminal.show(false);
  const activeUri = vscode.window.activeTextEditor?.document.uri;
  const active = activeUri?.fsPath;
  const activeDir = activeUri ? findPackageDir(activeUri) : undefined;
  const entry =
    active && active.endsWith('.vuna') && activeDir === packageDir
      ? active
      : path.join(packageDir, 'apps', 'Main.vuna');
  const manifest = fs.existsSync(path.join(packageDir, 'vuna.toml'))
    ? fs.readFileSync(path.join(packageDir, 'vuna.toml'), 'utf8')
    : '';
  const nameMatch = /\[package\][\s\S]*?^\s*name\s*=\s*"([^"]+)"/m.exec(manifest);
  const out = path.join(packageDir, '.output', 'bin', nameMatch?.[1] ?? 'app');
  const commandLine = [
    quoteShell(resolution.command),
    'build',
    quoteShell(entry),
    '--root',
    quoteShell(packageDir),
    '-o',
    quoteShell(out),
  ].join(' ');
  log(`[vuna] terminal: ${commandLine}`);
  buildTerminal.sendText(commandLine, true);
}

async function showVersion(): Promise<void> {
  try {
    const resolution = await resolveCli();
    const info = [
      `command: ${resolution.command} (${resolution.origin})`,
      `version: ${resolution.version ?? 'unknown'}`,
      `VS Code: ${vscode.version}`,
    ].join('\n');
    log(`[vuna] version information:\n${info}`);
    void vscode.window.showInformationMessage(`Vuna ${resolution.version ?? '(unknown version)'} - ${resolution.command}`);
  } catch (error) {
    outputChannel?.show(true);
    log(`[vuna] ${errorMessage(error)}`);
    void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`);
  }
}
