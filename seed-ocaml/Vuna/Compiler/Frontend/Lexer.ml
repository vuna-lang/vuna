open Vuna_runtime
type t_TmplPart = C_TmplPart_TPText of (string) | C_TmplPart_TPHole of (t_PTok B_dData_dList.t_List)
and t_Tok = C_Tok_TIdent of (string) | C_Tok_TKw of (string) | C_Tok_TInt of (int) | C_Tok_TStr of (string) | C_Tok_TTmpl of (bool) * (t_TmplPart B_dData_dList.t_List) * (Base_dSource.t_Pos) | C_Tok_TSym of (string) | C_Tok_TEof | C_Tok_TFloat of (string)
and t_PTok = { f_PTok_ptokTok : t_Tok; f_PTok_ptokPos : Base_dSource.t_Pos }
and t_Chars = { f_Chars_charsSource : string; f_Chars_charsOffset : int; f_Chars_charsLine : int; f_Chars_charsCol : int }
and t_CKind = C_CKind_CLine | C_CKind_CBlock
and t_Comment = { f_Comment_commentKind : t_CKind; f_Comment_commentText : string; f_Comment_commentSpan : Base_dSource.t_Span }

# 55 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPos = (fun (cs : t_Chars) -> { Base_dSource.f_Pos_posLine = (cs).f_Chars_charsLine; Base_dSource.f_Pos_posCol = (cs).f_Chars_charsCol; Base_dSource.f_Pos_posOffset = (cs).f_Chars_charsOffset; Base_dSource.f_Pos_posEndOffset = (cs).f_Chars_charsOffset })

# 59 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsEmpty = (fun (cs : t_Chars) -> ((cs).f_Chars_charsOffset >= (String.length (cs).f_Chars_charsSource)))

# 62 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPeek = (fun (cs : t_Chars) -> (let b = (cs).f_Chars_charsSource in let k = (cs).f_Chars_charsOffset in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)))

# 65 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPeekAt = (fun (k : int) (cs : t_Chars) -> (let b = (cs).f_Chars_charsSource in let k = ((cs).f_Chars_charsOffset + k) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)))

# 69 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsStep = (fun (c : int) (cs : t_Chars) -> (if (c = 10) then { f_Chars_charsSource = (cs).f_Chars_charsSource; f_Chars_charsOffset = ((cs).f_Chars_charsOffset + 1); f_Chars_charsLine = ((cs).f_Chars_charsLine + 1); f_Chars_charsCol = 1 } else { f_Chars_charsSource = (cs).f_Chars_charsSource; f_Chars_charsOffset = ((cs).f_Chars_charsOffset + 1); f_Chars_charsLine = (cs).f_Chars_charsLine; f_Chars_charsCol = ((cs).f_Chars_charsCol + 1) }))

# 77 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsNext = (fun (cs : t_Chars) -> ((v_charsStep (v_charsPeek cs)) cs))

# 81 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsNext2 = (fun (cs : t_Chars) -> (v_charsNext (v_charsNext cs)))

# 95 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_posWithEnd = (fun (p : Base_dSource.t_Pos) (end_ : int) -> { Base_dSource.f_Pos_posLine = (Base_dSource.v_posLine p); Base_dSource.f_Pos_posCol = (Base_dSource.v_posCol p); Base_dSource.f_Pos_posOffset = (Base_dSource.v_posOffset p); Base_dSource.f_Pos_posEndOffset = end_ })

