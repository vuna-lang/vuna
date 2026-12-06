open Vuna_runtime
type t_TmplPart = C_TmplPart_TPText of (string) | C_TmplPart_TPHole of (t_PTok B_dData_dList.t_List)
and t_Tok = C_Tok_TIdent of (string) | C_Tok_TKw of (string) | C_Tok_TInt of (int) | C_Tok_TStr of (string) | C_Tok_TTmpl of (bool) * (t_TmplPart B_dData_dList.t_List) * (Base_dLoc.t_Pos) | C_Tok_TSym of (string) | C_Tok_TEof | C_Tok_TFloat of (string)
and t_PTok = { f_PTok_ptokTok : t_Tok; f_PTok_ptokPos : Base_dLoc.t_Pos }
and t_Chars = { f_Chars_charsSource : string; f_Chars_charsOffset : int; f_Chars_charsLineCol : int }
and t_CKind = C_CKind_CLine | C_CKind_CBlock
and t_Comment = { f_Comment_commentKind : t_CKind; f_Comment_commentText : string; f_Comment_commentSpan : Base_dLoc.t_Span }

# 56 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsStart = (fun (source : string) -> { f_Chars_charsSource = source; f_Chars_charsOffset = 0; f_Chars_charsLineCol = 4294967297 })

# 61 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPos = (fun (cs : t_Chars) -> { Base_dLoc.f_Pos_posLine = ((B_dData_dBits.v_shr (cs).f_Chars_charsLineCol) 32); Base_dLoc.f_Pos_posCol = ((B_dData_dBits.v_band (cs).f_Chars_charsLineCol) 4294967295); Base_dLoc.f_Pos_posOffset = (cs).f_Chars_charsOffset; Base_dLoc.f_Pos_posEndOffset = (cs).f_Chars_charsOffset })

# 70 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsEmpty = (fun (cs : t_Chars) -> ((cs).f_Chars_charsOffset >= (String.length (cs).f_Chars_charsSource)))

# 73 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPeek = (fun (cs : t_Chars) -> (let b = (cs).f_Chars_charsSource in let k = (cs).f_Chars_charsOffset in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)))

# 76 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPeekAt = (fun (k : int) (cs : t_Chars) -> (let b = (cs).f_Chars_charsSource in let k = ((cs).f_Chars_charsOffset + k) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)))

# 80 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsStep = (fun (c : int) (cs : t_Chars) -> (if (c = 10) then (let nextLine = (((B_dData_dBits.v_shr (cs).f_Chars_charsLineCol) 32) + 1) in { f_Chars_charsSource = (cs).f_Chars_charsSource; f_Chars_charsOffset = ((cs).f_Chars_charsOffset + 1); f_Chars_charsLineCol = ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl nextLine) 32)) 1) }) else { f_Chars_charsSource = (cs).f_Chars_charsSource; f_Chars_charsOffset = ((cs).f_Chars_charsOffset + 1); f_Chars_charsLineCol = ((cs).f_Chars_charsLineCol + 1) }))

# 90 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsNext = (fun (cs : t_Chars) -> ((v_charsStep (v_charsPeek cs)) cs))

# 94 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsNext2 = (fun (cs : t_Chars) -> (v_charsNext (v_charsNext cs)))

# 108 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_posWithEnd = (fun (p : Base_dLoc.t_Pos) (end_ : int) -> { Base_dLoc.f_Pos_posLine = (Base_dLoc.v_posLine p); Base_dLoc.f_Pos_posCol = (Base_dLoc.v_posCol p); Base_dLoc.f_Pos_posOffset = (Base_dLoc.v_posOffset p); Base_dLoc.f_Pos_posEndOffset = end_ })

