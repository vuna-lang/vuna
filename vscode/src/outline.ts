// Pure line-based outline extraction for Vuna source text.
//
// The extension has no language server, so the document symbol provider derives
// its tree directly from the offside-layout declaration syntax. This module
// intentionally does not import `vscode` so the extraction stays testable as a
// plain function; `extension.ts` maps the result to `vscode.DocumentSymbol`.

export type OutlineKind =
  | 'data'
  | 'newtype'
  | 'record'
  | 'class'
  | 'instance'
  | 'axiom'
  | 'effect'
  | 'macro'
  | 'function'
  | 'constructor'
  | 'field'
  | 'method'
  | 'operation';

export interface OutlineNode {
  name: string;
  kind: OutlineKind;
  /** Declaration range, 0-based lines/characters. */
  startLine: number;
  startChar: number;
  endLine: number;
  endChar: number;
  /** Name token range on `startLine`. */
  nameStart: number;
  nameEnd: number;
  children: OutlineNode[];
}

interface LexState {
  blockDepth: number;
  inString: boolean;
  triple: boolean;
}

interface NameToken {
  name: string;
  start: number;
  end: number;
  next: number;
}

interface DeclHead {
  name: string;
  kind: OutlineKind;
  nameStart: number;
  nameEnd: number;
}

interface TopEntry {
  line: number;
  code: string;
  head?: DeclHead;
  merged: boolean;
}

interface ChildMatch {
  name: string;
  nameStart: number;
  nameEnd: number;
  indent: number;
}