# 98 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSpanAt = (fun (mc0 : Base_dSource.t_Pos) -> (match mc0 with
  | { Base_dSource.f_Pos_posLine = dtb__0; Base_dSource.f_Pos_posCol = dtb__1; Base_dSource.f_Pos_posOffset = dtb__2; Base_dSource.f_Pos_posEndOffset = dtb__3 } -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = dtb__0; Base_dSource.f_Span_spanStartCol = dtb__1; Base_dSource.f_Span_spanEndLine = dtb__0; Base_dSource.f_Span_spanEndCol = dtb__1; Base_dSource.f_Span_spanStartOffset = dtb__2; Base_dSource.f_Span_spanEndOffset = dtb__2 }
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_advanceChar = (fun (mc0 : int) (mc1 : Base_dSource.t_Pos) -> (match mc1 with
  | { Base_dSource.f_Pos_posLine = dtb__4; Base_dSource.f_Pos_posCol = dtb__5; Base_dSource.f_Pos_posOffset = dtb__6; Base_dSource.f_Pos_posEndOffset = dtb__7 } -> (if (mc0 = 10) then { Base_dSource.f_Pos_posLine = (dtb__4 + 1); Base_dSource.f_Pos_posCol = 1; Base_dSource.f_Pos_posOffset = (dtb__6 + 1); Base_dSource.f_Pos_posEndOffset = (dtb__6 + 1) } else { Base_dSource.f_Pos_posLine = dtb__4; Base_dSource.f_Pos_posCol = (dtb__5 + 1); Base_dSource.f_Pos_posOffset = (dtb__6 + 1); Base_dSource.f_Pos_posEndOffset = (dtb__6 + 1) })
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsPos2 = (fun (cs : t_Chars) -> ((v_advanceChar (v_charsPeek cs)) (v_charsPos cs)))

# 105 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isUpperChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 108 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isLowerChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 111 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isIdentStart = (fun (c : int) -> (if (if (v_isUpperChar c) then true else (v_isLowerChar c)) then true else (c = 95)))

# 117 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isDigit = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 114 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isIdentChar = (fun (c : int) -> (if (if (v_isIdentStart c) then true else (v_isDigit c)) then true else (c = 39)))

# 120 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isSpace = (fun (c : int) -> (if (if (if (c = 32) then true else (c = 9)) then true else (c = 10)) then true else (c = 13)))

# 123 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isOpChar = (fun (c : int) -> (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (c = 33) then true else (c = 36)) then true else (c = 37)) then true else (c = 38)) then true else (c = 42)) then true else (c = 43)) then true else (c = 45)) then true else (c = 46)) then true else (c = 47)) then true else (c = 60)) then true else (c = 61)) then true else (c = 62)) then true else (c = 63)) then true else (c = 64)) then true else (c = 92)) then true else (c = 94)) then true else (c = 124)) then true else (c = 126)) then true else (c = 58)))

# 157 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_allOpChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (v_isOpChar dtb__8) then (v_allOpChars dtb__9) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isSymbolName = (fun (name : string) -> (match (B_dData_dList.dtp_unpack name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__10 -> (v_allOpChars dtb__10)
))

# 166 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_isKeyword = (fun (s : string) -> (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (if (s = "data") then true else (s = "newtype")) then true else (s = "axiom")) then true else (s = "extern")) then true else (s = "case")) then true else (s = "of")) then true else (s = "let")) then true else (s = "in")) then true else (s = "if")) then true else (s = "then")) then true else (s = "else")) then true else (s = "where")) then true else (s = "linear")) then true else (s = "transparent")) then true else (s = "opaque")) then true else (s = "Type")) then true else (s = "import")) then true else (s = "module")) then true else (s = "qualified")) then true else (s = "as")) then true else (s = "record")) then true else (s = "class")) then true else (s = "instance")) then true else (s = "deriving")) then true else (s = "do")) then true else (s = "perform")) then true else (s = "handle")) then true else (s = "infixl")) then true else (s = "infixr")) then true else (s = "infix")))

# 219 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_classifyIdent = (fun (s : string) -> (if (v_isKeyword s) then (C_Tok_TKw (s)) else (C_Tok_TIdent (s))))

# 237 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_dropTrailingSpace = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (if (if (dtb__11 = 32) then true else (dtb__11 = 9)) then true else (dtb__11 = 13)) then (v_dropTrailingSpace dtb__12) else (B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_trimTrailingSpace = (fun (s : string) -> (B_dData_dList.dtp_pack (B_dData_dList.v_reverse (v_dropTrailingSpace (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack s))))))

# 243 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectLineBody = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) (endP : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple3_t3_u1 = cs; B_dData_dTuple.f_Tuple3_t3_u2 = endP })) else (let c = (v_charsPeek cs) in (if (c = 10) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple3_t3_u1 = cs; B_dData_dTuple.f_Tuple3_t3_u2 = endP })) else ((((v_collectLineBody (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) (v_charsPos cs)))))))