# 111 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSpanAt = (fun (mc0 : Base_dLoc.t_Pos) -> (match mc0 with
  | { Base_dLoc.f_Pos_posLine = dtb__0; Base_dLoc.f_Pos_posCol = dtb__1; Base_dLoc.f_Pos_posOffset = dtb__2; Base_dLoc.f_Pos_posEndOffset = dtb__3 } -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = dtb__0; Base_dLoc.f_Span_spanStartCol = dtb__1; Base_dLoc.f_Span_spanEndLine = dtb__0; Base_dLoc.f_Span_spanEndCol = dtb__1; Base_dLoc.f_Span_spanStartOffset = dtb__2; Base_dLoc.f_Span_spanEndOffset = dtb__2 }
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_advanceChar = (fun (mc0 : int) (mc1 : Base_dLoc.t_Pos) -> (match mc1 with
  | { Base_dLoc.f_Pos_posLine = dtb__4; Base_dLoc.f_Pos_posCol = dtb__5; Base_dLoc.f_Pos_posOffset = dtb__6; Base_dLoc.f_Pos_posEndOffset = dtb__7 } -> (if (mc0 = 10) then { Base_dLoc.f_Pos_posLine = (dtb__4 + 1); Base_dLoc.f_Pos_posCol = 1; Base_dLoc.f_Pos_posOffset = (dtb__6 + 1); Base_dLoc.f_Pos_posEndOffset = (dtb__6 + 1) } else { Base_dLoc.f_Pos_posLine = dtb__4; Base_dLoc.f_Pos_posCol = (dtb__5 + 1); Base_dLoc.f_Pos_posOffset = (dtb__6 + 1); Base_dLoc.f_Pos_posEndOffset = (dtb__6 + 1) })
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPos2 = (fun (cs : t_Chars) -> ((v_advanceChar (v_charsPeek cs)) (v_charsPos cs)))

# 118 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isUpperChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 121 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isLowerChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 124 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isIdentStart = (fun (c : int) -> (if (if (v_isUpperChar c) then true else (v_isLowerChar c)) then true else (c = 95)))

# 130 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isDigit = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 127 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isIdentChar = (fun (c : int) -> (if (if (v_isIdentStart c) then true else (v_isDigit c)) then true else (c = 39)))

# 133 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isSpace = (fun (c : int) -> (if (if (if (c = 32) then true else (c = 9)) then true else (c = 10)) then true else (c = 13)))

# 136 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isOpChar = (fun (c : int) -> (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (c = 33) then true else (c = 36)) then true else (c = 37)) then true else (c = 38)) then true else (c = 42)) then true else (c = 43)) then true else (c = 45)) then true else (c = 46)) then true else (c = 47)) then true else (c = 60)) then true else (c = 61)) then true else (c = 62)) then true else (c = 63)) then true else (c = 64)) then true else (c = 92)) then true else (c = 94)) then true else (c = 124)) then true else (c = 126)) then true else (c = 58)))

# 171 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_allOpChars = (fun (fuel : int) (s : string) (i : int) (n : int) -> (if (i >= n) then true else (if (fuel <= 0) then false else (if (v_isOpChar (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then ((((v_allOpChars (fuel - 1)) s) (i + 1)) n) else false))))

# 164 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isSymbolName = (fun (name : string) -> (let n = (String.length name) in (if (n > 0) then ((((v_allOpChars (n + 1)) name) 0) n) else false)))

# 184 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isKeyword = (fun (s : string) -> (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (s = "data") then true else (s = "newtype")) then true else (s = "axiom")) then true else (s = "extern")) then true else (s = "case")) then true else (s = "of")) then true else (s = "let")) then true else (s = "in")) then true else (s = "if")) then true else (s = "then")) then true else (s = "else")) then true else (s = "where")) then true else (s = "linear")) then true else (s = "transparent")) then true else (s = "opaque")) then true else (s = "Type")) then true else (s = "import")) then true else (s = "module")) then true else (s = "qualified")) then true else (s = "as")) then true else (s = "record")) then true else (s = "class")) then true else (s = "instance")) then true else (s = "deriving")) then true else (s = "macro")) then true else (s = "do")) then true else (s = "perform")) then true else (s = "handle")) then true else (s = "infixl")) then true else (s = "infixr")) then true else (s = "infix")))

# 239 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_classifyIdent = (fun (s : string) -> (if (v_isKeyword s) then (C_Tok_TKw (s)) else (C_Tok_TIdent (s))))

# 269 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isTrailingSpaceByte = (fun (c : int) -> (if (if (c = 32) then true else (c = 9)) then true else (c = 13)))

# 261 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_trailingBodyLen = (fun (fuel : int) (n : int) (s : string) -> (if (fuel <= 0) then n else (if (n <= 0) then 0 else (if (v_isTrailingSpaceByte (let b = s in let k = (n - 1) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_trailingBodyLen (fuel - 1)) (n - 1)) s) else n))))

# 255 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_trimTrailingSpace = (fun (s : string) -> (let n = (String.length s) in (((dtp_substring 0) (((v_trailingBodyLen (n + 1)) n) s)) s)))

# 275 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsSliceAt = (fun (start : int) (end_ : int) (source : string) -> (((dtp_substring start) (end_ - start)) source))

# 279 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsNoNewlineTo = (fun (end_ : int) (cs : t_Chars) -> { f_Chars_charsSource = (cs).f_Chars_charsSource; f_Chars_charsOffset = end_; f_Chars_charsLineCol = ((cs).f_Chars_charsLineCol + (end_ - (cs).f_Chars_charsOffset)) })

# 324 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lineCommentEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (if ((let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 10) then (Base_dDiagnostic.C_Check_OkC (off)) else (((v_lineCommentEnd (fuel - 1)) source) (off + 1))))))

# 317 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_skipLineComment = (fun (fuel : int) (cs : t_Chars) -> (match (((v_lineCommentEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__8) -> (Base_dDiagnostic.C_Check_ErrC (dtb__8))
  | Base_dDiagnostic.C_Check_OkC (dtb__9) -> (Base_dDiagnostic.C_Check_OkC (((v_charsNoNewlineTo dtb__9) cs)))
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipBlockComment = (fun (fuel : int) (depth : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedBlockComment) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (c2 < 0) then (((v_skipBlockComment (fuel - 1)) depth) ((v_charsStep c) cs)) else (if (if (c = 123) then (c2 = 45) else false) then (((v_skipBlockComment (fuel - 1)) (depth + 1)) (v_charsNext2 cs)) else (if (if (c = 45) then (c2 = 125) else false) then (if (depth = 1) then (Base_dDiagnostic.C_Check_OkC ((v_charsNext2 cs))) else (((v_skipBlockComment (fuel - 1)) (depth - 1)) (v_charsNext2 cs))) else (((v_skipBlockComment (fuel - 1)) depth) ((v_charsStep c) cs))))))))))

