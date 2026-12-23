#!/usr/bin/env bun
// 校验 Vuna 的 TextMate 语法（零依赖）：
//
//   bun scripts/check-grammar.ts syntaxes/vuna.tmLanguage.json \
//     [--lexer FILE] [--keywords FILE] [--soft-keywords FILE]
//
// 1. JSON 结构与顶层断言（scopeName / patterns / repository）；
// 2. 收集 repository 与 patterns 里所有 match / begin / end，逐个 new RegExp 编译；
// 3. --lexer FILE：从编译器 Lexer.vuna 的 `isKeyword` 表抽取硬关键字
//    （`== "..."` 字面量），要求每个都有 pattern 着色成关键字类作用域；
// 4. --keywords FILE：每行一个硬关键字，要求有 pattern 把它匹配成
//    keyword.* / storage.* / support.* 作用域（不含 variable.*）；
// 5. --soft-keywords FILE：同上，但只接受 keyword.* / support.*；
//    软关键字按上下文识别，因此测试时除裸关键字外还给几个声明位样例
//    （`export`、`alias record`、`deriving via field`、`return x -> y` 等），
//    只要其中一种上下文能被带对应作用域的 pattern 匹配即通过。
//
// 成功打印一行 `grammar check: OK (N patterns, K keywords)`；任何问题退出 1。
import { readFileSync } from 'node:fs';

type JsonObject = Record<string, unknown>;

interface Options {
  grammar?: string;
  lexer?: string;
  keywords?: string;
  softKeywords?: string;
}

interface CollectedRule {
  rule: JsonObject;
  trail: string;
}

const KEYWORD_SCOPE = /keyword\./;
const STORAGE_SCOPE = /storage\./;
const SUPPORT_SCOPE = /support\./;
const VARIABLE_SCOPE = /variable\./;

function fail(message: string): never {
  console.error(message);
  process.exit(1);
}

function errorMessage(error: unknown): string {
  return error instanceof Error ? error.message : String(error);
}

function isObject(value: unknown): value is JsonObject {
  return typeof value === 'object' && value !== null && !Array.isArray(value);
}

function parseArgs(argv: readonly string[]): Options {
  const options: Options = {};
  for (let index = 0; index < argv.length; index += 1) {
    const arg = argv[index];
    if (arg === undefined) continue;
    if (arg === '--lexer') {
      options.lexer = argv[index + 1];
      index += 1;
    } else if (arg === '--keywords') {
      options.keywords = argv[index + 1];
      index += 1;
    } else if (arg === '--soft-keywords') {
      options.softKeywords = argv[index + 1];
      index += 1;
    } else if (arg.startsWith('-')) {
      fail(`grammar check: unknown option ${arg}`);
    } else if (options.grammar === undefined) {
      options.grammar = arg;
    } else {
      fail(`grammar check: unexpected argument ${arg}`);
    }
  }
  if (!options.grammar) {
    fail(
      'usage: bun scripts/check-grammar.ts GRAMMAR [--lexer FILE] [--keywords FILE] [--soft-keywords FILE]',
    );
  }
  return options;
}

function readText(file: string): string {
  try {
    return readFileSync(file, 'utf8');
  } catch (error) {
    fail(`grammar check: cannot read ${file}: ${errorMessage(error)}`);
  }
}

function readJson(file: string): unknown {
  const text = readText(file);
  try {
    return JSON.parse(text) as unknown;
  } catch (error) {
    fail(`grammar check: ${file}: invalid JSON (${errorMessage(error)})`);
  }
}

// 深度遍历：收集带 match / begin / end 的规则对象（包含 capture 对象，但那些没有正则字段）。
function collectRules(node: unknown, trail: string, out: CollectedRule[]): void {
  if (!node || typeof node !== 'object') return;
  if (Array.isArray(node)) {
    node.forEach((child, index) => collectRules(child, `${trail}[${index}]`, out));
    return;
  }
  if (!isObject(node)) return;
  if (['match', 'begin', 'end'].some((field) => typeof node[field] === 'string')) {
    out.push({ rule: node, trail });
  }
  for (const [key, value] of Object.entries(node)) {
    if (key === 'match' || key === 'begin' || key === 'end') continue;
    if (value && typeof value === 'object') collectRules(value, `${trail}.${key}`, out);
  }
}

function isKeywordishScope(scope: unknown, allowStorage: boolean): boolean {
  if (typeof scope !== 'string' || VARIABLE_SCOPE.test(scope)) return false;
  if (KEYWORD_SCOPE.test(scope) || SUPPORT_SCOPE.test(scope)) return true;
  return allowStorage && STORAGE_SCOPE.test(scope);
}