const ID_START = /[A-Za-z_]/;
const ID_CHAR = /[A-Za-z0-9_']/;
const OP_CHARS = '!$%&*+-./<=>?@\\^|~:';
const DECLARATION_KEYWORDS = new Set([
  'data',
  'newtype',
  'record',
  'class',
  'instance',
  'axiom',
  'effect',
  'macro',
]);

function isIdStart(ch: string): boolean {
  return ch !== undefined && ID_START.test(ch);
}

function isIdChar(ch: string): boolean {
  return ch !== undefined && ID_CHAR.test(ch);
}

function isOpChar(ch: string): boolean {
  return ch !== undefined && OP_CHARS.includes(ch);
}

function skipSpaces(text: string, pos: number): number {
  let i = pos;
  while (i < text.length && (text[i] === ' ' || text[i] === '\t')) i += 1;
  return i;
}

/** Replace comments and string bodies with spaces while preserving columns. */
function maskLine(line: string, state: LexState): string {
  const out = new Array<string>(line.length).fill(' ');
  let i = 0;
  while (i < line.length) {
    if (state.blockDepth > 0) {
      if (line.startsWith('{-', i)) {
        state.blockDepth += 1;
        i += 2;
      } else if (line.startsWith('-}', i)) {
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
      } else if (line[i] === '\\') {
        i += 2;
      } else {
        i += 1;
      }
      continue;
    }
    if (state.inString) {
      if (line[i] === '\\') {
        i += 2;
      } else if (line[i] === '"') {
        state.inString = false;
        i += 1;
      } else {
        i += 1;
      }
      continue;
    }
    if (line.startsWith('--', i)) break;
    if (line.startsWith('{-', i)) {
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
  // Normal strings are single-line (`end: "\"|$"` in the grammar).
  state.inString = false;
  return out.join('');
}

function bracketDelta(code: string, depth: number): number {
  let next = depth;
  for (const ch of code) {
    if (ch === '(' || ch === '[' || ch === '{') next += 1;
    else if (ch === ')' || ch === ']' || ch === '}') next = Math.max(0, next - 1);
  }
  return next;
}

function readDeclName(text: string, pos: number, allowBareOperator: boolean): NameToken | undefined {
  let start = skipSpaces(text, pos);
  if (start >= text.length) return undefined;
  if (text[start] === '(') {
    let i = skipSpaces(text, start + 1);
    const opStart = i;
    while (i < text.length && isOpChar(text[i])) i += 1;
    if (i === opStart) return undefined;
    const endOp = i;
    i = skipSpaces(text, i);
    if (text[i] !== ')') return undefined;
    return { name: text.slice(opStart, endOp), start, end: i + 1, next: i + 1 };
  }
  if (isIdStart(text[start])) {
    let i = start;
    while (i < text.length && isIdChar(text[i])) i += 1;
    while (i + 1 < text.length && text[i] === '.' && isIdStart(text[i + 1])) {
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
  return undefined;
}

function stripModifiers(code: string, start: number): number {
  let pos = start;
  for (;;) {
    const match = /^(export|abstract|opaque|transparent|linear)\b/.exec(code.slice(pos));
    if (!match) break;
    const after = pos + match[0].length;
    if (after >= code.length || (code[after] !== ' ' && code[after] !== '\t')) break;
    const rest = code.slice(after).trimStart();
    // `export : T` / `export = ...` is a value named export, not a modifier.
    if (match[1] === 'export' && (rest.startsWith(':') || rest.startsWith('='))) break;
    pos = skipSpaces(code, after);
  }
  return pos;
}

/** Find a standalone assignment `=` at bracket depth 0 (not `==` / `=>` / operators). */
function findAssignment(code: string, start: number): number {
  let depth = 0;
  for (let i = start; i < code.length; i += 1) {
    const ch = code[i];
    if (ch === '(' || ch === '[' || ch === '{') {
      depth += 1;
      continue;
    }
    if (ch === ')' || ch === ']' || ch === '}') {
      depth = Math.max(0, depth - 1);
      continue;
    }
    if (ch !== '=' || depth !== 0) continue;
    const prev = i > 0 ? code[i - 1] : ' ';
    const next = i + 1 < code.length ? code[i + 1] : ' ';
    if (isOpChar(prev) || next === '=' || next === '>') continue;
    return i;
  }
  return -1;
}

function findWord(code: string, word: string, start: number): number {
  let depth = 0;
  for (let i = start; i < code.length; i += 1) {
    const ch = code[i];
    if (ch === '(' || ch === '[' || ch === '{') depth += 1;
    else if (ch === ')' || ch === ']' || ch === '}') depth = Math.max(0, depth - 1);
    if (depth !== 0 || !code.startsWith(word, i)) continue;
    const before = i > 0 ? code[i - 1] : ' ';
    const after = i + word.length < code.length ? code[i + word.length] : ' ';
    if (isIdChar(before) || isIdChar(after)) continue;
    return i;
  }
  return -1;
}

function parseTopLevelHead(code: string): DeclHead | undefined {
  if (!code || code[0] === ' ' || code[0] === '\t' || code.trim().length === 0) return undefined;
  let pos = stripModifiers(code, 0);
  const kwMatch = /^[A-Za-z_][A-Za-z0-9_']*/.exec(code.slice(pos));
  if (kwMatch && DECLARATION_KEYWORDS.has(kwMatch[0])) {
    const keyword = kwMatch[0];
    pos += kwMatch[0].length;
    if (keyword === 'instance') {
      const whereAt = findWord(code, 'where', pos);
      const headerEnd = whereAt >= 0 ? whereAt : code.length;
      const header = code.slice(pos, headerEnd).trim();
      const first = skipSpaces(code, pos);
      let end = headerEnd;
      while (end > first && (code[end - 1] === ' ' || code[end - 1] === '\t')) end -= 1;
      return {
        name: header.length > 0 ? header : 'instance',
        kind: 'instance',
        nameStart: first,
        nameEnd: end,
      };
    }
    if (keyword === 'class') {
      const whereAt = findWord(code, 'where', pos);
      const headerEnd = whereAt >= 0 ? whereAt : code.length;
      let namePos = pos;
      let depth = 0;
      for (let i = pos; i < headerEnd - 1; i += 1) {
        const ch = code[i];
        if (ch === '(' || ch === '[' || ch === '{') depth += 1;
        else if (ch === ')' || ch === ']' || ch === '}') depth = Math.max(0, depth - 1);
        else if (depth === 0 && code.startsWith('=>', i)) namePos = i + 2;
      }
      const nameTok = readDeclName(code, namePos, false);
      if (!nameTok) return undefined;
      return { name: nameTok.name, kind: 'class', nameStart: nameTok.start, nameEnd: nameTok.end };
    }
    const nameTok = readDeclName(code, pos, false);
    if (!nameTok) return undefined;
    const kind = keyword as OutlineKind;
    return { name: nameTok.name, kind, nameStart: nameTok.start, nameEnd: nameTok.end };
  }

  const nameTok = readDeclName(code, pos, true);
  if (!nameTok) return undefined;
  const after = skipSpaces(code, nameTok.next);
  const isSignature = code[after] === ':' && code[after + 1] !== ':';
  const isClause = findAssignment(code, nameTok.next) >= 0;
  if (!isSignature && !isClause) return undefined;
  return { name: nameTok.name, kind: 'function', nameStart: nameTok.start, nameEnd: nameTok.end };
}

function indentOf(line: string): number {
  let width = 0;
  for (const ch of line) {
    if (ch === ' ') width += 1;
    else if (ch === '\t') width += 4;
    else break;
  }
  return width;
}

function lineAtIndent(code: string, indent: number): number {
  let width = 0;
  let i = 0;
  while (i < code.length) {
    if (code[i] === ' ') width += 1;
    else if (code[i] === '\t') width += 4;
    else break;
    i += 1;
  }
  return width === indent ? i : -1;
}

function matchChild(parent: OutlineKind, code: string): ChildMatch | undefined {
  const indent = indentOf(code);
  if (indent === 0) return undefined;
  const start = lineAtIndent(code, indent);
  if (start < 0) return undefined;
  if (parent === 'effect') {
    const kindMatch = /^(?:final\s+ctl|fun|val|ctl)\b/.exec(code.slice(start));
    if (!kindMatch) return undefined;
    const nameTok = readDeclName(code, start + kindMatch[0].length, true);
    if (!nameTok) return undefined;
    const after = skipSpaces(code, nameTok.next);
    if (code[after] !== ':') return undefined;
    return { name: nameTok.name, nameStart: nameTok.start, nameEnd: nameTok.end, indent };
  }
  const allowOperator = parent !== 'record';
  const nameTok = readDeclName(code, start, allowOperator);
  if (!nameTok) return undefined;
  const after = skipSpaces(code, nameTok.next);
  if (parent === 'instance') {
    const isSignature = code[after] === ':' && code[after + 1] !== ':';
    const isClause = findAssignment(code, nameTok.next) >= 0;
    if (!isSignature && !isClause) return undefined;
    return { name: nameTok.name, nameStart: nameTok.start, nameEnd: nameTok.end, indent };
  }
  if (code[after] !== ':') return undefined;
  return { name: nameTok.name, nameStart: nameTok.start, nameEnd: nameTok.end, indent };
}

function trimEnd(codeLines: string[], startLine: number, endLine: number): number {
  let end = endLine;
  while (end > startLine && codeLines[end].trim().length === 0) end -= 1;
  return end;
}

function inlineConstructors(head: DeclHead, code: string): ChildMatch[] {
  const assignAt = findAssignment(code, head.nameEnd);
  if (assignAt < 0) return [];
  const matches: ChildMatch[] = [];
  let depth = 0;
  let partStart = assignAt + 1;
  const pushPart = (from: number, to: number): void => {
    const text = code.slice(from, to);
    const leading = text.length - text.trimStart().length;
    const nameTok = readDeclName(code, from + leading, true);
    if (!nameTok || nameTok.start >= to) return;
    matches.push({
      name: nameTok.name,
      nameStart: nameTok.start,
      nameEnd: nameTok.end,
      indent: 0,
    });
  };
  for (let i = assignAt + 1; i <= code.length; i += 1) {
    if (i < code.length) {
      const ch = code[i];
      if (ch === '(' || ch === '[' || ch === '{') depth += 1;
      else if (ch === ')' || ch === ']' || ch === '}') depth = Math.max(0, depth - 1);
      if (ch !== '|' || depth !== 0) continue;
    }
    pushPart(partStart, i);
    partStart = i + 1;
  }
  return matches;
}

function attachChildren(node: OutlineNode, head: DeclHead, lines: string[], codeLines: string[]): void {
  const needsChildren =
    node.kind === 'data' ||
    node.kind === 'newtype' ||
    node.kind === 'record' ||
    node.kind === 'class' ||
    node.kind === 'instance' ||
    node.kind === 'effect';
  if (!needsChildren) return;

  if (node.kind === 'data' || node.kind === 'newtype') {
    const inline = inlineConstructors(head, codeLines[node.startLine]);
    if (inline.length > 0) {
      for (const match of inline) {
        node.children.push({
          name: match.name,
          kind: 'constructor',
          startLine: node.startLine,
          startChar: match.nameStart,
          endLine: node.startLine,
          endChar: lines[node.startLine].length,
          nameStart: match.nameStart,
          nameEnd: match.nameEnd,
          children: [],
        });
      }
      return;
    }
  }

  interface ChildSeed extends ChildMatch {
    line: number;
  }
  let childIndent = -1;
  const seeds: ChildSeed[] = [];
  for (let line = node.startLine + 1; line <= node.endLine; line += 1) {
    const code = codeLines[line];
    if (code.trim().length === 0) continue;
    const match = matchChild(node.kind, code);
    if (!match) continue;
    if (childIndent < 0) childIndent = match.indent;
    if (match.indent !== childIndent) continue;
    const previous = seeds[seeds.length - 1];
    if (node.kind === 'instance' && previous && previous.name === match.name) continue;
    seeds.push({ ...match, line });
  }

  const childKind: OutlineKind =
    node.kind === 'record'
      ? 'field'
      : node.kind === 'effect'
        ? 'operation'
        : node.kind === 'class' || node.kind === 'instance'
          ? 'method'
          : 'constructor';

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
      children: [],
    });
  }
}

export function collectOutline(text: string): OutlineNode[] {
  const lines = text.split(/\r?\n/);
  const codeLines: string[] = [];
  const lexState: LexState = { blockDepth: 0, inString: false, triple: false };
  const entries: TopEntry[] = [];
  let depth = 0;

  for (let line = 0; line < lines.length; line += 1) {
    const code = maskLine(lines[line], lexState);
    codeLines.push(code);
    if (depth === 0 && code.length > 0 && code[0] !== ' ' && code[0] !== '\t' && code.trim().length > 0) {
      const head = parseTopLevelHead(code);
      entries.push({ line, code, head, merged: false });
    }
    depth = bracketDelta(code, depth);
  }

  const nodes: OutlineNode[] = [];
  const heads: DeclHead[] = [];
  for (const entry of entries) {
    if (!entry.head) continue;
    const previous = nodes[nodes.length - 1];
    if (
      entry.head.kind === 'function' &&
      previous &&
      previous.kind === 'function' &&
      previous.name === entry.head.name
    ) {
      entry.merged = true;
      continue;
    }
    const node: OutlineNode = {
      name: entry.head.name,
      kind: entry.head.kind,
      startLine: entry.line,
      startChar: 0,
      endLine: entry.line,
      endChar: lines[entry.line].length,
      nameStart: entry.head.nameStart,
      nameEnd: entry.head.nameEnd,
      children: [],
    };
    nodes.push(node);
    heads.push(entry.head);
  }

  for (let index = 0; index < nodes.length; index += 1) {
    const node = nodes[index];
    const isFamily =
      node.kind === 'data' || node.kind === 'newtype' || node.kind === 'record';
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