# 345 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentSpanOf = (fun (startP : Base_dLoc.t_Pos) (endP : Base_dLoc.t_Pos) -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine startP); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol startP); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine endP); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_posCol endP); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset startP); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posOffset endP) })

# 371 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipTrivia = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiagnostic.C_Check_OkC (cs)) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (v_isSpace c) then ((v_skipTrivia (fuel - 1)) ((v_charsStep c) cs)) else (if (c2 < 0) then (Base_dDiagnostic.C_Check_OkC (cs)) else (if (if (c = 45) then (c2 = 45) else false) then (match ((v_skipLineComment (fuel - 1)) ((v_charsStep c) cs)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__10) -> (Base_dDiagnostic.C_Check_ErrC (dtb__10))
  | Base_dDiagnostic.C_Check_OkC (dtb__11) -> ((v_skipTrivia (fuel - 1)) dtb__11)
  | _ -> failwith "DT: impossible branch"
) else (if (if (c = 123) then (c2 = 45) else false) then (match (((v_skipBlockComment (fuel - 1)) 1) ((v_charsStep c) cs)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__12) -> (Base_dDiagnostic.C_Check_ErrC (dtb__12))
  | Base_dDiagnostic.C_Check_OkC (dtb__13) -> ((v_skipTrivia (fuel - 1)) dtb__13)
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC (cs)))))))))))

# 435 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_startsWithVunaAt = (fun (cs : t_Chars) -> (if (if (if (if (((v_charsPeekAt 0) cs) = 118) then (((v_charsPeekAt 1) cs) = 117) else false) then (((v_charsPeekAt 2) cs) = 110) else false) then (((v_charsPeekAt 3) cs) = 97) else false) then (((v_charsPeekAt 4) cs) = 64) else false))

# 450 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_internalIdentEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (let c = (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (if (v_isIdentChar c) then true else (c = 64)) then (((v_internalIdentEnd (fuel - 1)) source) (off + 1)) else (Base_dDiagnostic.C_Check_OkC (off)))))))

# 443 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectInternalIdent = (fun (fuel : int) (start : int) (cs : t_Chars) -> (match (((v_internalIdentEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__14) -> (Base_dDiagnostic.C_Check_ErrC (dtb__14))
  | Base_dDiagnostic.C_Check_OkC (dtb__15) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_charsSliceAt start) dtb__15) (cs).f_Chars_charsSource); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__15) cs) }))
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_identEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (if (v_isIdentChar (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_identEnd (fuel - 1)) source) (off + 1)) else (Base_dDiagnostic.C_Check_OkC (off))))))

# 464 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectIdent = (fun (fuel : int) (start : int) (cs : t_Chars) -> (match (((v_identEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__16) -> (Base_dDiagnostic.C_Check_ErrC (dtb__16))
  | Base_dDiagnostic.C_Check_OkC (dtb__17) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_charsSliceAt start) dtb__17) (cs).f_Chars_charsSource); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__17) cs) }))
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_maxIntLiteral = 4611686018427387903

# 493 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_intLiteralEnd = (fun (fuel : int) (source : string) (off : int) (lineCol : int) (baseOff : int) (acc : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = off })) else (let c = (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (v_isDigit c) then (let d = (c - 48) in (if (acc > (if 10 = 0 then failwith "division by zero" else (v_maxIntLiteral - d) / 10)) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos { f_Chars_charsSource = source; f_Chars_charsOffset = off; f_Chars_charsLineCol = (lineCol + (off - baseOff)) }))) Base_dErrorCatalog_dLexParse.C_LexError_IntLiteralOutOfRange) else ((((((v_intLiteralEnd (fuel - 1)) source) (off + 1)) lineCol) baseOff) ((acc * 10) + d)))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = off })))))))

# 486 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectInt = (fun (fuel : int) (cs : t_Chars) (acc : int) -> (let nd_uscrut3 = ((((((v_intLiteralEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) (cs).f_Chars_charsLineCol) (cs).f_Chars_charsOffset) acc) in (match nd_uscrut3 with
  | Base_dDiagnostic.C_Check_OkC (dtb__18) -> (match dtb__18 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__20 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__20) cs) }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__21) -> (Base_dDiagnostic.C_Check_ErrC (dtb__21))
  | _ -> failwith "DT: impossible branch"
)))

# 519 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_digitRunIsFloatAt = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (false)) else (let c = (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (v_isDigit c) then (((v_digitRunIsFloatAt (fuel - 1)) source) (off + 1)) else (if (c = 46) then (Base_dDiagnostic.C_Check_OkC ((v_isDigit (let b = source in let k = (off + 1) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))))) else (Base_dDiagnostic.C_Check_OkC (false))))))))

# 515 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_digitRunIsFloat = (fun (fuel : int) (cs : t_Chars) -> (((v_digitRunIsFloatAt fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset))