# 255 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectBlockBody = (fun (fuel : int) (cs : t_Chars) (depth : int) (acc : int B_dData_dList.t_List) (_uendP : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedBlockComment) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (c2 < 0) then (((((v_collectBlockBody (fuel - 1)) ((v_charsStep c) cs)) depth) (B_dData_dList.C_List__x58__x58_ (c, acc))) (v_charsPos cs)) else (if (if (c = 123) then (c2 = 45) else false) then (((((v_collectBlockBody (fuel - 1)) (v_charsNext2 cs)) (depth + 1)) (B_dData_dList.C_List__x58__x58_ (c2, (B_dData_dList.C_List__x58__x58_ (c, acc))))) (v_charsPos2 cs)) else (if (if (c = 45) then (c2 = 125) else false) then (if (depth = 1) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple3_t3_u1 = (v_charsNext2 cs); B_dData_dTuple.f_Tuple3_t3_u2 = (v_charsPos2 cs) })) else (((((v_collectBlockBody (fuel - 1)) (v_charsNext2 cs)) (depth - 1)) (B_dData_dList.C_List__x58__x58_ (c2, (B_dData_dList.C_List__x58__x58_ (c, acc))))) (v_charsPos2 cs))) else (((((v_collectBlockBody (fuel - 1)) ((v_charsStep c) cs)) depth) (B_dData_dList.C_List__x58__x58_ (c, acc))) (v_charsPos cs))))))))))

# 268 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipLineComment = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC (cs)) else (let c = (v_charsPeek cs) in (if (c = 10) then (Base_dDiag.C_Check_OkC (cs)) else ((v_skipLineComment (fuel - 1)) ((v_charsStep c) cs)))))))

# 280 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipBlockComment = (fun (fuel : int) (depth : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedBlockComment) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (c2 < 0) then (((v_skipBlockComment (fuel - 1)) depth) ((v_charsStep c) cs)) else (if (if (c = 123) then (c2 = 45) else false) then (((v_skipBlockComment (fuel - 1)) (depth + 1)) (v_charsNext2 cs)) else (if (if (c = 45) then (c2 = 125) else false) then (if (depth = 1) then (Base_dDiag.C_Check_OkC ((v_charsNext2 cs))) else (((v_skipBlockComment (fuel - 1)) (depth - 1)) (v_charsNext2 cs))) else (((v_skipBlockComment (fuel - 1)) depth) ((v_charsStep c) cs))))))))))

# 292 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentSpanOf = (fun (startP : Base_dSource.t_Pos) (endP : Base_dSource.t_Pos) -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine startP); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol startP); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine endP); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol endP); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset startP); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset endP) })

# 318 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipTrivia = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC (cs)) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (if (v_isSpace c) then ((v_skipTrivia (fuel - 1)) ((v_charsStep c) cs)) else (if (c2 < 0) then (Base_dDiag.C_Check_OkC (cs)) else (if (if (c = 45) then (c2 = 45) else false) then (match ((v_skipLineComment (fuel - 1)) ((v_charsStep c) cs)) with
  | Base_dDiag.C_Check_ErrC (dtb__13) -> (Base_dDiag.C_Check_ErrC (dtb__13))
  | Base_dDiag.C_Check_OkC (dtb__14) -> ((v_skipTrivia (fuel - 1)) dtb__14)
  | _ -> failwith "DT: impossible branch"
) else (if (if (c = 123) then (c2 = 45) else false) then (match (((v_skipBlockComment (fuel - 1)) 1) ((v_charsStep c) cs)) with
  | Base_dDiag.C_Check_ErrC (dtb__15) -> (Base_dDiag.C_Check_ErrC (dtb__15))
  | Base_dDiag.C_Check_OkC (dtb__16) -> ((v_skipTrivia (fuel - 1)) dtb__16)
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC (cs)))))))))))