// pattern 是否能把 candidate 里的 keyword 着色成关键字类作用域。
// 有 captures 时要求覆盖 keyword 出现的那个 capture 带关键字作用域；
// 没有 captures 时看 pattern 级 name 是否覆盖整个匹配。
function ruleCovers(
  rule: JsonObject,
  field: string,
  candidate: string,
  keyword: string,
  allowStorage: boolean,
): boolean {
  const source = rule[field];
  if (typeof source !== 'string') return false;
  let regex: RegExp;
  try {
    regex = new RegExp(source, 'd');
  } catch {
    return false;
  }
  const match = regex.exec(candidate);
  if (!match) return false;
  const keywordAt = candidate.indexOf(keyword);
  if (keywordAt < 0) return false;
  const captures = isObject(rule.captures)
    ? rule.captures
    : isObject(rule.beginCaptures)
      ? rule.beginCaptures
      : {};
  const named = Object.entries(captures).filter(
    ([, capture]) => isObject(capture) && typeof capture.name === 'string',
  );
  if (named.length === 0) {
    if (!isKeywordishScope(rule.name, allowStorage)) return false;
    return match.index <= keywordAt && keywordAt < match.index + match[0].length;
  }
  const indices = (match as RegExpExecArray & { indices?: Array<[number, number] | undefined> })
    .indices;
  for (const [group, capture] of named) {
    const index = Number(group);
    if (!Number.isInteger(index) || index <= 0) continue;
    const spans = indices?.[index];
    if (!spans) continue;
    if (spans[0] <= keywordAt && keywordAt < spans[1]) {
      return isObject(capture) && isKeywordishScope(capture.name, allowStorage);
    }
  }
  return false;
}

function readKeywordFile(file: string): string[] {
  const text = readText(file);
  return text
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter((line) => line.length > 0 && !line.startsWith('#'));
}

// 编译器 Lexer.vuna 的 isKeyword 是硬关键字唯一真源；只解析该函数体内
// 的 `== "literal"`，避免把相邻函数里的字面量误收进来。
function readLexerKeywords(file: string): string[] {
  const text = readText(file);
  const signature = /^export\s+isKeyword\s*:\s*String\s*->\s*Bool\b/m.exec(text);
  if (!signature) fail(`grammar check: no isKeyword table in ${file}`);
  const bodyStart = signature.index + signature[0].length;
  const nextExport = /\nexport\b/.exec(text.slice(bodyStart));
  const body = text.slice(bodyStart, nextExport ? bodyStart + nextExport.index : text.length);
  const keywords = [...body.matchAll(/==\s*"([^"]+)"/g)].map((match) => match[1] ?? '');
  if (keywords.length === 0) fail(`grammar check: no keywords found in isKeyword table in ${file}`);
  return [...new Set(keywords)];
}

// 软关键字只在上下文里出现：多给几个声明位样例，任一命中即可。
function softCandidates(keyword: string): string[] {
  return [
    keyword,
    `${keyword} `,
    `${keyword} record`,
    `${keyword} x`,
    `${keyword} x -> y`,
    `deriving ${keyword} field`,
    `deriving via ${keyword}`,
    `export ${keyword}`,
    `handle c { ${keyword} x -> y }`,
  ];
}

function main(): void {
  const options = parseArgs(process.argv.slice(2));
  const grammar = readJson(options.grammar ?? '');
  if (!isObject(grammar)) {
    fail('grammar check: root must be a JSON object');
  }

  if (grammar.scopeName !== 'source.vuna') {
    fail(`grammar check: scopeName must be "source.vuna" (got ${JSON.stringify(grammar.scopeName)})`);
  }
  if (!Array.isArray(grammar.patterns) || grammar.patterns.length === 0) {
    fail('grammar check: "patterns" must be a non-empty array');
  }
  if (!isObject(grammar.repository)) {
    fail('grammar check: "repository" is missing');
  }

  const collected: CollectedRule[] = [];
  collectRules(grammar.patterns, 'patterns', collected);
  collectRules(grammar.repository, 'repository', collected);

  const problems: string[] = [];
  for (const { rule, trail } of collected) {
    for (const field of ['match', 'begin', 'end']) {
      const source = rule[field];
      if (typeof source !== 'string') continue;
      try {
        new RegExp(source);
      } catch (error) {
        problems.push(`${trail}.${field}: ${errorMessage(error)} (${source})`);
      }
    }
  }
  if (problems.length > 0) {
    for (const problem of problems) console.error(`grammar check: ${problem}`);
    process.exit(1);
  }

  const hardKeywords = [
    ...(options.keywords ? readKeywordFile(options.keywords) : []),
    ...(options.lexer ? readLexerKeywords(options.lexer) : []),
  ];
  const uniqueHardKeywords = [...new Set(hardKeywords)];
  const softKeywords = options.softKeywords ? readKeywordFile(options.softKeywords) : [];
  const missing: string[] = [];

  for (const keyword of uniqueHardKeywords) {
    const covered = collected.some(({ rule }) =>
      ['match', 'begin'].some((field) =>
        typeof rule[field] === 'string'
          ? ruleCovers(rule, field, keyword, keyword, true)
          : false,
      ),
    );
    if (!covered) missing.push(`missing keyword: ${keyword}`);
  }
  for (const keyword of softKeywords) {
    const covered = collected.some(({ rule }) =>
      ['match', 'begin'].some((field) =>
        typeof rule[field] === 'string'
          ? softCandidates(keyword).some((candidate) =>
              ruleCovers(rule, field, candidate, keyword, false),
            )
          : false,
      ),
    );
    if (!covered) missing.push(`missing soft keyword: ${keyword}`);
  }
  if (missing.length > 0) {
    for (const line of missing) console.error(`grammar check: ${line}`);
    process.exit(1);
  }

  const keywordCount = uniqueHardKeywords.length + softKeywords.length;
  console.log(`grammar check: OK (${collected.length} patterns, ${keywordCount} keywords)`);
}

main();