# 558 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_fracEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (if (v_isDigit (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_fracEnd (fuel - 1)) source) (off + 1)) else (Base_dDiagnostic.C_Check_OkC (off))))))

# 539 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_floatBodyEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (let c = (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (v_isDigit c) then (((v_floatBodyEnd (fuel - 1)) source) (off + 1)) else (if (c = 46) then (((v_fracEnd (fuel - 1)) source) (off + 1)) else (Base_dDiagnostic.C_Check_OkC (off))))))))

# 532 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectFloat = (fun (fuel : int) (start : int) (cs : t_Chars) -> (match (((v_floatBodyEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__22) -> (Base_dDiagnostic.C_Check_ErrC (dtb__22))
  | Base_dDiagnostic.C_Check_OkC (dtb__23) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_charsSliceAt start) dtb__23) (cs).f_Chars_charsSource); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__23) cs) }))
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectFrac = (fun (fuel : int) (start : int) (cs : t_Chars) -> (match (((v_fracEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__24) -> (Base_dDiagnostic.C_Check_ErrC (dtb__24))
  | Base_dDiagnostic.C_Check_OkC (dtb__25) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_charsSliceAt start) dtb__25) (cs).f_Chars_charsSource); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__25) cs) }))
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_opEnd = (fun (fuel : int) (source : string) (off : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (off >= (String.length source)) then (Base_dDiagnostic.C_Check_OkC (off)) else (if (v_isOpChar (let b = source in let k = off in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_opEnd (fuel - 1)) source) (off + 1)) else (Base_dDiagnostic.C_Check_OkC (off))))))

# 566 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectOp = (fun (fuel : int) (start : int) (cs : t_Chars) -> (match (((v_opEnd fuel) (cs).f_Chars_charsSource) (cs).f_Chars_charsOffset) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__26) -> (Base_dDiagnostic.C_Check_ErrC (dtb__26))
  | Base_dDiagnostic.C_Check_OkC (dtb__27) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_charsSliceAt start) dtb__27) (cs).f_Chars_charsSource); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_charsNoNewlineTo dtb__27) cs) }))
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_decodeEscape = (fun (mc0 : int) -> (if (mc0 = 110) then (B_dData_dMaybe.C_Maybe_Just (10)) else (if (mc0 = 116) then (B_dData_dMaybe.C_Maybe_Just (9)) else (if (mc0 = 114) then (B_dData_dMaybe.C_Maybe_Just (13)) else (if (mc0 = 34) then (B_dData_dMaybe.C_Maybe_Just (34)) else (if (mc0 = 92) then (B_dData_dMaybe.C_Maybe_Just (92)) else (if (mc0 = 39) then (B_dData_dMaybe.C_Maybe_Just (39)) else (if (mc0 = 36) then (B_dData_dMaybe.C_Maybe_Just (36)) else B_dData_dMaybe.C_Maybe_Nothing))))))))

# 603 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_dropOpeningNewline = (fun (cs : t_Chars) -> (if (v_charsEmpty cs) then cs else (let c = (v_charsPeek cs) in (if (c = 10) then ((v_charsStep c) cs) else cs))))

# 701 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_joinSegments = (fun (acc : string B_dData_dList.t_List) (last : string) -> ((B_dData_dString.v_join "") (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (last, acc)))))

# 725 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_depthAfter = (fun (mc0 : int) (mc1 : t_Tok) -> (match mc1 with
  | C_Tok_TSym (dtb__28) -> (if (dtb__28 = "{") then (mc0 + 1) else (if (dtb__28 = "}") then (if (mc0 > 0) then (mc0 - 1) else 0) else mc0))
  | _ -> mc0
))

# 909 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelPerChar = 2

# 913 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelSlack = 4

# 917 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_sourceFuel = (fun (source : string) -> (((Frontend_dBudget.v_linearFuel v_lexerFuelPerChar) (String.length source)) v_lexerFuelSlack))

# 922 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelCovers = (fun (fuel : int) (len : int) -> (fuel >= ((v_lexerFuelPerChar * len) + v_lexerFuelSlack)))

# 925 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_sourceFuelCovers = (fun (source : string) -> ((v_lexerFuelCovers (v_sourceFuel source)) (String.length source)))