# 347 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_skipTriviaCommentsGo = (fun (fuel : int) (acc : t_Comment B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) })) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (let p = (v_charsPos cs) in (if (v_isSpace c) then (((v_skipTriviaCommentsGo (fuel - 1)) acc) ((v_charsStep c) cs)) else (if (c2 < 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) })) else (if (if (c = 45) then (c2 = 45) else false) then (let nd_uscrut6 = ((((v_collectLineBody (fuel - 1)) (v_charsNext2 cs)) B_dData_dList.C_List_Nil) (v_charsPos2 cs)) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__17) -> (match dtb__17 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__18; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__19; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__20 } -> (((v_skipTriviaCommentsGo (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ f_Comment_commentKind = C_CKind_CLine; f_Comment_commentText = (v_trimTrailingSpace dtb__18); f_Comment_commentSpan = ((v_commentSpanOf p) dtb__20) }, acc))) dtb__19)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__21) -> (Base_dDiag.C_Check_ErrC (dtb__21))
  | _ -> failwith "DT: impossible branch"
)) else (if (if (c = 123) then (c2 = 45) else false) then (let nd_uscrut6 = (((((v_collectBlockBody (fuel - 1)) (v_charsNext2 cs)) 1) B_dData_dList.C_List_Nil) (v_charsPos2 cs)) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__22) -> (match dtb__22 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__23; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__24; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__25 } -> (((v_skipTriviaCommentsGo (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ f_Comment_commentKind = C_CKind_CBlock; f_Comment_commentText = dtb__23; f_Comment_commentSpan = ((v_commentSpanOf p) dtb__25) }, acc))) dtb__24)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__26) -> (Base_dDiag.C_Check_ErrC (dtb__26))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }))))))))))))

# 344 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_skipTriviaComments = (fun (fuel : int) (cs : t_Chars) -> (((v_skipTriviaCommentsGo fuel) B_dData_dList.C_List_Nil) cs))

# 378 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_startsWithVunaAt = (fun (cs : t_Chars) -> (if (if (if (if (((v_charsPeekAt 0) cs) = 118) then (((v_charsPeekAt 1) cs) = 117) else false) then (((v_charsPeekAt 2) cs) = 110) else false) then (((v_charsPeekAt 3) cs) = 97) else false) then (((v_charsPeekAt 4) cs) = 64) else false))

# 385 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectInternalIdent = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (if (v_isIdentChar c) then true else (c = 64)) then (((v_collectInternalIdent (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })))))))

# 396 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectIdent = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (v_isIdentChar c) then (((v_collectIdent (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (if (if (c = 46) then (v_isIdentStart ((v_charsPeekAt 1) cs)) else false) then (((v_collectIdent (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs }))))))))

# 409 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_maxIntLiteral = 4611686018427387903

# 414 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectInt = (fun (fuel : int) (cs : t_Chars) (acc : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (v_isDigit c) then (let d = (c - 48) in (if (acc > (
# 425 "Vuna/Compiler/Frontend/Lexer.vuna"
dtp_at "Vuna/Compiler/Frontend/Lexer.vuna:425:17" (fun () -> (if 10 = 0 then failwith "division by zero" else (v_maxIntLiteral - d) / 10)))) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dDiagnostics_dFrontend.C_LexDiag_IntLiteralOutOfRange) else (((v_collectInt (fuel - 1)) ((v_charsStep c) cs)) ((acc * 10) + d)))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = cs })))))))

# 436 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_digitRunIsFloat = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC (false)) else (let c = (v_charsPeek cs) in (if (v_isDigit c) then ((v_digitRunIsFloat (fuel - 1)) ((v_charsStep c) cs)) else (if (c = 46) then (Base_dDiag.C_Check_OkC ((v_isDigit ((v_charsPeekAt 1) cs)))) else (Base_dDiag.C_Check_OkC (false))))))))

# 461 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectFrac = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (v_isDigit c) then (((v_collectFrac (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })))))))

# 449 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectFloat = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (v_isDigit c) then (((v_collectFloat (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (if (c = 46) then (((v_collectFrac (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs }))))))))

# 472 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_collectOp = (fun (fuel : int) (cs : t_Chars) (acc : int B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })) else (let c = (v_charsPeek cs) in (if (v_isOpChar c) then (((v_collectOp (fuel - 1)) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse acc)); B_dData_dTuple.f_Tuple2_t2_u1 = cs })))))))

# 495 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_decodeEscape = (fun (mc0 : int) -> (if (mc0 = 110) then (B_dData_dMaybe.C_Maybe_Just (10)) else (if (mc0 = 116) then (B_dData_dMaybe.C_Maybe_Just (9)) else (if (mc0 = 114) then (B_dData_dMaybe.C_Maybe_Just (13)) else (if (mc0 = 34) then (B_dData_dMaybe.C_Maybe_Just (34)) else (if (mc0 = 92) then (B_dData_dMaybe.C_Maybe_Just (92)) else (if (mc0 = 39) then (B_dData_dMaybe.C_Maybe_Just (39)) else (if (mc0 = 36) then (B_dData_dMaybe.C_Maybe_Just (36)) else B_dData_dMaybe.C_Maybe_Nothing))))))))

