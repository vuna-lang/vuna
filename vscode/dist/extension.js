/* vuna VS Code extension - built from src/extension.ts by scripts/build.mjs */
"use strict";
var __create = Object.create;
var __defProp = Object.defineProperty;
var __getOwnPropDesc = Object.getOwnPropertyDescriptor;
var __getOwnPropNames = Object.getOwnPropertyNames;
var __getProtoOf = Object.getPrototypeOf;
var __hasOwnProp = Object.prototype.hasOwnProperty;
var __export = (target, all) => {
  for (var name in all)
    __defProp(target, name, { get: all[name], enumerable: true });
};
var __copyProps = (to, from, except, desc) => {
  if (from && typeof from === "object" || typeof from === "function") {
    for (let key of __getOwnPropNames(from))
      if (!__hasOwnProp.call(to, key) && key !== except)
        __defProp(to, key, { get: () => from[key], enumerable: !(desc = __getOwnPropDesc(from, key)) || desc.enumerable });
  }
  return to;
};
var __toESM = (mod, isNodeMode, target) => (target = mod != null ? __create(__getProtoOf(mod)) : {}, __copyProps(
  // If the importer is in node compatibility mode or this is not an ESM
  // file that has been converted to a CommonJS file using a Babel-
  // compatible transform (i.e. "__esModule" has not been set), then set
  // "default" to the CommonJS "module.exports" for node compatibility.
  isNodeMode || !mod || !mod.__esModule ? __defProp(target, "default", { value: mod, enumerable: true }) : target,
  mod
));
var __toCommonJS = (mod) => __copyProps(__defProp({}, "__esModule", { value: true }), mod);

// src/extension.ts
var extension_exports = {};
__export(extension_exports, {
  activate: () => activate,
  deactivate: () => deactivate
});
module.exports = __toCommonJS(extension_exports);
var import_node_child_process = require("node:child_process");
var fs = __toESM(require("node:fs"));
var os = __toESM(require("node:os"));
var path = __toESM(require("node:path"));
var import_node_util = require("node:util");
var vscode = __toESM(require("vscode"));