# 45 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_ptokTok = (fun (p : t_PTok) -> (match p with
  | { f_PTok_ptokTok = dtb__29; f_PTok_ptokPos = dtb__30 } -> dtb__29
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_ptokPos = (fun (p : t_PTok) -> (match p with
  | { f_PTok_ptokTok = dtb__31; f_PTok_ptokPos = dtb__32 } -> dtb__32
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsSource = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__33; f_Chars_charsOffset = dtb__34; f_Chars_charsLineCol = dtb__35 } -> dtb__33
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsOffset = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__36; f_Chars_charsOffset = dtb__37; f_Chars_charsLineCol = dtb__38 } -> dtb__37
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_setTokEnd = (fun (mc0 : t_Chars) (mc1 : t_PTok) -> (match mc1 with
  | { f_PTok_ptokTok = dtb__39; f_PTok_ptokPos = dtb__40 } -> { f_PTok_ptokTok = dtb__39; f_PTok_ptokPos = { Base_dLoc.f_Pos_posLine = (Base_dLoc.v_posLine dtb__40); Base_dLoc.f_Pos_posCol = (Base_dLoc.v_posCol dtb__40); Base_dLoc.f_Pos_posOffset = (Base_dLoc.v_posOffset dtb__40); Base_dLoc.f_Pos_posEndOffset = (v_charsOffset mc0) } }
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsSlice = (fun (start : int) (cs : t_Chars) -> (((v_charsSliceAt start) (v_charsOffset cs)) (cs).f_Chars_charsSource))

# 291 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectLineBodyGo = (fun (fuel : int) (start : int) (startP : Base_dLoc.t_Pos) (prev : t_Chars) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_charsSlice start) cs); B_dData_dTuple.f_Tuple3_t3_u1 = cs; B_dData_dTuple.f_Tuple3_t3_u2 = (if ((v_charsOffset cs) = start) then startP else (v_charsPos prev)) })) else (let c = (v_charsPeek cs) in (if (c = 10) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_charsSlice start) cs); B_dData_dTuple.f_Tuple3_t3_u1 = cs; B_dData_dTuple.f_Tuple3_t3_u2 = (if ((v_charsOffset cs) = start) then startP else (v_charsPos prev)) })) else (((((v_collectLineBodyGo (fuel - 1)) start) startP) cs) ((v_charsStep c) cs)))))))

# 288 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_collectLineBody = (fun (fuel : int) (start : int) (startP : Base_dLoc.t_Pos) (cs : t_Chars) -> (((((v_collectLineBodyGo fuel) start) startP) cs) cs))

# 304 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectBlockBody = (fun (fuel : int) (start : int) (cs : t_Chars) (depth : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedBlockComment) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (c2 < 0) then ((((v_collectBlockBody (fuel - 1)) start) ((v_charsStep c) cs)) depth) else (if (if (c = 123) then (c2 = 45) else false) then ((((v_collectBlockBody (fuel - 1)) start) (v_charsNext2 cs)) (depth + 1)) else (if (if (c = 45) then (c2 = 125) else false) then (if (depth = 1) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_charsSlice start) cs); B_dData_dTuple.f_Tuple3_t3_u1 = (v_charsNext2 cs); B_dData_dTuple.f_Tuple3_t3_u2 = (v_charsPos2 cs) })) else ((((v_collectBlockBody (fuel - 1)) start) (v_charsNext2 cs)) (depth - 1))) else ((((v_collectBlockBody (fuel - 1)) start) ((v_charsStep c) cs)) depth)))))))))

# 400 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipTriviaCommentsGo = (fun (fuel : int) (acc : t_Comment B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) })) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (let p = (v_charsPos cs) in (if (v_isSpace c) then (((v_skipTriviaCommentsGo (fuel - 1)) acc) ((v_charsStep c) cs)) else (if (c2 < 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) })) else (if (if (c = 45) then (c2 = 45) else false) then (let body = (v_charsNext2 cs) in (let nd_uscrut7 = ((((v_collectLineBody (fuel - 1)) (v_charsOffset body)) (v_charsPos2 cs)) body) in (match nd_uscrut7 with
  | Base_dDiagnostic.C_Check_OkC (dtb__41) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__42; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__44 } -> (((v_skipTriviaCommentsGo (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ f_Comment_commentKind = C_CKind_CLine; f_Comment_commentText = (v_trimTrailingSpace dtb__42); f_Comment_commentSpan = ((v_commentSpanOf p) dtb__44) }, acc))) dtb__43)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__45) -> (Base_dDiagnostic.C_Check_ErrC (dtb__45))
  | _ -> failwith "DT: impossible branch"
))) else (if (if (c = 123) then (c2 = 45) else false) then (let body = (v_charsNext2 cs) in (let nd_uscrut7 = ((((v_collectBlockBody (fuel - 1)) (v_charsOffset body)) body) 1) in (match nd_uscrut7 with
  | Base_dDiagnostic.C_Check_OkC (dtb__46) -> (match dtb__46 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__47; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__48; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__49 } -> (((v_skipTriviaCommentsGo (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ f_Comment_commentKind = C_CKind_CBlock; f_Comment_commentText = dtb__47; f_Comment_commentSpan = ((v_commentSpanOf p) dtb__49) }, acc))) dtb__48)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__50) -> (Base_dDiagnostic.C_Check_ErrC (dtb__50))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }))))))))))))

# 397 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_skipTriviaComments = (fun (fuel : int) (cs : t_Chars) -> (((v_skipTriviaCommentsGo fuel) B_dData_dList.C_List_Nil) cs))