# 505 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_dropOpeningNewline = (fun (cs : t_Chars) -> (if (v_charsEmpty cs) then cs else (let c = (v_charsPeek cs) in (if (c = 10) then ((v_charsStep c) cs) else cs))))

# 514 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_flushText = (fun (mc0 : int B_dData_dList.t_List) (mc1 : t_TmplPart B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> (B_dData_dList.C_List__x58__x58_ ((C_TmplPart_TPText ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc0)))), mc1))
))

# 584 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_depthAfter = (fun (mc0 : int) (mc1 : t_Tok) -> (match mc1 with
  | C_Tok_TSym (dtb__27) -> (if (dtb__27 = "{") then (mc0 + 1) else (if (dtb__27 = "}") then (if (mc0 > 0) then (mc0 - 1) else 0) else mc0))
  | _ -> mc0
))

# 766 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelPerChar = 2

# 770 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelSlack = 4

# 774 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_sourceFuel = (fun (source : string) -> (((Frontend_dBudget.v_linearFuel v_lexerFuelPerChar) (String.length source)) v_lexerFuelSlack))

# 779 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexerFuelCovers = (fun (fuel : int) (len : int) -> (fuel >= ((v_lexerFuelPerChar * len) + v_lexerFuelSlack)))

# 782 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_sourceFuelCovers = (fun (source : string) -> ((v_lexerFuelCovers (v_sourceFuel source)) (String.length source)))

# 43 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_ptokTok = (fun (p : t_PTok) -> (match p with
  | { f_PTok_ptokTok = dtb__28; f_PTok_ptokPos = dtb__29 } -> dtb__28
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_ptokPos = (fun (p : t_PTok) -> (match p with
  | { f_PTok_ptokTok = dtb__30; f_PTok_ptokPos = dtb__31 } -> dtb__31
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsSource = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__32; f_Chars_charsOffset = dtb__33; f_Chars_charsLine = dtb__34; f_Chars_charsCol = dtb__35 } -> dtb__32
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsOffset = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__36; f_Chars_charsOffset = dtb__37; f_Chars_charsLine = dtb__38; f_Chars_charsCol = dtb__39 } -> dtb__37
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_setTokEnd = (fun (mc0 : t_Chars) (mc1 : t_PTok) -> (match mc1 with
  | { f_PTok_ptokTok = dtb__40; f_PTok_ptokPos = dtb__41 } -> { f_PTok_ptokTok = dtb__40; f_PTok_ptokPos = { Base_dSource.f_Pos_posLine = (Base_dSource.v_posLine dtb__41); Base_dSource.f_Pos_posCol = (Base_dSource.v_posCol dtb__41); Base_dSource.f_Pos_posOffset = (Base_dSource.v_posOffset dtb__41); Base_dSource.f_Pos_posEndOffset = (v_charsOffset mc0) } }
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_scanTemplateText = (fun (fuel : int) (multi : bool) (cs : t_Chars) (acc : int B_dData_dList.t_List) (parts : t_TmplPart B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt (v_charsPos cs))) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedString) else (let c = (v_charsPeek cs) in (let c2 = ((v_charsPeekAt 1) cs) in (let c3 = ((v_charsPeekAt 2) cs) in (let p = (v_charsPos cs) in (if (c = 36) then (if (c2 = 123) then (let nd_uscrut9 = ((((v_lexHoleTokens (fuel - 1)) 0) (v_charsNext2 cs)) B_dData_dList.C_List_Nil) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__42) -> (match dtb__42 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (if ((v_charsPeek dtb__44) = 125) then (((((v_scanTemplateText (fuel - 1)) multi) (v_charsNext dtb__44)) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((C_TmplPart_TPHole (dtb__43)), ((v_flushText acc) parts)))) else ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt p)) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedInterpolation))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__45) -> (Base_dDiag.C_Check_ErrC (dtb__45))
  | _ -> failwith "DT: impossible branch"
)) else (((((v_scanTemplateText (fuel - 1)) multi) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) parts)) else (if (c = 92) then (if (c2 < 0) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt p)) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedString) else (match (v_decodeEscape c2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt p)) Base_dDiagnostics_dFrontend.C_LexDiag_UnknownEscape)
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (((((v_scanTemplateText (fuel - 1)) multi) (v_charsNext2 cs)) (B_dData_dList.C_List__x58__x58_ (dtb__46, acc))) parts)
  | _ -> failwith "DT: impossible branch"
)) else (if (if multi then (c = 34) else false) then (if (if (c2 = 34) then (c3 = 34) else false) then (let cs3 = (v_charsNext2 (v_charsNext cs)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse ((v_flushText acc) parts)); B_dData_dTuple.f_Tuple3_t3_u1 = cs3; B_dData_dTuple.f_Tuple3_t3_u2 = (v_charsPos cs3) }))) else (((((v_scanTemplateText (fuel - 1)) multi) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) parts)) else (if (if (B_dData_dBool.v_not multi) then (c = 34) else false) then (let cs2 = ((v_charsStep c) cs) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse ((v_flushText acc) parts)); B_dData_dTuple.f_Tuple3_t3_u1 = cs2; B_dData_dTuple.f_Tuple3_t3_u2 = (v_charsPos cs2) }))) else (if (if (B_dData_dBool.v_not multi) then (c = 10) else false) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt p)) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedString) else (((((v_scanTemplateText (fuel - 1)) multi) ((v_charsStep c) cs)) (B_dData_dList.C_List__x58__x58_ (c, acc))) parts)))))))))))))
# 565 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexHoleTokens = (fun (fuel : int) (depth : int) (cs : t_Chars) (acc : t_PTok B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (match ((v_skipTrivia (fuel - 1)) cs) with
  | Base_dDiag.C_Check_ErrC (dtb__47) -> (Base_dDiag.C_Check_ErrC (dtb__47))
  | Base_dDiag.C_Check_OkC (dtb__48) -> (if (v_charsEmpty dtb__48) then ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt (v_charsPos dtb__48))) Base_dDiagnostics_dFrontend.C_LexDiag_UnterminatedInterpolation) else (if (if ((v_charsPeek dtb__48) = 125) then (depth = 0) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__48 })) else (let nd_uscrut6 = ((v_lexOneToken (fuel - 1)) dtb__48) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__49) -> (match dtb__49 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> ((((v_lexHoleTokens (fuel - 1)) ((v_depthAfter depth) (dtb__50).f_PTok_ptokTok)) dtb__51) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__51) dtb__50), acc)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__52) -> (Base_dDiag.C_Check_ErrC (dtb__52))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