// src/outline.ts
var ID_START = /[A-Za-z_]/;
var ID_CHAR = /[A-Za-z0-9_']/;
var OP_CHARS = "!$%&*+-./<=>?@\\^|~:";
var DECLARATION_KEYWORDS = /* @__PURE__ */ new Set([
  "data",
  "newtype",
  "record",
  "class",
  "instance",
  "axiom",
  "effect",
  "macro"
]);
function isIdStart(ch) {
  return ch !== void 0 && ID_START.test(ch);
}
function isIdChar(ch) {
  return ch !== void 0 && ID_CHAR.test(ch);
}
function isOpChar(ch) {
  return ch !== void 0 && OP_CHARS.includes(ch);
}
function skipSpaces(text, pos) {
  let i = pos;
  while (i < text.length && (text[i] === " " || text[i] === "	")) i += 1;
  return i;
}
function maskLine(line, state) {
  const out = new Array(line.length).fill(" ");
  let i = 0;
  while (i < line.length) {
    if (state.blockDepth > 0) {
      if (line.startsWith("{-", i)) {
        state.blockDepth += 1;
        i += 2;
      } else if (line.startsWith("-}", i)) {
        state.blockDepth -= 1;
        i += 2;
      } else {
        i += 1;
      }
      continue;
    }
    if (state.triple) {
      if (line.startsWith('"""', i)) {
        state.triple = false;
        i += 3;
      } else if (line[i] === "\\") {
        i += 2;
      } else {
        i += 1;
      }
      continue;
    }
    if (state.inString) {
      if (line[i] === "\\") {
        i += 2;
      } else if (line[i] === '"') {
        state.inString = false;
        i += 1;
      } else {
        i += 1;
      }
      continue;
    }
    if (line.startsWith("--", i)) break;
    if (line.startsWith("{-", i)) {
      state.blockDepth = 1;
      i += 2;
      continue;
    }
    if (line.startsWith('"""', i)) {
      state.triple = true;
      i += 3;
      continue;
    }
    if (line[i] === '"') {
      state.inString = true;
      i += 1;
      continue;
    }
    out[i] = line[i];
    i += 1;
  }
  state.inString = false;
  return out.join("");
}
function bracketDelta(code, depth) {
  let next = depth;
  for (const ch of code) {
    if (ch === "(" || ch === "[" || ch === "{") next += 1;
    else if (ch === ")" || ch === "]" || ch === "}") next = Math.max(0, next - 1);
  }
  return next;
}
function readDeclName(text, pos, allowBareOperator) {
  let start = skipSpaces(text, pos);
  if (start >= text.length) return void 0;
  if (text[start] === "(") {
    let i = skipSpaces(text, start + 1);
    const opStart = i;
    while (i < text.length && isOpChar(text[i])) i += 1;
    if (i === opStart) return void 0;
    const endOp = i;
    i = skipSpaces(text, i);
    if (text[i] !== ")") return void 0;
    return { name: text.slice(opStart, endOp), start, end: i + 1, next: i + 1 };
  }
  if (isIdStart(text[start])) {
    let i = start;
    while (i < text.length && isIdChar(text[i])) i += 1;
    while (i + 1 < text.length && text[i] === "." && isIdStart(text[i + 1])) {
      i += 1;
      while (i < text.length && isIdChar(text[i])) i += 1;
    }
    return { name: text.slice(start, i), start, end: i, next: i };
  }
  if (allowBareOperator && isOpChar(text[start])) {
    let i = start;
    while (i < text.length && isOpChar(text[i])) i += 1;
    return { name: text.slice(start, i), start, end: i, next: i };
  }
  return void 0;
}
function stripModifiers(code, start) {
  let pos = start;
  for (; ; ) {
    const match = /^(export|abstract|opaque|transparent|linear)\b/.exec(code.slice(pos));
    if (!match) break;
    const after = pos + match[0].length;
    if (after >= code.length || code[after] !== " " && code[after] !== "	") break;
    const rest = code.slice(after).trimStart();
    if (match[1] === "export" && (rest.startsWith(":") || rest.startsWith("="))) break;
    pos = skipSpaces(code, after);
  }
  return pos;
}
function findAssignment(code, start) {
  let depth = 0;
  for (let i = start; i < code.length; i += 1) {
    const ch = code[i];
    if (ch === "(" || ch === "[" || ch === "{") {
      depth += 1;
      continue;
    }
    if (ch === ")" || ch === "]" || ch === "}") {
      depth = Math.max(0, depth - 1);
      continue;
    }
    if (ch !== "=" || depth !== 0) continue;
    const prev = i > 0 ? code[i - 1] : " ";
    const next = i + 1 < code.length ? code[i + 1] : " ";
    if (isOpChar(prev) || next === "=" || next === ">") continue;
    return i;
  }
  return -1;
}
function findWord(code, word, start) {
  let depth = 0;
  for (let i = start; i < code.length; i += 1) {
    const ch = code[i];
    if (ch === "(" || ch === "[" || ch === "{") depth += 1;
    else if (ch === ")" || ch === "]" || ch === "}") depth = Math.max(0, depth - 1);
    if (depth !== 0 || !code.startsWith(word, i)) continue;
    const before = i > 0 ? code[i - 1] : " ";
    const after = i + word.length < code.length ? code[i + word.length] : " ";
    if (isIdChar(before) || isIdChar(after)) continue;
    return i;
  }
  return -1;
}
function parseTopLevelHead(code) {
  if (!code || code[0] === " " || code[0] === "	" || code.trim().length === 0) return void 0;
  let pos = stripModifiers(code, 0);
  const kwMatch = /^[A-Za-z_][A-Za-z0-9_']*/.exec(code.slice(pos));
  if (kwMatch && DECLARATION_KEYWORDS.has(kwMatch[0])) {
    const keyword = kwMatch[0];
    pos += kwMatch[0].length;
    if (keyword === "instance") {
      const whereAt = findWord(code, "where", pos);
      const headerEnd = whereAt >= 0 ? whereAt : code.length;
      const header = code.slice(pos, headerEnd).trim();
      const first = skipSpaces(code, pos);
      let end = headerEnd;
      while (end > first && (code[end - 1] === " " || code[end - 1] === "	")) end -= 1;
      return {
        name: header.length > 0 ? header : "instance",
        kind: "instance",
        nameStart: first,
        nameEnd: end
      };
    }
    if (keyword === "class") {
      const whereAt = findWord(code, "where", pos);
      const headerEnd = whereAt >= 0 ? whereAt : code.length;
      let namePos = pos;
      let depth = 0;
      for (let i = pos; i < headerEnd - 1; i += 1) {
        const ch = code[i];
        if (ch === "(" || ch === "[" || ch === "{") depth += 1;
        else if (ch === ")" || ch === "]" || ch === "}") depth = Math.max(0, depth - 1);
        else if (depth === 0 && code.startsWith("=>", i)) namePos = i + 2;
      }
      const nameTok3 = readDeclName(code, namePos, false);
      if (!nameTok3) return void 0;
      return { name: nameTok3.name, kind: "class", nameStart: nameTok3.start, nameEnd: nameTok3.end };
    }
    const nameTok2 = readDeclName(code, pos, false);
    if (!nameTok2) return void 0;
    const kind = keyword;
    return { name: nameTok2.name, kind, nameStart: nameTok2.start, nameEnd: nameTok2.end };
  }
  const nameTok = readDeclName(code, pos, true);
  if (!nameTok) return void 0;
  const after = skipSpaces(code, nameTok.next);
  const isSignature = code[after] === ":" && code[after + 1] !== ":";
  const isClause = findAssignment(code, nameTok.next) >= 0;
  if (!isSignature && !isClause) return void 0;
  return { name: nameTok.name, kind: "function", nameStart: nameTok.start, nameEnd: nameTok.end };
}
function indentOf(line) {
  let width = 0;
  for (const ch of line) {
    if (ch === " ") width += 1;
    else if (ch === "	") width += 4;
    else break;
  }
  return width;
}
function lineAtIndent(code, indent) {
  let width = 0;
  let i = 0;
  while (i < code.length) {
    if (code[i] === " ") width += 1;
    else if (code[i] === "	") width += 4;
    else break;
    i += 1;
  }
  return width === indent ? i : -1;
}
function matchChild(parent, code) {
  const indent = indentOf(code);
  if (indent === 0) return void 0;
  const start = lineAtIndent(code, indent);
  if (start < 0) return void 0;
  if (parent === "effect") {
    const kindMatch = /^(?:final\s+ctl|fun|val|ctl)\b/.exec(code.slice(start));
    if (!kindMatch) return void 0;
    const nameTok2 = readDeclName(code, start + kindMatch[0].length, true);
    if (!nameTok2) return void 0;
    const after2 = skipSpaces(code, nameTok2.next);
    if (code[after2] !== ":") return void 0;
    return { name: nameTok2.name, nameStart: nameTok2.start, nameEnd: nameTok2.end, indent };
  }
  const allowOperator = parent !== "record";
  const nameTok = readDeclName(code, start, allowOperator);
  if (!nameTok) return void 0;
  const after = skipSpaces(code, nameTok.next);
  if (parent === "instance") {
    const isSignature = code[after] === ":" && code[after + 1] !== ":";
    const isClause = findAssignment(code, nameTok.next) >= 0;
    if (!isSignature && !isClause) return void 0;
    return { name: nameTok.name, nameStart: nameTok.start, nameEnd: nameTok.end, indent };
  }
  if (code[after] !== ":") return void 0;
  return { name: nameTok.name, nameStart: nameTok.start, nameEnd: nameTok.end, indent };
}
function trimEnd(codeLines, startLine, endLine) {
  let end = endLine;
  while (end > startLine && codeLines[end].trim().length === 0) end -= 1;
  return end;
}
function inlineConstructors(head, code) {
  const assignAt = findAssignment(code, head.nameEnd);
  if (assignAt < 0) return [];
  const matches = [];
  let depth = 0;
  let partStart = assignAt + 1;
  const pushPart = (from, to) => {
    const text = code.slice(from, to);
    const leading = text.length - text.trimStart().length;
    const nameTok = readDeclName(code, from + leading, true);
    if (!nameTok || nameTok.start >= to) return;
    matches.push({
      name: nameTok.name,
      nameStart: nameTok.start,
      nameEnd: nameTok.end,
      indent: 0
    });
  };
  for (let i = assignAt + 1; i <= code.length; i += 1) {
    if (i < code.length) {
      const ch = code[i];
      if (ch === "(" || ch === "[" || ch === "{") depth += 1;
      else if (ch === ")" || ch === "]" || ch === "}") depth = Math.max(0, depth - 1);
      if (ch !== "|" || depth !== 0) continue;
    }
    pushPart(partStart, i);
    partStart = i + 1;
  }
  return matches;
}
function attachChildren(node, head, lines, codeLines) {
  const needsChildren = node.kind === "data" || node.kind === "newtype" || node.kind === "record" || node.kind === "class" || node.kind === "instance" || node.kind === "effect";
  if (!needsChildren) return;
  if (node.kind === "data" || node.kind === "newtype") {
    const inline = inlineConstructors(head, codeLines[node.startLine]);
    if (inline.length > 0) {
      for (const match of inline) {
        node.children.push({
          name: match.name,
          kind: "constructor",
          startLine: node.startLine,
          startChar: match.nameStart,
          endLine: node.startLine,
          endChar: lines[node.startLine].length,
          nameStart: match.nameStart,
          nameEnd: match.nameEnd,
          children: []
        });
      }
      return;
    }
  }
  let childIndent = -1;
  const seeds = [];
  for (let line = node.startLine + 1; line <= node.endLine; line += 1) {
    const code = codeLines[line];
    if (code.trim().length === 0) continue;
    const match = matchChild(node.kind, code);
    if (!match) continue;
    if (childIndent < 0) childIndent = match.indent;
    if (match.indent !== childIndent) continue;
    const previous = seeds[seeds.length - 1];
    if (node.kind === "instance" && previous && previous.name === match.name) continue;
    seeds.push({ ...match, line });
  }
  const childKind = node.kind === "record" ? "field" : node.kind === "effect" ? "operation" : node.kind === "class" || node.kind === "instance" ? "method" : "constructor";
  for (let index = 0; index < seeds.length; index += 1) {
    const seed = seeds[index];
    const nextStart = seeds[index + 1]?.line ?? node.endLine + 1;
    let endLine = trimEnd(codeLines, seed.line, nextStart - 1);
    while (endLine > seed.line) {
      const code = codeLines[endLine];
      if (code.trim().length > 0 && indentOf(code) > 0) break;
      endLine -= 1;
    }
    node.children.push({
      name: seed.name,
      kind: childKind,
      startLine: seed.line,
      startChar: seed.indent,
      endLine,
      endChar: lines[endLine].length,
      nameStart: seed.nameStart,
      nameEnd: seed.nameEnd,
      children: []
    });
  }
}
function collectOutline(text) {
  const lines = text.split(/\r?\n/);
  const codeLines = [];
  const lexState = { blockDepth: 0, inString: false, triple: false };
  const entries = [];
  let depth = 0;
  for (let line = 0; line < lines.length; line += 1) {
    const code = maskLine(lines[line], lexState);
    codeLines.push(code);
    if (depth === 0 && code.length > 0 && code[0] !== " " && code[0] !== "	" && code.trim().length > 0) {
      const head = parseTopLevelHead(code);
      entries.push({ line, code, head, merged: false });
    }
    depth = bracketDelta(code, depth);
  }
  const nodes = [];
  const heads = [];
  for (const entry of entries) {
    if (!entry.head) continue;
    const previous = nodes[nodes.length - 1];
    if (entry.head.kind === "function" && previous && previous.kind === "function" && previous.name === entry.head.name) {
      entry.merged = true;
      continue;
    }
    const node = {
      name: entry.head.name,
      kind: entry.head.kind,
      startLine: entry.line,
      startChar: 0,
      endLine: entry.line,
      endChar: lines[entry.line].length,
      nameStart: entry.head.nameStart,
      nameEnd: entry.head.nameEnd,
      children: []
    };
    nodes.push(node);
    heads.push(entry.head);
  }
  for (let index = 0; index < nodes.length; index += 1) {
    const node = nodes[index];
    const isFamily = node.kind === "data" || node.kind === "newtype" || node.kind === "record";
    let limit = lines.length - 1;
    for (const entry of entries) {
      if (entry.line <= node.startLine || entry.merged) continue;
      if (isFamily && /^(?:deriving|metric)\b/.test(entry.code.slice(skipSpaces(entry.code, 0)))) {
        continue;
      }
      limit = entry.line - 1;
      break;
    }
    node.endLine = trimEnd(codeLines, node.startLine, limit);
    node.endChar = lines[node.endLine].length;
    attachChildren(node, heads[index], lines, codeLines);
  }
  return nodes;
}

// src/extension.ts
var execFileAsync = (0, import_node_util.promisify)(import_node_child_process.execFile);
var LANGUAGE_ID = "vuna";
var OUTPUT_CHANNEL_NAME = "Vuna";
var BUILD_TERMINAL_NAME = "vuna build";
var DEFAULT_TIMEOUT_MS = 12e4;
var outputChannel;
var buildTerminal;
function outlineSymbolKind(kind) {
  switch (kind) {
    case "data":
      return vscode.SymbolKind.Enum;
    case "newtype":
    case "record":
      return vscode.SymbolKind.Struct;
    case "class":
    case "effect":
      return vscode.SymbolKind.Interface;
    case "instance":
      return vscode.SymbolKind.Object;
    case "axiom":
      return vscode.SymbolKind.Constant;
    case "macro":
    case "function":
      return vscode.SymbolKind.Function;
    case "constructor":
      return vscode.SymbolKind.Constructor;
    case "field":
      return vscode.SymbolKind.Field;
    case "method":
    case "operation":
      return vscode.SymbolKind.Method;
  }
}
function toDocumentSymbol(node) {
  const range = new vscode.Range(node.startLine, node.startChar, node.endLine, node.endChar);
  const selectionRange = new vscode.Range(node.startLine, node.nameStart, node.startLine, node.nameEnd);
  const symbol = new vscode.DocumentSymbol(
    node.name,
    "",
    outlineSymbolKind(node.kind),
    range,
    selectionRange
  );
  symbol.children = node.children.map(toDocumentSymbol);
  return symbol;
}
var outlineProvider = {
  provideDocumentSymbols(document) {
    return collectOutline(document.getText()).map(toDocumentSymbol);
  }
};
function activate(context) {
  outputChannel = vscode.window.createOutputChannel(OUTPUT_CHANNEL_NAME);
  context.subscriptions.push(
    outputChannel,
    vscode.window.onDidCloseTerminal((terminal) => {
      if (terminal === buildTerminal) buildTerminal = void 0;
    }),
    vscode.commands.registerCommand("vuna.checkFile", () => checkActiveFile()),
    vscode.commands.registerCommand(
      "vuna.buildPackage",
      (resource) => buildPackage(resource)
    ),
    vscode.commands.registerCommand("vuna.showVersion", () => showVersion()),
    vscode.languages.registerDocumentSymbolProvider({ language: LANGUAGE_ID }, outlineProvider)
  );
  log("[vuna] extension activated");
}
function deactivate() {
  outputChannel = void 0;
  buildTerminal = void 0;
}
function log(message) {
  outputChannel?.appendLine(message);
}
function errorMessage(error) {
  return error instanceof Error ? error.message : String(error);
}
function binaryName() {
  return process.platform === "win32" ? "vuna.exe" : "vuna";
}
function primaryWorkspaceFolder() {
  const folders = vscode.workspace.workspaceFolders;
  if (!folders || folders.length === 0) return void 0;
  const activeUri = vscode.window.activeTextEditor?.document.uri;
  if (activeUri) {
    const folder = vscode.workspace.getWorkspaceFolder(activeUri);
    if (folder) return folder;
  }
  return folders[0];
}
function expandPath(value) {
  let expanded = value;
  if (expanded === "~" || expanded.startsWith("~/") || expanded.startsWith("~\\")) {
    expanded = path.join(os.homedir(), expanded.slice(1));
  }
  if (path.isAbsolute(expanded)) return expanded;
  const workspace2 = primaryWorkspaceFolder();
  return path.resolve(workspace2 ? workspace2.uri.fsPath : process.cwd(), expanded);
}
function isExecutable(file) {
  try {
    const stat = fs.statSync(file);
    if (!stat.isFile()) return false;
    if (process.platform !== "win32") fs.accessSync(file, fs.constants.X_OK);
    return true;
  } catch {
    return false;
  }
}
function childEnvironment() {
  return { ...process.env };
}
async function probe(command) {
  try {
    const { stdout, stderr } = await execFileAsync(command, ["--version"], {
      timeout: 1e4,
      windowsHide: true,
      env: childEnvironment(),
      encoding: "utf8"
    });
    const detail = `${stdout}${stderr}`.trim();
    const match = /\b(?:v)?(\d+\.\d+\.\d+)\b/.exec(detail);
    return { exists: true, version: match?.[1] ?? detail };
  } catch (error) {
    const failure = error;
    if (failure.code === "ENOENT" || failure.code === "EACCES") return { exists: false };
    return { exists: true, version: `${failure.stdout ?? ""}${failure.stderr ?? ""}`.trim() || void 0 };
  }
}
async function resolveCli() {
  const configured = vscode.workspace.getConfiguration("vuna").get("cliPath", "").trim();
  if (configured) {
    const command = expandPath(configured);
    if (!isExecutable(command)) {
      throw new Error(`vuna.cliPath is not an executable: ${command}`);
    }
    const result = await probe(command);
    return { command, origin: "setting", version: result.version };
  }
  const fromPath = await probe(binaryName());
  if (fromPath.exists) {
    return { command: binaryName(), origin: "path", version: fromPath.version };
  }
  const workspace2 = primaryWorkspaceFolder();
  if (workspace2) {
    const root = workspace2.uri.fsPath;
    for (const candidate of [
      { command: path.join(root, "result", "bin", binaryName()), origin: "workspace" },
      { command: path.join(root, "..", "result", "bin", binaryName()), origin: "parent" }
    ]) {
      if (!isExecutable(candidate.command)) continue;
      const result = await probe(candidate.command);
      return { command: candidate.command, origin: candidate.origin, version: result.version };
    }
  }
  throw new Error(
    'could not find the vuna executable. Set "vuna.cliPath" or run `nix build .#src-vuna --out-link result` from the workspace root.'
  );
}
async function runVuna(args) {
  const resolution = await resolveCli();
  const cwd = primaryWorkspaceFolder()?.uri.fsPath ?? process.cwd();
  log(`[vuna] $ ${resolution.command} ${args.join(" ")}`);
  try {
    const { stdout, stderr } = await execFileAsync(resolution.command, args, {
      cwd,
      env: childEnvironment(),
      timeout: DEFAULT_TIMEOUT_MS,
      maxBuffer: 64 * 1024 * 1024,
      windowsHide: true,
      encoding: "utf8"
    });
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    return { code: 0, stdout, stderr };
  } catch (error) {
    const failure = error;
    if (failure.code === "ENOENT") {
      throw new Error(`cannot execute ${resolution.command}: no such file`);
    }
    const stdout = typeof failure.stdout === "string" ? failure.stdout : "";
    const stderr = typeof failure.stderr === "string" ? failure.stderr : "";
    if (stdout) log(stdout.trimEnd());
    if (stderr) log(stderr.trimEnd());
    if (typeof failure.code === "number") {
      return { code: failure.code, stdout, stderr };
    }
    throw new Error(failure.message ?? String(error));
  }
}
function activeVunaEditor() {
  const editor = vscode.window.activeTextEditor;
  if (!editor || editor.document.languageId !== LANGUAGE_ID) {
    void vscode.window.showWarningMessage("Vuna: open a .vuna file first.");
    return void 0;
  }
  return editor;
}
async function checkActiveFile() {
  const editor = activeVunaEditor();
  if (!editor) return;
  try {
    const result = await runVuna(["check", editor.document.uri.fsPath]);
    if (result.code === 0) {
      void vscode.window.showInformationMessage("Vuna: check passed.");
    } else {
      outputChannel?.show(true);
      void vscode.window.showWarningMessage(
        `Vuna: check failed (exit code ${result.code}); see the "Vuna" output channel.`
      );
    }
  } catch (error) {
    outputChannel?.show(true);
    log(`[vuna] ${errorMessage(error)}`);
    void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`);
  }
}
function findPackageDir(resource) {
  let start = resource?.fsPath;
  if (!start) start = vscode.window.activeTextEditor?.document.uri.fsPath;
  if (!start) start = primaryWorkspaceFolder()?.uri.fsPath;
  if (!start) return void 0;
  try {
    if (!fs.statSync(start).isDirectory()) start = path.dirname(start);
  } catch {
    start = path.dirname(start);
  }
  let dir = start;
  for (; ; ) {
    if (fs.existsSync(path.join(dir, "vuna.toml"))) return dir;
    const parent = path.dirname(dir);
    if (parent === dir) return void 0;
    dir = parent;
  }
}
function quoteShell(value) {
  if (process.platform === "win32") return `"${value.replace(/"/g, '""')}"`;
  return `'${value.replace(/'/g, `'\\''`)}'`;
}
async function buildPackage(resource) {
  const packageDir = findPackageDir(resource);
  if (!packageDir) {
    void vscode.window.showWarningMessage("Vuna: no vuna.toml found for this file.");
    return;
  }
  let resolution;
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
  const commandLine = [quoteShell(resolution.command), "build", quoteShell(packageDir)].join(" ");
  log(`[vuna] terminal: ${commandLine}`);
  buildTerminal.sendText(commandLine, true);
}
async function showVersion() {
  try {
    const resolution = await resolveCli();
    const info = [
      `command: ${resolution.command} (${resolution.origin})`,
      `version: ${resolution.version ?? "unknown"}`,
      `VS Code: ${vscode.version}`
    ].join("\n");
    log(`[vuna] version information:
${info}`);
    void vscode.window.showInformationMessage(`Vuna ${resolution.version ?? "(unknown version)"} - ${resolution.command}`);
  } catch (error) {
    outputChannel?.show(true);
    log(`[vuna] ${errorMessage(error)}`);
    void vscode.window.showErrorMessage(`Vuna: ${errorMessage(error)}`);
  }
}
// Annotate the CommonJS export names for ESM import in node:
0 && (module.exports = {
  activate,
  deactivate
});