# 677 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_scanTextEscapedGo = (fun (fuel : int) (multi : bool) (cs : t_Chars) (segStart : int) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (let c3 = ((v_charsPeekAt 2) cs) in (let p = (v_charsPos cs) in (if (if (c = 36) then (c2 = 123) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_joinSegments acc) ((v_charsSlice segStart) cs)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (if (c = 92) then (if (c2 < 0) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (match (v_decodeEscape c2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnknownEscape)
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (((((v_scanTextEscapedGo (fuel - 1)) multi) (v_charsNext2 cs)) ((v_charsOffset cs) + 2)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__51, B_dData_dList.C_List_Nil))), (B_dData_dList.C_List__x58__x58_ (((v_charsSlice segStart) cs), acc)))))
  | _ -> failwith "DT: impossible branch"
)) else (if (c = 34) then (if multi then (if (if (c2 = 34) then (c3 = 34) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_joinSegments acc) ((v_charsSlice segStart) cs)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (((((v_scanTextEscapedGo (fuel - 1)) multi) ((v_charsStep c) cs)) segStart) acc)) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_joinSegments acc) ((v_charsSlice segStart) cs)); B_dData_dTuple.f_Tuple2_t2_u1 = cs }))) else (if (if (B_dData_dBool.v_not multi) then (c = 10) else false) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (((((v_scanTextEscapedGo (fuel - 1)) multi) ((v_charsStep c) cs)) segStart) acc))))))))))))

# 674 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_scanTextEscaped = (fun (fuel : int) (multi : bool) (cs : t_Chars) (segStart : int) (prefix : string) -> (((((v_scanTextEscapedGo fuel) multi) cs) segStart) (B_dData_dList.C_List__x58__x58_ (prefix, B_dData_dList.C_List_Nil))))

# 648 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_scanTextRun = (fun (fuel : int) (multi : bool) (cs : t_Chars) (runStart : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (let c3 = ((v_charsPeekAt 2) cs) in (let p = (v_charsPos cs) in (if (if (c = 36) then (c2 = 123) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_charsSlice runStart) cs); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (if (c = 92) then (if (c2 < 0) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (match (v_decodeEscape c2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnknownEscape)
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (((((v_scanTextEscaped (fuel - 1)) multi) cs) (v_charsOffset cs)) ((v_charsSlice runStart) cs))
  | _ -> failwith "DT: impossible branch"
)) else (if (c = 34) then (if multi then (if (if (c2 = 34) then (c3 = 34) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_charsSlice runStart) cs); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else ((((v_scanTextRun (fuel - 1)) multi) ((v_charsStep c) cs)) runStart)) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_charsSlice runStart) cs); B_dData_dTuple.f_Tuple2_t2_u1 = cs }))) else (if (if (B_dData_dBool.v_not multi) then (c = 10) else false) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else ((((v_scanTextRun (fuel - 1)) multi) ((v_charsStep c) cs)) runStart))))))))))))

# 616 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_scanTemplateText = (fun (fuel : int) (multi : bool) (cs : t_Chars) (runStart : int) (parts : t_TmplPart B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (let nd_uscrut5 = ((((v_scanTextRun (fuel - 1)) multi) cs) runStart) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__53) -> (match dtb__53 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (let parts1 = (if (dtb__54 = "") then parts else (B_dData_dList.C_List__x58__x58_ ((C_TmplPart_TPText (dtb__54)), parts))) in (if (v_charsEmpty dtb__55) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos dtb__55))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedString) else (if ((v_charsPeek dtb__55) = 36) then (let nd_uscrut13 = ((((v_lexHoleTokens (fuel - 1)) 0) (v_charsNext2 dtb__55)) B_dData_dList.C_List_Nil) in (match nd_uscrut13 with
  | Base_dDiagnostic.C_Check_OkC (dtb__56) -> (match dtb__56 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__57; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 } -> (if ((v_charsPeek dtb__58) = 125) then (let cs4 = (v_charsNext dtb__58) in (((((v_scanTemplateText (fuel - 1)) multi) cs4) (v_charsOffset cs4)) (B_dData_dList.C_List__x58__x58_ ((C_TmplPart_TPHole (dtb__57)), parts1)))) else ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos dtb__55))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedInterpolation))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__59) -> (Base_dDiagnostic.C_Check_ErrC (dtb__59))
  | _ -> failwith "DT: impossible branch"
)) else (let cs3 = (if multi then (v_charsNext2 (v_charsNext dtb__55)) else ((v_charsStep 34) dtb__55)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse parts1); B_dData_dTuple.f_Tuple3_t3_u1 = cs3; B_dData_dTuple.f_Tuple3_t3_u2 = (v_charsPos cs3) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__60) -> (Base_dDiagnostic.C_Check_ErrC (dtb__60))
  | _ -> failwith "DT: impossible branch"
))))
# 706 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexHoleTokens = (fun (fuel : int) (depth : int) (cs : t_Chars) (acc : t_PTok B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (match ((v_skipTrivia (fuel - 1)) cs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__61) -> (Base_dDiagnostic.C_Check_ErrC (dtb__61))
  | Base_dDiagnostic.C_Check_OkC (dtb__62) -> (if (v_charsEmpty dtb__62) then ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt (v_charsPos dtb__62))) Base_dErrorCatalog_dLexParse.C_LexError_UnterminatedInterpolation) else (if (if ((v_charsPeek dtb__62) = 125) then (depth = 0) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 })) else (let nd_uscrut6 = ((v_lexOneToken (fuel - 1)) dtb__62) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_OkC (dtb__63) -> (match dtb__63 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> ((((v_lexHoleTokens (fuel - 1)) ((v_depthAfter depth) (dtb__64).f_PTok_ptokTok)) dtb__65) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__65) dtb__64), acc)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__66) -> (Base_dDiagnostic.C_Check_ErrC (dtb__66))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