# 590 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexOneToken = (fun (fuel : int) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (v_charsEmpty cs) then (Base_dDiag.v_icInternal "lexOneToken on empty input") else (let c = (v_charsPeek cs) in (let p = (v_charsPos cs) in (let next = ((v_charsStep c) cs) in (if (if (c = 64) then (v_startsWithVunaAt next) else false) then (let nd_uscrut5 = (((v_collectInternalIdent (fuel - 1)) next) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__53) -> (match dtb__53 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (v_classifyIdent dtb__54); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__56) -> (Base_dDiag.C_Check_ErrC (dtb__56))
  | _ -> failwith "DT: impossible branch"
)) else (if (v_isIdentStart c) then (let nd_uscrut5 = (((v_collectIdent (fuel - 1)) next) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__57) -> (match dtb__57 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__58; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (v_classifyIdent dtb__58); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__60) -> (Base_dDiag.C_Check_ErrC (dtb__60))
  | _ -> failwith "DT: impossible branch"
)) else (if (v_isDigit c) then (let nd_uscrut5 = ((v_digitRunIsFloat (fuel - 1)) next) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__61) -> (if dtb__61 then (let nd_uscrut8 = (((v_collectFloat (fuel - 1)) next) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) in (match nd_uscrut8 with
  | Base_dDiag.C_Check_OkC (dtb__62) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TFloat (dtb__63)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__65) -> (Base_dDiag.C_Check_ErrC (dtb__65))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut8 = (((v_collectInt (fuel - 1)) next) (c - 48)) in (match nd_uscrut8 with
  | Base_dDiag.C_Check_OkC (dtb__66) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TInt (dtb__67)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__69) -> (Base_dDiag.C_Check_ErrC (dtb__69))
  | _ -> failwith "DT: impossible branch"
)))
  | Base_dDiag.C_Check_ErrC (dtb__70) -> (Base_dDiag.C_Check_ErrC (dtb__70))
  | _ -> failwith "DT: impossible branch"
)) else (if (c = 34) then (((v_lexStringToken (fuel - 1)) next) p) else (if (if (if (if (if (if (if (c = 40) then true else (c = 41)) then true else (c = 91)) then true else (c = 93)) then true else (c = 44)) then true else (c = 123)) then true else (c = 125)) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))))); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = next })) else (if (c = 96) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym ("`")); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = next })) else (if (v_isOpChar c) then (let nd_uscrut5 = (((v_collectOp (fuel - 1)) next) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__71) -> (match dtb__71 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__72; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TSym (dtb__72)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__74) -> (Base_dDiag.C_Check_ErrC (dtb__74))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dFrontend.v_lexErr0At (v_lexSpanAt p)) Base_dDiagnostics_dFrontend.C_LexDiag_UnexpectedCharacter))))))))))))))
# 637 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexStringToken = (fun (fuel : int) (cs : t_Chars) (p : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (if (if ((v_charsPeek cs) = 34) then (((v_charsPeekAt 1) cs) = 34) else false) then (let nd_uscrut3 = (((((v_scanTemplateText (fuel - 1)) true) (v_dropOpeningNewline (v_charsNext2 cs))) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__75) -> (match dtb__75 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__76; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__77; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__78 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (true, dtb__76, dtb__78)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__79) -> (Base_dDiag.C_Check_ErrC (dtb__79))
  | _ -> failwith "DT: impossible branch"
)) else (((v_lexSingleStringToken (fuel - 1)) cs) p))))
# 648 "Vuna/Compiler/Frontend/Lexer.vuna"
and v_lexSingleStringToken = (fun (fuel : int) (body : t_Chars) (p : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (let nd_uscrut3 = (((((v_scanTemplateText (fuel - 1)) false) body) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__80) -> (match dtb__80 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__81; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__82; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__83 } -> (let nd_uscrut12 = dtb__81 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__84 with
  | C_TmplPart_TPText (dtb__86) -> (match dtb__85 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TStr (dtb__86)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 }))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__81, dtb__83)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 }))
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__81, dtb__83)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 }))
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_PTok_ptokTok = (C_Tok_TTmpl (false, dtb__81, dtb__83)); f_PTok_ptokPos = p }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 }))
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__87) -> (Base_dDiag.C_Check_ErrC (dtb__87))
  | _ -> failwith "DT: impossible branch"
))))

