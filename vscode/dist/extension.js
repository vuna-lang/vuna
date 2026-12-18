/* vuna VS Code extension - simplified from src/extension.ts */
'use strict';
const vscode = require('vscode');
const { execFile } = require('node:child_process');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { promisify } = require('node:util');
const execFileAsync = promisify(execFile);
const LANGUAGE_ID = 'vuna';
const OUTPUT_CHANNEL_NAME = 'Vuna';
const BUILD_TERMINAL_NAME = 'vuna build';
const RUN_TERMINAL_NAME = 'vuna run';
const DEFAULT_TIMEOUT_MS = 120000;
let outputChannel;
let buildTerminal;
let runTerminal;
function activate(context) {
  outputChannel = vscode.window.createOutputChannel(OUTPUT_CHANNEL_NAME);
  context.subscriptions.push(outputChannel, vscode.window.onDidCloseTerminal((terminal) => {
    if (terminal === buildTerminal) buildTerminal = undefined;
    if (terminal === runTerminal) runTerminal = undefined;
  }), vscode.commands.registerCommand('vuna.checkFile', () => checkActiveFile()), vscode.commands.registerCommand('vuna.buildPackage', (resource) => buildPackage(resource)), vscode.commands.registerCommand('vuna.runPackage', (resource) => runPackage(resource)), vscode.commands.registerCommand('vuna.showVersion', () => showVersion()));
  log('[vuna] extension activated');
}
function deactivate() { outputChannel = undefined; buildTerminal = undefined; runTerminal = undefined; }
function log(message) { outputChannel?.appendLine(message); }
function errorMessage(error) { return error instanceof Error ? error.message : String(error); }
function binaryName() { return process.platform === 'win32' ? 'vuna.exe' : 'vuna'; }
function primaryWorkspaceFolder() {
  const folders = vscode.workspace.workspaceFolders;
  if (!folders || folders.length === 0) return undefined;
  const activeUri = vscode.window.activeTextEditor?.document.uri;
  if (activeUri) { const folder = vscode.workspace.getWorkspaceFolder(activeUri); if (folder) return folder; }
  return folders[0];
}
function expandPath(value) {
  let expanded = value;
  if (expanded === '~' || expanded.startsWith('~/') || expanded.startsWith('~\\')) expanded = path.join(os.homedir(), expanded.slice(1));
  if (path.isAbsolute(expanded)) return expanded;
  const workspace = primaryWorkspaceFolder();
  return path.resolve(workspace ? workspace.uri.fsPath : process.cwd(), expanded);
}
function isExecutable(file) {
  try { const stat = fs.statSync(file); if (!stat.isFile()) return false; if (process.platform !== 'win32') fs.accessSync(file, fs.constants.X_OK); return true; } catch { return false; }
}
function isDirectory(file) { try { return fs.statSync(file).isDirectory(); } catch { return false; } }
function resolveBasePath() {
  const configured = vscode.workspace.getConfiguration('vuna').get('basePath', '').trim();
  if (!configured) return undefined;
  const resolved = expandPath(configured);
  return isDirectory(resolved) ? resolved : undefined;
}
function childEnvironment() {
  const env = { ...process.env };
  const basePath = resolveBasePath();
  if (basePath) env.VUNA_BASE = basePath;
  return env;
}
async function probe(command) {
  try {
    const { stdout, stderr } = await execFileAsync(command, ['--version'], { timeout: 10000, windowsHide: true, env: childEnvironment(), encoding: 'utf8' });
    const detail = `${stdout}${stderr}`.trim();
    const match = /\b(?:v)?(\d+\.\d+\.\d+)\b/.exec(detail);
    return { exists: true, version: match?.[1] ?? detail };
  } catch (error) {
    if (error.code === 'ENOENT' || error.code === 'EACCES') return { exists: false };
    return { exists: true, version: `${error.stdout ?? ''}${error.stderr ?? ''}`.trim() || undefined };
  }
}
async function resolveCli() {
  const configured = vscode.workspace.getConfiguration('vuna').get('cliPath', '').trim();
  if (configured) {
    const command = expandPath(configured);
    if (!isExecutable(command)) throw new Error(`vuna.cliPath is not an executable: ${command}`);
    const result = await probe(command);
    return { command, origin: 'setting', version: result.version };
  }
  const fromPath = await probe(binaryName());
  if (fromPath.exists) return { command: binaryName(), origin: 'path', version: fromPath.version };
  const workspace = primaryWorkspaceFolder();
  if (workspace) {
    const root = workspace.uri.fsPath;
    for (const candidate of [
      { command: path.join(root, 'result', 'bin', binaryName()), origin: 'workspace' },
      { command: path.join(root, '..', 'result', 'bin', binaryName()), origin: 'parent' },
    ]) {
      if (!isExecutable(candidate.command)) continue;
      const result = await probe(candidate.command);
      return { command: candidate.command, origin: candidate.origin, version: result.version };
    }
  }
  throw new Error('could not find the vuna executable. Set "vuna.cliPath" or run `nix build .#vuna --out-link result` from the workspace root.');
}
async function runVuna(args) {
  const resolution = await resolveCli();
  const cwd = primaryWorkspaceFolder()?.uri.fsPath ?? process.cwd();
  log(`[vuna] $ ${resolution.command} ${args.join(' ')}`);
  try {
    const { stdout, stderr } = await execFileAsync(resolution.command, args, { cwd, env: childEnvironment(), timeout: DEFAULT_TIMEOUT_MS, maxBuffer: 64 * 1024 * 1024, windowsHide: true, encoding: 'utf8' });
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    return { code: 0, stdout, stderr };
  } catch (error) {
    if (error.code === 'ENOENT') throw new Error(`cannot execute ${resolution.command}: no such file`);
    const stdout = typeof error.stdout === 'string' ? error.stdout : '';
    const stderr = typeof error.stderr === 'string' ? error.stderr : '';
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    if (typeof error.code === 'number') return { code: error.code, stdout, stderr };
    throw new Error(error.message ?? String(error));
  }
}
function activeVunaEditor() {
  const editor = vscode.window.activeTextEditor;
  if (!editor || editor.document.languageId !== LANGUAGE_ID) { void vscode.window.showWarningMessage('Vuna: open a .vuna file first.'); return undefined; }
  return editor;
}
async function checkActiveFile() {
  const editor = activeVunaEditor();
  if (!editor) return;
  try {
    const result = await runVuna(['check', editor.document.uri.fsPath]);
    if (result.code === 0) void vscode.window.showInformationMessage('Vuna: check passed.');
    else { outputChannel?.show(true); void vscode.window.showWarningMessage(`Vuna: check failed (exit code ${result.code}); see the "Vuna" output channel.`); }
  } catch (error) { outputChannel?.show(true); log(`[vuna] ${errorMessage(error)}`); void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`); }
}
function findPackageDir(resource) {
  let start = resource?.fsPath;
  if (!start) start = vscode.window.activeTextEditor?.document.uri.fsPath;
  if (!start) start = primaryWorkspaceFolder()?.uri.fsPath;
  if (!start) return undefined;
  try { if (!fs.statSync(start).isDirectory()) start = path.dirname(start); } catch { start = path.dirname(start); }
  let dir = start;
  for (;;) {
    if (fs.existsSync(path.join(dir, 'vuna.toml'))) return dir;
    const parent = path.dirname(dir);
    if (parent === dir) return undefined;
    dir = parent;
  }
}
function quoteShell(value) { if (process.platform === 'win32') return `"${value.replace(/"/g, '""')}"`; return `'${value.replace(/'/g, `'\\''`)}'`; }
async function buildPackage(resource) {
  const packageDir = findPackageDir(resource);
  if (!packageDir) { void vscode.window.showWarningMessage('Vuna: no vuna.toml found for this file.'); return; }
  let resolution;
  try { resolution = await resolveCli(); } catch (error) { void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`); return; }
  if (!buildTerminal) buildTerminal = vscode.window.createTerminal({ name: BUILD_TERMINAL_NAME, cwd: packageDir });
  buildTerminal.show(false);
  const commandLine = [quoteShell(resolution.command), 'build', quoteShell(packageDir)].join(' ');
  log(`[vuna] terminal: ${commandLine}`);
  buildTerminal.sendText(commandLine, true);
}
async function runPackage(resource) {
  const packageDir = findPackageDir(resource);
  if (!packageDir) { void vscode.window.showWarningMessage('Vuna: no vuna.toml found for this file.'); return; }
  let resolution;
  try { resolution = await resolveCli(); } catch (error) { void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`); return; }
  if (!runTerminal) runTerminal = vscode.window.createTerminal({ name: RUN_TERMINAL_NAME, cwd: packageDir });
  runTerminal.show(false);
  const commandLine = [quoteShell(resolution.command), 'run', quoteShell(packageDir)].join(' ');
  log(`[vuna] terminal: ${commandLine}`);
  runTerminal.sendText(commandLine, true);
}
async function showVersion() {
  try {
    const resolution = await resolveCli();
    const info = [`command: ${resolution.command} (${resolution.origin})`, `version: ${resolution.version ?? 'unknown'}`, `VUNA_BASE: ${resolveBasePath() ?? '(not set)'}`, `VS Code: ${vscode.version}`].join('\n');
    log(`[vuna] version information:\n${info}`);
    void vscode.window.showInformationMessage(`Vuna ${resolution.version ?? '(unknown version)'} - ${resolution.command}`);
  } catch (error) { outputChannel?.show(true); log(`[vuna] ${errorMessage(error)}`); void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`); }
}
module.exports = { activate, deactivate };