# 731 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexOneToken = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiagnostic.v_icInternal "lexOneToken on empty input") else (let c = (v_charsPeek cs) in (let p = (v_charsPos cs) in (let next = ((v_charsStep c) cs) in (if (if (c = 64) then (v_startsWithVunaAt next) else false) then (let nd_uscrut5 = (((v_collectInternalIdent (fuel - 1)) (v_charsOffset cs)) next) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__67) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (v_classifyIdent dtb__68); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__70) -> (Base_dDiagnostic.C_Check_ErrC (dtb__70))
  | _ -> failwith "DT: impossible branch"
)) else (if (v_isIdentStart c) then (let nd_uscrut5 = (((v_collectIdent (fuel - 1)) (v_charsOffset cs)) next) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__71) -> (match dtb__71 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__72; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (v_classifyIdent dtb__72); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__74) -> (Base_dDiagnostic.C_Check_ErrC (dtb__74))
  | _ -> failwith "DT: impossible branch"
)) else (if (v_isDigit c) then (let nd_uscrut5 = ((v_digitRunIsFloat (fuel - 1)) next) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__75) -> (if dtb__75 then (let nd_uscrut8 = (((v_collectFloat (fuel - 1)) (v_charsOffset cs)) next) in (match nd_uscrut8 with
  | Base_dDiagnostic.C_Check_OkC (dtb__76) -> (match dtb__76 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__77; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__78 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TFloat (dtb__77)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__78 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__79) -> (Base_dDiagnostic.C_Check_ErrC (dtb__79))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut8 = (((v_collectInt (fuel - 1)) next) (c - 48)) in (match nd_uscrut8 with
  | Base_dDiagnostic.C_Check_OkC (dtb__80) -> (match dtb__80 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TInt (dtb__81)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__83) -> (Base_dDiagnostic.C_Check_ErrC (dtb__83))
  | _ -> failwith "DT: impossible branch"
)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__84) -> (Base_dDiagnostic.C_Check_ErrC (dtb__84))
  | _ -> failwith "DT: impossible branch"
)) else (if (c = 34) then (((v_lexStringToken (fuel - 1)) next) p) else (if (if (if (if (if (if (if (c = 40) then true else (c = 41)) then true else (c = 91)) then true else (c = 93)) then true else (c = 44)) then true else (c = 123)) then true else (c = 125)) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))))); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = next })) else (if (c = 96) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym ("`")); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = next })) else (if (v_isOpChar c) then (let nd_uscrut5 = (((v_collectOp (fuel - 1)) (v_charsOffset cs)) next) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__85) -> (match dtb__85 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__86; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__87 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym (dtb__86)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__87 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__88) -> (Base_dDiagnostic.C_Check_ErrC (dtb__88))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dErrorCatalog_dLexParse.v_lexErr0At (v_lexSpanAt p)) Base_dErrorCatalog_dLexParse.C_LexError_UnexpectedCharacter))))))))))))))
# 778 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexStringToken = (fun (fuel : int) (cs : t_Chars) (p : Base_dLoc.t_Pos) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (if (if ((v_charsPeek cs) = 34) then (((v_charsPeekAt 1) cs) = 34) else false) then (let body = (v_dropOpeningNewline (v_charsNext2 cs)) in (let nd_uscrut4 = (((((v_scanTemplateText (fuel - 1)) true) body) (v_charsOffset body)) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | Base_dDiagnostic.C_Check_OkC (dtb__89) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__90; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__91; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__92 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (true, dtb__90, dtb__92)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__91 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__93) -> (Base_dDiagnostic.C_Check_ErrC (dtb__93))
  | _ -> failwith "DT: impossible branch"
))) else (((v_lexSingleStringToken (fuel - 1)) cs) p))))
# 791 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexSingleStringToken = (fun (fuel : int) (body : t_Chars) (p : Base_dLoc.t_Pos) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (let nd_uscrut3 = (((((v_scanTemplateText (fuel - 1)) false) body) (v_charsOffset body)) B_dData_dList.C_List_Nil) in (match nd_uscrut3 with
  | Base_dDiagnostic.C_Check_OkC (dtb__94) -> (match dtb__94 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__95; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__96; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__97 } -> (let nd_uscrut12 = dtb__95 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | C_TmplPart_TPText (dtb__100) -> (match dtb__99 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TStr (dtb__100)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 }))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__95, dtb__97)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 }))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__95, dtb__97)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 }))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__95, dtb__97)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 }))
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__101) -> (Base_dDiagnostic.C_Check_ErrC (dtb__101))
  | _ -> failwith "DT: impossible branch"
))))