# 674 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsWithRev = (fun (fuel : int) (acc : t_Comment B_dData_dList.t_List) (toks : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (let nd_uscrut4 = ((v_skipTriviaComments fuel) cs) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_OkC (dtb__88) -> (match dtb__88 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (if (v_charsEmpty dtb__89) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_PTok_ptokTok = C_Tok_TEof; f_PTok_ptokPos = ((v_posWithEnd (v_charsPos dtb__89)) (v_charsOffset dtb__89)) }, toks)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__90)) acc)) })) else (let nd_uscrut11 = ((v_lexOneToken fuel) dtb__89) in (match nd_uscrut11 with
  | Base_dDiag.C_Check_OkC (dtb__91) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__92; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__93 } -> ((((v_lexCharsWithRev (fuel - 1)) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__90)) acc)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__93) dtb__92), toks))) dtb__93)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__94) -> (Base_dDiag.C_Check_ErrC (dtb__94))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__95) -> (Base_dDiag.C_Check_ErrC (dtb__95))
  | _ -> failwith "DT: impossible branch"
))))

# 668 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexCharsWith = (fun (fuel : int) (acc0 : t_Comment B_dData_dList.t_List) (cs : t_Chars) -> (let nd_uscrut3 = ((((v_lexCharsWithRev fuel) acc0) B_dData_dList.C_List_Nil) cs) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__96) -> (match dtb__96 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__97); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__99) -> (Base_dDiag.C_Check_ErrC (dtb__99))
  | _ -> failwith "DT: impossible branch"
)))