# 817 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsWithRev = (fun (fuel : int) (acc : t_Comment B_dData_dList.t_List) (toks : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (let nd_uscrut4 = ((v_skipTriviaComments fuel) cs) in (match nd_uscrut4 with
  | Base_dDiagnostic.C_Check_OkC (dtb__102) -> (match dtb__102 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__104 } -> (if (v_charsEmpty dtb__103) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_PTok_ptokTok = C_Tok_TEof; f_PTok_ptokPos = ((v_posWithEnd (v_charsPos dtb__103)) (v_charsOffset dtb__103)) }, toks)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__104)) acc)) })) else (let nd_uscrut11 = ((v_lexOneToken fuel) dtb__103) in (match nd_uscrut11 with
  | Base_dDiagnostic.C_Check_OkC (dtb__105) -> (match dtb__105 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__107 } -> ((((v_lexCharsWithRev (fuel - 1)) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__104)) acc)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__107) dtb__106), toks))) dtb__107)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__108) -> (Base_dDiagnostic.C_Check_ErrC (dtb__108))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__109) -> (Base_dDiagnostic.C_Check_ErrC (dtb__109))
  | _ -> failwith "DT: impossible branch"
))))

# 811 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexCharsWith = (fun (fuel : int) (acc0 : t_Comment B_dData_dList.t_List) (cs : t_Chars) -> (let nd_uscrut3 = ((((v_lexCharsWithRev fuel) acc0) B_dData_dList.C_List_Nil) cs) in (match nd_uscrut3 with
  | Base_dDiagnostic.C_Check_OkC (dtb__110) -> (match dtb__110 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__111; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__112 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__111); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__112 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__113) -> (Base_dDiagnostic.C_Check_ErrC (dtb__113))
  | _ -> failwith "DT: impossible branch"
)))

# 840 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsRev = (fun (fuel : int) (acc : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (match ((v_skipTrivia fuel) cs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__114) -> (Base_dDiagnostic.C_Check_ErrC (dtb__114))
  | Base_dDiagnostic.C_Check_OkC (dtb__115) -> (if (v_charsEmpty dtb__115) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PTok_ptokTok = C_Tok_TEof; f_PTok_ptokPos = ((v_posWithEnd (v_charsPos dtb__115)) (v_charsOffset dtb__115)) }, acc)))) else (let nd_uscrut5 = ((v_lexOneToken fuel) dtb__115) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__116) -> (match dtb__116 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__118 } -> (((v_lexCharsRev (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__118) dtb__117), acc))) dtb__118)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__119) -> (Base_dDiagnostic.C_Check_ErrC (dtb__119))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 834 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexChars = (fun (fuel : int) (cs : t_Chars) -> (match (((v_lexCharsRev fuel) B_dData_dList.C_List_Nil) cs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__120) -> (Base_dDiagnostic.C_Check_ErrC (dtb__120))
  | Base_dDiagnostic.C_Check_OkC (dtb__121) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse dtb__121)))
  | _ -> failwith "DT: impossible branch"
))

# 861 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsUpToRev = (fun (limit : int) (fuel : int) (acc : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "lexer") else (match ((v_skipTrivia fuel) cs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__122) -> (Base_dDiagnostic.C_Check_ErrC (dtb__122))
  | Base_dDiagnostic.C_Check_OkC (dtb__123) -> (if (v_charsEmpty dtb__123) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = false })) else (if ((v_charsOffset dtb__123) >= limit) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = true })) else (let nd_uscrut6 = ((v_lexOneToken fuel) dtb__123) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_OkC (dtb__124) -> (match dtb__124 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } -> ((((v_lexCharsUpToRev limit) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__126) dtb__125), acc))) dtb__126)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__127) -> (Base_dDiagnostic.C_Check_ErrC (dtb__127))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 858 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexCharsUpTo = (fun (limit : int) (fuel : int) (cs : t_Chars) -> ((((v_lexCharsUpToRev limit) fuel) B_dData_dList.C_List_Nil) cs))

# 880 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSourceWithComments = (fun (source : string) -> (((v_lexCharsWith (v_sourceFuel source)) B_dData_dList.C_List_Nil) (v_charsStart source)))

# 883 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSource = (fun (source : string) -> ((v_lexChars (v_sourceFuel source)) (v_charsStart source)))

# 886 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexComments = (fun (source : string) -> (let nd_uscrut1 = (v_lexSourceWithComments source) in (match nd_uscrut1 with
  | Base_dDiagnostic.C_Check_OkC (dtb__128) -> (match dtb__128 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (Base_dDiagnostic.C_Check_OkC (dtb__130))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__131) -> (Base_dDiagnostic.C_Check_ErrC (dtb__131))
  | _ -> failwith "DT: impossible branch"
)))

# 52 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsLineCol = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__132; f_Chars_charsOffset = dtb__133; f_Chars_charsLineCol = dtb__134 } -> dtb__134
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentKind = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__135; f_Comment_commentText = dtb__136; f_Comment_commentSpan = dtb__137 } -> dtb__135
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentText = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__138; f_Comment_commentText = dtb__139; f_Comment_commentSpan = dtb__140 } -> dtb__139
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentSpan = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__141; f_Comment_commentText = dtb__142; f_Comment_commentSpan = dtb__143 } -> dtb__143
  | _ -> failwith "DT: impossible branch"
))