# 697 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsRev = (fun (fuel : int) (acc : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (match ((v_skipTrivia fuel) cs) with
  | Base_dDiag.C_Check_ErrC (dtb__100) -> (Base_dDiag.C_Check_ErrC (dtb__100))
  | Base_dDiag.C_Check_OkC (dtb__101) -> (if (v_charsEmpty dtb__101) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PTok_ptokTok = C_Tok_TEof; f_PTok_ptokPos = ((v_posWithEnd (v_charsPos dtb__101)) (v_charsOffset dtb__101)) }, acc)))) else (let nd_uscrut5 = ((v_lexOneToken fuel) dtb__101) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__102) -> (match dtb__102 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__104 } -> (((v_lexCharsRev (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__104) dtb__103), acc))) dtb__104)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__105) -> (Base_dDiag.C_Check_ErrC (dtb__105))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 691 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexChars = (fun (fuel : int) (cs : t_Chars) -> (match (((v_lexCharsRev fuel) B_dData_dList.C_List_Nil) cs) with
  | Base_dDiag.C_Check_ErrC (dtb__106) -> (Base_dDiag.C_Check_ErrC (dtb__106))
  | Base_dDiag.C_Check_OkC (dtb__107) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse dtb__107)))
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Frontend/Lexer.vuna"
let rec v_lexCharsUpToRev = (fun (limit : int) (fuel : int) (acc : t_PTok B_dData_dList.t_List) (cs : t_Chars) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "lexer") else (match ((v_skipTrivia fuel) cs) with
  | Base_dDiag.C_Check_ErrC (dtb__108) -> (Base_dDiag.C_Check_ErrC (dtb__108))
  | Base_dDiag.C_Check_OkC (dtb__109) -> (if (v_charsEmpty dtb__109) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = false })) else (if ((v_charsOffset dtb__109) >= limit) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = true })) else (let nd_uscrut6 = ((v_lexOneToken fuel) dtb__109) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__110) -> (match dtb__110 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__111; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__112 } -> ((((v_lexCharsUpToRev limit) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (((v_setTokEnd dtb__112) dtb__111), acc))) dtb__112)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__113) -> (Base_dDiag.C_Check_ErrC (dtb__113))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 715 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexCharsUpTo = (fun (limit : int) (fuel : int) (cs : t_Chars) -> ((((v_lexCharsUpToRev limit) fuel) B_dData_dList.C_List_Nil) cs))

# 737 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSourceWithComments = (fun (source : string) -> (((v_lexCharsWith (v_sourceFuel source)) B_dData_dList.C_List_Nil) { f_Chars_charsSource = source; f_Chars_charsOffset = 0; f_Chars_charsLine = 1; f_Chars_charsCol = 1 }))

# 740 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexSource = (fun (source : string) -> ((v_lexChars (v_sourceFuel source)) { f_Chars_charsSource = source; f_Chars_charsOffset = 0; f_Chars_charsLine = 1; f_Chars_charsCol = 1 }))

# 743 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_lexComments = (fun (source : string) -> (let nd_uscrut1 = (v_lexSourceWithComments source) in (match nd_uscrut1 with
  | Base_dDiag.C_Check_OkC (dtb__114) -> (match dtb__114 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> (Base_dDiag.C_Check_OkC (dtb__116))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__117) -> (Base_dDiag.C_Check_ErrC (dtb__117))
  | _ -> failwith "DT: impossible branch"
)))

# 49 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsLine = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__118; f_Chars_charsOffset = dtb__119; f_Chars_charsLine = dtb__120; f_Chars_charsCol = dtb__121 } -> dtb__120
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_charsCol = (fun (p : t_Chars) -> (match p with
  | { f_Chars_charsSource = dtb__122; f_Chars_charsOffset = dtb__123; f_Chars_charsLine = dtb__124; f_Chars_charsCol = dtb__125 } -> dtb__125
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentKind = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__126; f_Comment_commentText = dtb__127; f_Comment_commentSpan = dtb__128 } -> dtb__126
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentText = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__129; f_Comment_commentText = dtb__130; f_Comment_commentSpan = dtb__131 } -> dtb__130
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Frontend/Lexer.vuna"
let v_commentSpan = (fun (p : t_Comment) -> (match p with
  | { f_Comment_commentKind = dtb__132; f_Comment_commentText = dtb__133; f_Comment_commentSpan = dtb__134 } -> dtb__134
  | _ -> failwith "DT: impossible branch"
))
