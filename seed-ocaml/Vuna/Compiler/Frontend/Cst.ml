open Vuna_runtime
type t_TriviaKind = C_TriviaKind_TrivSpace | C_TriviaKind_TrivLineComment | C_TriviaKind_TrivBlockComment
and t_Trivia = { f_Trivia_triviaKind : t_TriviaKind; f_Trivia_triviaText : string; f_Trivia_triviaSpan : Base_dSource.t_Span }
and t_CstToken = { f_CstToken_cstTag : string; f_CstToken_cstText : string; f_CstToken_cstSpan : Base_dSource.t_Span; f_CstToken_cstLeading : t_Trivia B_dData_dList.t_List }
and t_LineCur = { f_LineCur_lcOff : int; f_LineCur_lcLine : int; f_LineCur_lcCol : int; f_LineCur_lcOffset : int }
and t_TrivComment = { f_TrivComment_tcommKind : Frontend_dLexer.t_CKind; f_TrivComment_tcommSpan : Base_dSource.t_Span; f_TrivComment_tcommStart : int; f_TrivComment_tcommEnd : int }
and t_CstKind = C_CstKind_CstFileKind | C_CstKind_CstModHeadKind | C_CstKind_CstImportKind | C_CstKind_CstFixityKind | C_CstKind_CstExportItemKind | C_CstKind_CstDeclKind | C_CstKind_CstCtorKind | C_CstKind_CstFieldKind | C_CstKind_CstMethodKind | C_CstKind_CstBindingKind | C_CstKind_CstAltKind | C_CstKind_CstExprKind | C_CstKind_CstPatKind | C_CstKind_CstDoStmtKind | C_CstKind_CstMacroKind
and t_CstSurface = { f_CstSurface_cstParenDepth : int; f_CstSurface_cstBacktick : bool; f_CstSurface_cstSection : t_SectionShape B_dData_dMaybe.t_Maybe; f_CstSurface_cstInterpMulti : bool B_dData_dMaybe.t_Maybe; f_CstSurface_cstHoleTrees : t_CstNode B_dData_dList.t_List }
and t_CstNode = C_CstNode_CstLeaf of (t_CstToken) | C_CstNode_CstBranch of (t_CstKind) * (int) * (Base_dSource.t_Span) * (t_CstSurface) * (t_CstSem B_dData_dMaybe.t_Maybe) * (t_CstNode B_dData_dList.t_List)
and t_CstSem = C_CstSem_SemModHead of (Frontend_dAst.t_ModDecl) | C_CstSem_SemImport of (Frontend_dAst.t_Import) | C_CstSem_SemReexportImport of (Frontend_dAst.t_Import) * (Frontend_dAst.t_ExportItem B_dData_dList.t_List) | C_CstSem_SemExportNamespace of (Frontend_dAst.t_ExportItem) | C_CstSem_SemExportItem of (Frontend_dAst.t_ExportItem) | C_CstSem_SemFixity of (Frontend_dAst.t_FixityDecl) | C_CstSem_SemDecl of (Frontend_dAst.t_Decl) * (Frontend_dAst.t_ExportSpec B_dData_dMaybe.t_Maybe) * (Frontend_dAst.t_OpacitySpec B_dData_dMaybe.t_Maybe) | C_CstSem_SemCtor of (Frontend_dAst.t_Ctor) | C_CstSem_SemField of (Frontend_dAst.t_Field) | C_CstSem_SemMethod of (Frontend_dAst.t_ClassMethod) | C_CstSem_SemBinding of (Frontend_dAst.t_Binding) | C_CstSem_SemBindingSig of (string) * (Frontend_dAst.t_Expr) * (Frontend_dAst.t_NodeRef) | C_CstSem_SemAlt of (Frontend_dAst.t_Alt) | C_CstSem_SemExpr of (Frontend_dAst.t_Expr) | C_CstSem_SemPat of (Frontend_dAst.t_Pat) | C_CstSem_SemDoStmt of (Frontend_dAst.t_DoStmt) | C_CstSem_SemMacro of (string) * (int)
and t_CstProjection = C_CstProjection_ProjBytes | C_CstProjection_ProjNodes
and t_NodeEvent = C_NodeEvent_EvOpen of (t_CstKind) * (int) * (int) | C_NodeEvent_EvSem of (int) * (t_CstSem) | C_NodeEvent_EvClose of (int)
and t_NestFrame = { f_NestFrame_nfKind : t_CstKind; f_NestFrame_nfId : int; f_NestFrame_nfStart : Base_dSource.t_Span; f_NestFrame_nfKids : t_CstNode B_dData_dList.t_List; f_NestFrame_nfSem : t_CstSem B_dData_dMaybe.t_Maybe }
and t_FixityFacts = { f_FixityFacts_ffParens : (int, int) B_dContainer_dHashMap.t_HashMap; f_FixityFacts_ffBackticks : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_FixityFacts_ffSections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_FactEntries = { f_FactEntries_feParens : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_FactEntries_feBackticks : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_FactEntries_feSections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_CstIndex = { f_CstIndex_ciById : (int, t_CstNode) B_dContainer_dHashMap.t_HashMap; f_CstIndex_ciBySpan : (int, t_CstNode) B_dContainer_dHashMap.t_HashMap }
and t_IndexAcc = { f_IndexAcc_iaById : (int, t_CstNode) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_IndexAcc_iaBySpan : (int, t_CstNode) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_SectionShape = C_SectionShape_SectionOp of (string) | C_SectionShape_SectionLeft of (string) | C_SectionShape_SectionRight of (string)
and t_ParenFrame = { f_ParenFrame_pfKind : t_CstKind; f_ParenFrame_pfId : int; f_ParenFrame_pfOpen : int; f_ParenFrame_pfFirst : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe; f_ParenFrame_pfPrev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe; f_ParenFrame_pfKids : int; f_ParenFrame_pfKidKind : t_CstKind B_dData_dMaybe.t_Maybe; f_ParenFrame_pfKidOpen : int; f_ParenFrame_pfKidEnd : int; f_ParenFrame_pfKidStructDepth : int }

# 91 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lineCurStart = { f_LineCur_lcOff = 0; f_LineCur_lcLine = 1; f_LineCur_lcCol = 1; f_LineCur_lcOffset = 0 }

# 94 "Vuna/Compiler/Frontend/Cst.vuna"
let v_curPos = (fun (c : t_LineCur) -> { Base_dSource.f_Pos_posLine = (c).f_LineCur_lcLine; Base_dSource.f_Pos_posCol = (c).f_LineCur_lcCol; Base_dSource.f_Pos_posOffset = (c).f_LineCur_lcOffset; Base_dSource.f_Pos_posEndOffset = (c).f_LineCur_lcOffset })

# 98 "Vuna/Compiler/Frontend/Cst.vuna"
let v_stepCur = (fun (src : string) (c : t_LineCur) -> (if ((let b = src in let k = (c).f_LineCur_lcOff in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 10) then { f_LineCur_lcOff = ((c).f_LineCur_lcOff + 1); f_LineCur_lcLine = ((c).f_LineCur_lcLine + 1); f_LineCur_lcCol = 1; f_LineCur_lcOffset = ((c).f_LineCur_lcOffset + 1) } else { f_LineCur_lcOff = ((c).f_LineCur_lcOff + 1); f_LineCur_lcLine = (c).f_LineCur_lcLine; f_LineCur_lcCol = ((c).f_LineCur_lcCol + 1); f_LineCur_lcOffset = ((c).f_LineCur_lcOffset + 1) }))

# 107 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_advanceTo = (fun (fuel : int) (src : string) (c : t_LineCur) (target : Base_dSource.t_Pos) -> (if (fuel <= 0) then c else (if (if ((c).f_LineCur_lcLine > (Base_dSource.v_posLine target)) then true else (if ((c).f_LineCur_lcLine = (Base_dSource.v_posLine target)) then ((c).f_LineCur_lcCol >= (Base_dSource.v_posCol target)) else false)) then c else (if ((c).f_LineCur_lcOff >= (String.length src)) then c else ((((v_advanceTo (fuel - 1)) src) ((v_stepCur src) c)) target)))))

# 116 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_advanceBy = (fun (fuel : int) (src : string) (c : t_LineCur) (n : int) -> (if (fuel <= 0) then c else (if (n <= 0) then c else (if ((c).f_LineCur_lcOff >= (String.length src)) then c else ((((v_advanceBy (fuel - 1)) src) ((v_stepCur src) c)) (n - 1))))))

# 125 "Vuna/Compiler/Frontend/Cst.vuna"
let v_sliceText = (fun (src : string) (from : int) (to_ : int) -> (if (to_ <= from) then "" else (((dtp_substring from) (to_ - from)) src)))

# 132 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_scanDigitsEnd = (fun (fuel : int) (src : string) (i : int) -> (if (fuel <= 0) then i else (if (Frontend_dLexer.v_isDigit (let b = src in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_scanDigitsEnd (fuel - 1)) src) (i + 1)) else i)))

# 138 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_scanStringEnd = (fun (fuel : int) (src : string) (i : int) -> (if (fuel <= 0) then i else (if ((let b = src in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 92) then (((v_scanStringEnd (fuel - 2)) src) (i + 2)) else (if ((let b = src in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 34) then (i + 1) else (((v_scanStringEnd (fuel - 1)) src) (i + 1))))))

# 147 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tokTag = (fun (mc0 : Frontend_dLexer.t_Tok) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TEof -> "eof"
  | Frontend_dLexer.C_Tok_TSym (dtb__0) -> "sym"
  | Frontend_dLexer.C_Tok_TTmpl (dtb__1, dtb__2, dtb__3) -> "tmpl"
  | Frontend_dLexer.C_Tok_TStr (dtb__4) -> "str"
  | Frontend_dLexer.C_Tok_TFloat (dtb__5) -> "float"
  | Frontend_dLexer.C_Tok_TInt (dtb__6) -> "int"
  | Frontend_dLexer.C_Tok_TKw (dtb__7) -> "kw"
  | Frontend_dLexer.C_Tok_TIdent (dtb__8) -> "ident"
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tokText = (fun (mc0 : string) (mc1 : t_LineCur) (mc2 : Frontend_dLexer.t_Tok) -> (match mc2 with
  | Frontend_dLexer.C_Tok_TEof -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = (mc1).f_LineCur_lcOff }
  | Frontend_dLexer.C_Tok_TTmpl (dtb__9, dtb__10, dtb__11) -> (let endCur = ((((v_advanceTo (String.length mc0)) mc0) mc1) dtb__11) in (let end_ = ((endCur).f_LineCur_lcOff + 1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sliceText mc0) (mc1).f_LineCur_lcOff) end_); B_dData_dTuple.f_Tuple2_t2_u1 = end_ }))
  | Frontend_dLexer.C_Tok_TStr (dtb__12) -> (let end_ = (((v_scanStringEnd (String.length mc0)) mc0) ((mc1).f_LineCur_lcOff + 1)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sliceText mc0) (mc1).f_LineCur_lcOff) end_); B_dData_dTuple.f_Tuple2_t2_u1 = end_ })
  | Frontend_dLexer.C_Tok_TInt (dtb__13) -> (let end_ = (((v_scanDigitsEnd (String.length mc0)) mc0) (mc1).f_LineCur_lcOff) in { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sliceText mc0) (mc1).f_LineCur_lcOff) end_); B_dData_dTuple.f_Tuple2_t2_u1 = end_ })
  | Frontend_dLexer.C_Tok_TFloat (dtb__14) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__14; B_dData_dTuple.f_Tuple2_t2_u1 = ((mc1).f_LineCur_lcOff + (String.length dtb__14)) }
  | Frontend_dLexer.C_Tok_TSym (dtb__15) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__15; B_dData_dTuple.f_Tuple2_t2_u1 = ((mc1).f_LineCur_lcOff + (String.length dtb__15)) }
  | Frontend_dLexer.C_Tok_TKw (dtb__16) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = ((mc1).f_LineCur_lcOff + (String.length dtb__16)) }
  | Frontend_dLexer.C_Tok_TIdent (dtb__17) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = ((mc1).f_LineCur_lcOff + (String.length dtb__17)) }
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Frontend/Cst.vuna"
let v_spanStartOf = (fun (sp : Base_dSource.t_Span) -> { Base_dSource.f_Pos_posLine = (Base_dSource.v_spanStartLine sp); Base_dSource.f_Pos_posCol = (Base_dSource.v_spanStartCol sp); Base_dSource.f_Pos_posOffset = (Base_dSource.v_spanStartOffset sp); Base_dSource.f_Pos_posEndOffset = (Base_dSource.v_spanStartOffset sp) })

# 204 "Vuna/Compiler/Frontend/Cst.vuna"
let v_spanEndOf = (fun (sp : Base_dSource.t_Span) -> { Base_dSource.f_Pos_posLine = (Base_dSource.v_spanEndLine sp); Base_dSource.f_Pos_posCol = (Base_dSource.v_spanEndCol sp); Base_dSource.f_Pos_posOffset = (Base_dSource.v_spanEndOffset sp); Base_dSource.f_Pos_posEndOffset = (Base_dSource.v_spanEndOffset sp) })

# 190 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_toTrivComments = (fun (mc0 : int) (mc1 : string) (mc2 : t_LineCur) (mc3 : Frontend_dLexer.t_Comment B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { Frontend_dLexer.f_Comment_commentKind = dtb__20; Frontend_dLexer.f_Comment_commentText = dtb__21; Frontend_dLexer.f_Comment_commentSpan = dtb__22 } -> (let c1 = ((((v_advanceTo mc0) mc1) mc2) (v_spanStartOf dtb__22)) in (let c2 = ((((v_advanceTo mc0) mc1) c1) (v_spanEndOf dtb__22)) in (let c3 = ((((v_advanceBy mc0) mc1) c2) 1) in (let tailRes = ((((v_toTrivComments mc0) mc1) c3) dtb__19) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_TrivComment_tcommKind = dtb__20; f_TrivComment_tcommSpan = dtb__22; f_TrivComment_tcommStart = (c1).f_LineCur_lcOff; f_TrivComment_tcommEnd = (c3).f_LineCur_lcOff }, (B_dData_dTuple_dOps.v_firstOf tailRes))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tailRes) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Frontend/Cst.vuna"
let v_spaceTrivia = (fun (src : string) (from : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) (to_ : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) -> (let fo = (B_dData_dTuple_dOps.v_firstOf from) in (let to2 = (B_dData_dTuple_dOps.v_firstOf to_) in (if (to2 <= fo) then B_dData_dList.C_List_Nil else (let fp = (B_dData_dTuple_dOps.v_secondOf from) in (let tp = (B_dData_dTuple_dOps.v_secondOf to_) in (B_dData_dList.C_List__x58__x58_ ({ f_Trivia_triviaKind = C_TriviaKind_TrivSpace; f_Trivia_triviaText = (((v_sliceText src) fo) to2); f_Trivia_triviaSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine fp); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol fp); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine tp); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol tp); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset fp); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset tp) } }, B_dData_dList.C_List_Nil))))))))

# 222 "Vuna/Compiler/Frontend/Cst.vuna"
let v_commentTriviaKind = (fun (mc0 : Frontend_dLexer.t_CKind) -> (match mc0 with
  | Frontend_dLexer.C_CKind_CBlock -> C_TriviaKind_TrivBlockComment
  | Frontend_dLexer.C_CKind_CLine -> C_TriviaKind_TrivLineComment
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Frontend/Cst.vuna"
let v_commentTrivia = (fun (src : string) (tc : t_TrivComment) -> (let start = (tc).f_TrivComment_tcommStart in { f_Trivia_triviaKind = (v_commentTriviaKind (tc).f_TrivComment_tcommKind); f_Trivia_triviaText = (((v_sliceText src) start) (tc).f_TrivComment_tcommEnd); f_Trivia_triviaSpan = (tc).f_TrivComment_tcommSpan }))

# 235 "Vuna/Compiler/Frontend/Cst.vuna"
let v_commentEndPos = (fun (tc : t_TrivComment) -> (let endSp = (tc).f_TrivComment_tcommSpan in { B_dData_dTuple.f_Tuple2_t2_u0 = (tc).f_TrivComment_tcommEnd; B_dData_dTuple.f_Tuple2_t2_u1 = ((Frontend_dLexer.v_advanceChar 0) (v_spanEndOf endSp)) }))

# 242 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_gapTrivia = (fun (mc0 : string) (mc1 : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) (mc2 : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) (mc3 : t_TrivComment B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (let cStart = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__23).f_TrivComment_tcommStart; B_dData_dTuple.f_Tuple2_t2_u1 = (v_spanStartOf (dtb__23).f_TrivComment_tcommSpan) } in ((B_dData_dList.v_append (((v_spaceTrivia mc0) mc1) cStart)) ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (((v_commentTrivia mc0) dtb__23), B_dData_dList.C_List_Nil))) ((((v_gapTrivia mc0) (v_commentEndPos dtb__23)) mc2) dtb__24))))
  | B_dData_dList.C_List_Nil -> (((v_spaceTrivia mc0) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_takeCommentsBefore = (fun (mc0 : int) (mc1 : t_TrivComment B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (if ((dtb__25).f_TrivComment_tcommStart < mc0) then (let taken = ((v_takeCommentsBefore mc0) dtb__26) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__25, (B_dData_dTuple_dOps.v_firstOf taken))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf taken) }) else { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26)) })
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Frontend/Cst.vuna"
let v_commentStartsAtOrAfter = (fun (bound : int) (c : t_TrivComment) -> ((c).f_TrivComment_tcommStart >= bound))

# 271 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tokenNode = (fun (src : string) (curStart : t_LineCur) (prevEnd : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) (comments : t_TrivComment B_dData_dList.t_List) (tok : Frontend_dLexer.t_Tok) -> (let textEnd = (((v_tokText src) curStart) tok) in (let text = (B_dData_dTuple_dOps.v_firstOf textEnd) in (let end_ = (B_dData_dTuple_dOps.v_secondOf textEnd) in (let curEnd = ((((v_advanceBy (String.length src)) src) curStart) (end_ - (curStart).f_LineCur_lcOff)) in (let startPos = (v_curPos curStart) in (let sp = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine startPos); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol startPos); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine (v_curPos curEnd)); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol (v_curPos curEnd)); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset startPos); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset (v_curPos curEnd)) } in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_CstToken_cstTag = (v_tokTag tok); f_CstToken_cstText = text; f_CstToken_cstSpan = sp; f_CstToken_cstLeading = ((((v_gapTrivia src) prevEnd) { B_dData_dTuple.f_Tuple2_t2_u0 = (curStart).f_LineCur_lcOff; B_dData_dTuple.f_Tuple2_t2_u1 = startPos }) comments) }; B_dData_dTuple.f_Tuple2_t2_u1 = curEnd })))))))

# 292 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_buildTokens = (fun (mc0 : string) (mc1 : t_TrivComment B_dData_dList.t_List) (mc2 : t_LineCur) (mc3 : (int, Base_dSource.t_Pos) B_dData_dTuple.t_Tuple2) (mc4 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (let curStart = ((((v_advanceTo (String.length mc0)) mc0) mc2) (dtb__27).Frontend_dLexer.f_PTok_ptokPos) in (let start = (curStart).f_LineCur_lcOff in (let before = ((v_takeCommentsBefore start) mc1) in (let live = ((B_dData_dList.v_filter (v_commentStartsAtOrAfter (B_dData_dTuple_dOps.v_firstOf mc3))) (B_dData_dTuple_dOps.v_firstOf before)) in (let node = (((((v_tokenNode mc0) curStart) mc3) live) (dtb__27).Frontend_dLexer.f_PTok_ptokTok) in (let curEnd = (B_dData_dTuple_dOps.v_secondOf node) in (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf node), (((((v_buildTokens mc0) (B_dData_dTuple_dOps.v_secondOf before)) curEnd) { B_dData_dTuple.f_Tuple2_t2_u0 = (curEnd).f_LineCur_lcOff; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curPos curEnd) }) dtb__28)))))))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lexTokensOf = (fun (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (comments : Frontend_dLexer.t_Comment B_dData_dList.t_List) -> (let fuel = ((String.length source) + 1) in (let tcs = ((((v_toTrivComments fuel) source) v_lineCurStart) comments) in (((((v_buildTokens source) (B_dData_dTuple_dOps.v_firstOf tcs)) v_lineCurStart) { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dSource.f_Pos_posLine = 1; Base_dSource.f_Pos_posCol = 1; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 } }) toks))))

# 322 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lineCurAt = (fun (p : Base_dSource.t_Pos) -> { f_LineCur_lcOff = (Base_dSource.v_posOffset p); f_LineCur_lcLine = (Base_dSource.v_posLine p); f_LineCur_lcCol = (Base_dSource.v_posCol p); f_LineCur_lcOffset = (Base_dSource.v_posOffset p) })

# 317 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lexTokensOfFrom = (fun (source : string) (start : Base_dSource.t_Pos) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (((((v_buildTokens source) B_dData_dList.C_List_Nil) (v_lineCurAt start)) { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_posOffset start); B_dData_dTuple.f_Tuple2_t2_u1 = start }) toks))

# 327 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lexCst = (fun (source : string) -> (let nd_uscrut1 = (Frontend_dLexer.v_lexSourceWithComments source) in (match nd_uscrut1 with
  | Base_dDiag.C_Check_OkC (dtb__29) -> (match dtb__29 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> (B_dData_dMaybe.C_Maybe_Just (((Base_dObs.v_obsPure "vuna.parse.cst") (fun (_u : int) -> (((v_lexTokensOf source) dtb__30) dtb__31)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__32) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 334 "Vuna/Compiler/Frontend/Cst.vuna"
let v_triviaTextOf = (fun (tr : t_Trivia) -> (tr).f_Trivia_triviaText)

# 338 "Vuna/Compiler/Frontend/Cst.vuna"
let v_renderParts = (fun (t : t_CstToken) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_triviaTextOf) (t).f_CstToken_cstLeading)) (B_dData_dList.C_List__x58__x58_ ((t).f_CstToken_cstText, B_dData_dList.C_List_Nil))))

# 342 "Vuna/Compiler/Frontend/Cst.vuna"
let v_renderCst = (fun (toks : t_CstToken B_dData_dList.t_List) -> (B_dData_dList.dtp_concatMany ((B_dData_dList.v_concatMap v_renderParts) toks)))

# 346 "Vuna/Compiler/Frontend/Cst.vuna"
let v_roundtripOk = (fun (s : string) -> (match (v_lexCst s) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> ((v_renderCst dtb__33) = s)
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyCstSurface = { f_CstSurface_cstParenDepth = 0; f_CstSurface_cstBacktick = false; f_CstSurface_cstSection = B_dData_dMaybe.C_Maybe_Nothing; f_CstSurface_cstInterpMulti = B_dData_dMaybe.C_Maybe_Nothing; f_CstSurface_cstHoleTrees = B_dData_dList.C_List_Nil }

# 463 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeSem = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> dtb__38
  | C_CstNode_CstLeaf (dtb__40) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeSpan = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46) -> dtb__43
  | C_CstNode_CstLeaf (dtb__47) -> (dtb__47).f_CstToken_cstSpan
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeSurface = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53) -> dtb__51
  | C_CstNode_CstLeaf (dtb__54) -> v_emptyCstSurface
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeId = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59, dtb__60) -> (B_dData_dMaybe.C_Maybe_Just (dtb__56))
  | C_CstNode_CstLeaf (dtb__61) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeKind = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__62, dtb__63, dtb__64, dtb__65, dtb__66, dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__62))
  | C_CstNode_CstLeaf (dtb__68) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstChildren = (fun (mc0 : t_CstProjection) (mc1 : t_CstNode) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74) -> (match mc0 with
  | C_CstProjection_ProjBytes -> dtb__74
  | C_CstProjection_ProjNodes -> ((B_dData_dList.v_append dtb__74) (dtb__72).f_CstSurface_cstHoleTrees)
  | _ -> failwith "DT: impossible branch"
)
  | C_CstNode_CstLeaf (dtb__75) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstWalkFuel = 1000000

# 514 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeChildren = (fun (node : t_CstNode) -> ((v_cstChildren C_CstProjection_ProjBytes) node))

# 518 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeChildrenAll = (fun (node : t_CstNode) -> ((v_cstChildren C_CstProjection_ProjNodes) node))

# 522 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeToken = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_CstNode_CstLeaf (dtb__82) -> (B_dData_dMaybe.C_Maybe_Just (dtb__82))
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstKindTag = (fun (mc0 : t_CstKind) -> (match mc0 with
  | C_CstKind_CstMacroKind -> "macro"
  | C_CstKind_CstDoStmtKind -> "doStmt"
  | C_CstKind_CstPatKind -> "pat"
  | C_CstKind_CstExprKind -> "expr"
  | C_CstKind_CstAltKind -> "alt"
  | C_CstKind_CstBindingKind -> "binding"
  | C_CstKind_CstMethodKind -> "method"
  | C_CstKind_CstFieldKind -> "field"
  | C_CstKind_CstCtorKind -> "ctor"
  | C_CstKind_CstDeclKind -> "decl"
  | C_CstKind_CstExportItemKind -> "exportItem"
  | C_CstKind_CstFixityKind -> "fixity"
  | C_CstKind_CstImportKind -> "import"
  | C_CstKind_CstModHeadKind -> "modhead"
  | C_CstKind_CstFileKind -> "file"
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeKindTag = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> (v_cstKindTag dtb__83)
  | C_CstNode_CstLeaf (dtb__89) -> "leaf"
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Frontend/Cst.vuna"
let v_spanFrom = (fun (a : Base_dSource.t_Span) (b : Base_dSource.t_Span) -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_spanStartLine a); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_spanStartCol a); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_spanEndLine b); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_spanEndCol b); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_spanStartOffset a); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_spanEndOffset b) })

# 588 "Vuna/Compiler/Frontend/Cst.vuna"
let v_degenerateSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 592 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_lastSpanOfList = (fun (mc0 : Base_dSource.t_Span) (mc1 : Base_dSource.t_Span B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> ((v_lastSpanOfList dtb__90) dtb__91)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lastSpanOf = (fun (d : Base_dSource.t_Span) (kids : t_CstNode B_dData_dList.t_List) -> ((v_lastSpanOfList d) ((B_dData_dList.v_map v_nodeSpan) kids)))

# 601 "Vuna/Compiler/Frontend/Cst.vuna"
let v_headSpan = (fun (mc0 : Base_dSource.t_Span) (mc1 : t_CstToken B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (dtb__92).f_CstToken_cstSpan
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Frontend/Cst.vuna"
let v_finishFrame = (fun (f : t_NestFrame) -> (let kids = (B_dData_dList.v_reverse (f).f_NestFrame_nfKids) in (let endSp = ((v_lastSpanOf (f).f_NestFrame_nfStart) kids) in (C_CstNode_CstBranch ((f).f_NestFrame_nfKind, (f).f_NestFrame_nfId, ((v_spanFrom (f).f_NestFrame_nfStart) endSp), v_emptyCstSurface, (f).f_NestFrame_nfSem, kids)))))

# 614 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pushLeaves = (fun (mc0 : t_CstNode B_dData_dList.t_List) (mc1 : t_NestFrame B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (B_dData_dList.C_List__x58__x58_ ({ f_NestFrame_nfKind = (dtb__94).f_NestFrame_nfKind; f_NestFrame_nfId = (dtb__94).f_NestFrame_nfId; f_NestFrame_nfStart = (dtb__94).f_NestFrame_nfStart; f_NestFrame_nfKids = ((B_dData_dList.v_append (B_dData_dList.v_reverse mc0)) (dtb__94).f_NestFrame_nfKids); f_NestFrame_nfSem = (dtb__94).f_NestFrame_nfSem }, dtb__95))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pushInto = (fun (node : t_CstNode) (f : t_NestFrame) -> { f_NestFrame_nfKind = (f).f_NestFrame_nfKind; f_NestFrame_nfId = (f).f_NestFrame_nfId; f_NestFrame_nfStart = (f).f_NestFrame_nfStart; f_NestFrame_nfKids = (B_dData_dList.C_List__x58__x58_ (node, (f).f_NestFrame_nfKids)); f_NestFrame_nfSem = (f).f_NestFrame_nfSem })

# 624 "Vuna/Compiler/Frontend/Cst.vuna"
let v_attachSem = (fun (mc0 : t_CstSem) (mc1 : t_NestFrame B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__96, dtb__97) -> (B_dData_dList.C_List__x58__x58_ ({ f_NestFrame_nfKind = (dtb__96).f_NestFrame_nfKind; f_NestFrame_nfId = (dtb__96).f_NestFrame_nfId; f_NestFrame_nfStart = (dtb__96).f_NestFrame_nfStart; f_NestFrame_nfKids = (dtb__96).f_NestFrame_nfKids; f_NestFrame_nfSem = (B_dData_dMaybe.C_Maybe_Just (mc0)) }, dtb__97))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Frontend/Cst.vuna"
let v_closeTopFrame = (fun (mc0 : t_NestFrame B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__99 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (B_dData_dList.C_List__x58__x58_ (((v_pushInto (v_finishFrame dtb__98)) dtb__100), dtb__101))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__98, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_nestFrameCount = (fun (mc0 : t_NestFrame B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (1 + (v_nestFrameCount dtb__103))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_closeAllFrames = (fun (fuel : int) (frames : t_NestFrame B_dData_dList.t_List) -> (if (fuel <= 0) then frames else (let nd_uscrut2 = frames in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__105 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> ((v_closeAllFrames (fuel - 1)) (v_closeTopFrame frames))
  | _ -> frames
)
  | _ -> frames
))))

# 650 "Vuna/Compiler/Frontend/Cst.vuna"
let v_eventIndex = (fun (mc0 : t_NodeEvent) -> (match mc0 with
  | C_NodeEvent_EvClose (dtb__108) -> dtb__108
  | C_NodeEvent_EvSem (dtb__109, dtb__110) -> 0
  | C_NodeEvent_EvOpen (dtb__111, dtb__112, dtb__113) -> dtb__112
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_nestEvents = (fun (mc0 : t_CstToken B_dData_dList.t_List) (mc1 : int) (mc2 : t_NestFrame B_dData_dList.t_List) (mc3 : t_NodeEvent B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (match dtb__114 with
  | C_NodeEvent_EvSem (dtb__116, dtb__117) -> ((((v_nestEvents mc0) mc1) ((v_attachSem dtb__117) mc2)) dtb__115)
  | _ -> (let at = (v_eventIndex dtb__114) in (let n = (at - mc1) in (let live2 = ((B_dData_dList.v_drop n) mc0) in (let frames1 = ((v_pushLeaves ((B_dData_dList.v_map (fun (t : t_CstToken) -> (C_CstNode_CstLeaf (t)))) ((B_dData_dList.v_take n) mc0))) mc2) in (match dtb__114 with
  | C_NodeEvent_EvSem (dtb__118, dtb__119) -> ((((v_nestEvents live2) at) ((v_attachSem dtb__119) frames1)) dtb__115)
  | C_NodeEvent_EvOpen (dtb__120, dtb__121, dtb__122) -> ((((v_nestEvents live2) at) (B_dData_dList.C_List__x58__x58_ ({ f_NestFrame_nfKind = dtb__120; f_NestFrame_nfId = dtb__122; f_NestFrame_nfStart = ((v_headSpan v_degenerateSpan) live2); f_NestFrame_nfKids = B_dData_dList.C_List_Nil; f_NestFrame_nfSem = B_dData_dMaybe.C_Maybe_Nothing }, frames1))) dtb__115)
  | C_NodeEvent_EvClose (dtb__123) -> ((((v_nestEvents live2) at) (v_closeTopFrame frames1)) dtb__115)
  | _ -> failwith "DT: impossible branch"
)))))
)
  | B_dData_dList.C_List_Nil -> ((v_closeAllFrames ((v_nestFrameCount mc2) + 1)) ((v_pushLeaves ((B_dData_dList.v_map (fun (t : t_CstToken) -> (C_CstNode_CstLeaf (t)))) mc0)) mc2))
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Frontend/Cst.vuna"
let v_finishRoot = (fun (mc0 : Base_dSource.t_Span) (mc1 : t_NestFrame B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (C_CstNode_CstBranch (C_CstKind_CstFileKind, 0, mc0, v_emptyCstSurface, B_dData_dMaybe.C_Maybe_Nothing, B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> (C_CstNode_CstBranch (C_CstKind_CstFileKind, (dtb__124).f_NestFrame_nfId, mc0, v_emptyCstSurface, (dtb__124).f_NestFrame_nfSem, (B_dData_dList.v_reverse (dtb__124).f_NestFrame_nfKids)))
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tokenSpanOf = (fun (t : t_CstToken) -> (t).f_CstToken_cstSpan)

# 691 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tokensSpan = (fun (mc0 : t_CstToken B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> ((v_spanFrom (dtb__126).f_CstToken_cstSpan) ((v_lastSpanOfList (dtb__126).f_CstToken_cstSpan) ((B_dData_dList.v_map v_tokenSpanOf) dtb__127)))
  | B_dData_dList.C_List_Nil -> v_degenerateSpan
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nestToTree = (fun (toks : t_CstToken B_dData_dList.t_List) (events : t_NodeEvent B_dData_dList.t_List) -> (let root = { f_NestFrame_nfKind = C_CstKind_CstFileKind; f_NestFrame_nfId = 0; f_NestFrame_nfStart = ((v_headSpan v_degenerateSpan) toks); f_NestFrame_nfKids = B_dData_dList.C_List_Nil; f_NestFrame_nfSem = B_dData_dMaybe.C_Maybe_Nothing } in (let frames = ((((v_nestEvents toks) 0) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) events) in (let sp = (v_tokensSpan toks) in ((v_finishRoot sp) frames)))))

# 709 "Vuna/Compiler/Frontend/Cst.vuna"
let v_holeRootOf = (fun (node : t_CstNode) -> (let nd_uscrut1 = (v_nodeChildren node) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__129 with
  | B_dData_dList.C_List_Nil -> dtb__128
  | _ -> node
)
  | _ -> node
)))

# 751 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_lookupHoleTrees = (fun (mc0 : int) (mc1 : (int, t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> (if (dtb__132 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__133)) else ((v_lookupHoleTrees mc0) dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyKey = (0 - 1)

# 768 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyParenTable = ((((B_dContainer_dHashMap.v_remove B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) v_emptyKey) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_emptyKey; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }, B_dData_dList.C_List_Nil))))

# 774 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyFixityFacts = { f_FixityFacts_ffParens = v_emptyParenTable; f_FixityFacts_ffBackticks = B_dData_dList.C_List_Nil; f_FixityFacts_ffSections = B_dData_dList.C_List_Nil }

# 785 "Vuna/Compiler/Frontend/Cst.vuna"
let v_parenDepthOfFacts = (fun (f : t_FixityFacts) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) nid) (f).f_FixityFacts_ffParens) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> dtb__134
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_lookupBacktick = (fun (mc0 : int) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__135) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__135) else ((v_lookupBacktick mc0) dtb__136))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 792 "Vuna/Compiler/Frontend/Cst.vuna"
let v_backtickOfFacts = (fun (f : t_FixityFacts) (nid : int) -> ((v_lookupBacktick nid) (f).f_FixityFacts_ffBackticks))

# 803 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_lookupSection = (fun (mc0 : int) (mc1 : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__137) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__137))) else ((v_lookupSection mc0) dtb__138))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 800 "Vuna/Compiler/Frontend/Cst.vuna"
let v_sectionOfFacts = (fun (f : t_FixityFacts) (sp : Base_dSource.t_Span) -> ((v_lookupSection (Base_dSource.v_spanStartOffset sp)) (f).f_FixityFacts_ffSections))

# 809 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_lookupInterp = (fun (mc0 : int) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__139) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__139) else ((v_lookupInterp mc0) dtb__140))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_applySurfaceTree = (fun (mc0 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (int, t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : t_CstNode) -> (match mc5 with
  | C_CstNode_CstBranch (dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> (let parenDepth = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) dtb__142) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> dtb__148
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in (let surface = { f_CstSurface_cstParenDepth = parenDepth; f_CstSurface_cstBacktick = ((v_lookupBacktick dtb__142) mc1); f_CstSurface_cstSection = ((v_lookupSection (Base_dSource.v_spanStartOffset dtb__143)) mc2); f_CstSurface_cstInterpMulti = (if ((v_lookupInterp (Base_dSource.v_spanStartOffset dtb__143)) mc3) then (B_dData_dMaybe.C_Maybe_Just (true)) else B_dData_dMaybe.C_Maybe_Nothing); f_CstSurface_cstHoleTrees = (match ((v_lookupHoleTrees dtb__142) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> dtb__147
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) } in (C_CstNode_CstBranch (dtb__141, dtb__142, dtb__143, surface, dtb__145, ((B_dData_dList.v_map (((((v_applySurfaceTree mc0) mc1) mc2) mc3) mc4)) dtb__146)))))
  | C_CstNode_CstLeaf (dtb__149) -> (C_CstNode_CstLeaf (dtb__149))
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nestToTreeWithSurface = (fun (toks : t_CstToken B_dData_dList.t_List) (events : t_NodeEvent B_dData_dList.t_List) (parenEntries : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (backticks : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (interps : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (holeTrees : (int, t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let parens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) parenEntries) in ((((((v_applySurfaceTree parens) backticks) sections) interps) holeTrees) ((v_nestToTree toks) events))))

# 818 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyFactEntries = { f_FactEntries_feParens = B_dData_dList.C_List_Nil; f_FactEntries_feBackticks = B_dData_dList.C_List_Nil; f_FactEntries_feSections = B_dData_dList.C_List_Nil }

# 821 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_factsGo = (fun (fuel : int) (node : t_CstNode) (acc : t_FactEntries) -> (if (fuel <= 0) then acc else (((v_factsStep fuel) node) acc)))
# 824 "Vuna/Compiler/Frontend/Cst.vuna"
and v_factsStep = (fun (mc0 : int) (mc1 : t_CstNode) (mc2 : t_FactEntries) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (let acc1 = (if ((dtb__153).f_CstSurface_cstParenDepth > 0) then { mc2 with f_FactEntries_feParens = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__153).f_CstSurface_cstParenDepth }, (mc2).f_FactEntries_feParens)) } else mc2) in (let acc2 = (if (dtb__153).f_CstSurface_cstBacktick then { acc1 with f_FactEntries_feBackticks = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = true }, (acc1).f_FactEntries_feBackticks)) } else acc1) in (let acc3 = (match (dtb__153).f_CstSurface_cstSection with
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> { acc2 with f_FactEntries_feSections = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_spanStartOffset dtb__152); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__156 }, (acc2).f_FactEntries_feSections)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> acc2
  | _ -> failwith "DT: impossible branch"
) in (((v_factsGoList mc0) ((v_cstChildren C_CstProjection_ProjNodes) mc1)) acc3))))
  | C_CstNode_CstLeaf (dtb__157) -> mc2
  | _ -> failwith "DT: impossible branch"
))
# 841 "Vuna/Compiler/Frontend/Cst.vuna"
and v_factsGoList = (fun (mc0 : int) (mc1 : t_CstNode B_dData_dList.t_List) (mc2 : t_FactEntries) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (((v_factsGoList mc0) dtb__159) (((v_factsGo (mc0 - 1)) dtb__158) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Frontend/Cst.vuna"
let v_fixityFactsOf = (fun (root : t_CstNode) -> (let entries = (((v_factsGo v_cstWalkFuel) root) v_emptyFactEntries) in { f_FixityFacts_ffParens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (entries).f_FactEntries_feParens); f_FixityFacts_ffBackticks = (entries).f_FactEntries_feBackticks; f_FixityFacts_ffSections = (entries).f_FactEntries_feSections }))

# 850 "Vuna/Compiler/Frontend/Cst.vuna"
let v_fixityFactsOfParts = (fun (parens : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (backticks : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (holeRoots : t_CstNode B_dData_dList.t_List) -> (let holes = (((v_factsGoList v_cstWalkFuel) holeRoots) v_emptyFactEntries) in (let liveParens = ((B_dData_dList.v_filter (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) > 0))) parens) in (let liveBackticks = ((B_dData_dList.v_filter (fun (p : (int, bool) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) backticks) in (let parenEntries = ((B_dData_dList.v_append liveParens) (holes).f_FactEntries_feParens) in (let backtickEntries = ((B_dData_dList.v_append liveBackticks) (holes).f_FactEntries_feBackticks) in (let sectionEntries = ((B_dData_dList.v_append sections) (holes).f_FactEntries_feSections) in { f_FixityFacts_ffParens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) parenEntries); f_FixityFacts_ffBackticks = backtickEntries; f_FixityFacts_ffSections = sectionEntries })))))))

# 865 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_collectLeavesAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__160) -> (B_dData_dList.C_List__x58__x58_ (dtb__160, B_dData_dList.C_List_Nil))
  | _ -> ((B_dData_dList.v_concatMap (v_collectLeavesAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node))
)))

# 862 "Vuna/Compiler/Frontend/Cst.vuna"
let v_collectLeaves = (fun (node : t_CstNode) -> ((v_collectLeavesAt v_cstWalkFuel) node))

# 881 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_nodeTableAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__161) -> B_dData_dList.C_List_Nil
  | C_CstNode_CstBranch (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = node }, ((B_dData_dList.v_concatMap (v_nodeTableAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjNodes) node))))
  | _ -> failwith "DT: impossible branch"
)))

# 876 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeTable = (fun (n : t_CstNode) -> ((v_nodeTableAt 1000000) n))

# 892 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nodeIndex = (fun (tree : t_CstNode) -> (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (v_nodeTable tree)))

# 908 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyIndexAcc = { f_IndexAcc_iaById = B_dData_dList.C_List_Nil; f_IndexAcc_iaBySpan = B_dData_dList.C_List_Nil }

# 917 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_indexGo = (fun (fuel : int) (node : t_CstNode) (acc : t_IndexAcc) -> (if (fuel <= 0) then acc else (((v_indexStep fuel) node) acc)))
# 920 "Vuna/Compiler/Frontend/Cst.vuna"
and v_indexStep = (fun (mc0 : int) (mc1 : t_CstNode) (mc2 : t_IndexAcc) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> (let hasIdFact = (if ((dtb__171).f_CstSurface_cstParenDepth > 0) then true else (dtb__171).f_CstSurface_cstBacktick) in (let hasSpanFact = (match (dtb__171).f_CstSurface_cstSection with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (dtb__171).f_CstSurface_cstInterpMulti with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (let acc1 = (if hasIdFact then { mc2 with f_IndexAcc_iaById = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, (mc2).f_IndexAcc_iaById)) } else mc2) in (let acc2 = (if hasSpanFact then { acc1 with f_IndexAcc_iaBySpan = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_spanStartOffset dtb__170); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, (acc1).f_IndexAcc_iaBySpan)) } else acc1) in (((v_indexGoList mc0) ((v_cstChildren C_CstProjection_ProjNodes) mc1)) acc2)))))
  | C_CstNode_CstLeaf (dtb__176) -> mc2
  | _ -> failwith "DT: impossible branch"
))
# 937 "Vuna/Compiler/Frontend/Cst.vuna"
and v_indexGoList = (fun (mc0 : int) (mc1 : t_CstNode B_dData_dList.t_List) (mc2 : t_IndexAcc) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (((v_indexGoList mc0) dtb__178) (((v_indexGo (mc0 - 1)) dtb__177) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 911 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstIndexOf = (fun (root : t_CstNode) -> (let acc = (((v_indexGo v_cstWalkFuel) root) v_emptyIndexAcc) in { f_CstIndex_ciById = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (acc).f_IndexAcc_iaById); f_CstIndex_ciBySpan = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (acc).f_IndexAcc_iaBySpan) }))

# 947 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyNodeTable = ((((B_dContainer_dHashMap.v_remove B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) v_emptyKey) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_emptyKey; B_dData_dTuple.f_Tuple2_t2_u1 = (C_CstNode_CstBranch (C_CstKind_CstFileKind, v_emptyKey, Base_dSource.v_spanEmpty, v_emptyCstSurface, B_dData_dMaybe.C_Maybe_Nothing, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))))

# 942 "Vuna/Compiler/Frontend/Cst.vuna"
let v_emptyCstIndex = { f_CstIndex_ciById = v_emptyNodeTable; f_CstIndex_ciBySpan = v_emptyNodeTable }

# 954 "Vuna/Compiler/Frontend/Cst.vuna"
let v_parenDepthOfIndex = (fun (ix : t_CstIndex) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) nid) (ix).f_CstIndex_ciById) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (let s = (v_nodeSurface dtb__179) in (s).f_CstSurface_cstParenDepth)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Compiler/Frontend/Cst.vuna"
let v_backtickOfIndex = (fun (ix : t_CstIndex) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) nid) (ix).f_CstIndex_ciById) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (let s = (v_nodeSurface dtb__180) in (s).f_CstSurface_cstBacktick)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 974 "Vuna/Compiler/Frontend/Cst.vuna"
let v_sectionOfIndex = (fun (ix : t_CstIndex) (sp : Base_dSource.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (Base_dSource.v_spanStartOffset sp)) (ix).f_CstIndex_ciBySpan) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (let s = (v_nodeSurface dtb__181) in (s).f_CstSurface_cstSection)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Frontend/Cst.vuna"
let v_interpMultiOfIndex = (fun (ix : t_CstIndex) (sp : Base_dSource.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (Base_dSource.v_spanStartOffset sp)) (ix).f_CstIndex_ciBySpan) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (let s = (v_nodeSurface dtb__182) in (let nd_uscrut5 = (s).f_CstSurface_cstInterpMulti in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (if dtb__183 then true else false)
  | _ -> false
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 999 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_renderCstTreeAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then "" else (match node with
  | C_CstNode_CstLeaf (dtb__184) -> (B_dData_dList.dtp_concatMany (v_renderParts dtb__184))
  | _ -> (B_dData_dList.dtp_concatMany ((B_dData_dList.v_map (v_renderCstTreeAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node)))
)))

# 996 "Vuna/Compiler/Frontend/Cst.vuna"
let v_renderCstTree = (fun (node : t_CstNode) -> ((v_renderCstTreeAt v_cstWalkFuel) node))

# 1019 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_anchorRefsAt = (fun (keep : (t_CstKind) -> bool) (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__185) -> B_dData_dList.C_List_Nil
  | C_CstNode_CstBranch (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> ((B_dData_dList.v_append (if (keep dtb__186) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__187; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__188 }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) ((B_dData_dList.v_concatMap ((v_anchorRefsAt keep) (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node)))
  | _ -> failwith "DT: impossible branch"
)))

# 1016 "Vuna/Compiler/Frontend/Cst.vuna"
let v_anchorRefsOfTree = (fun (keep : (t_CstKind) -> bool) (node : t_CstNode) -> (((v_anchorRefsAt keep) v_cstWalkFuel) node))

# 1039 "Vuna/Compiler/Frontend/Cst.vuna"
let v_sectionOpOf = (fun (mc0 : t_SectionShape) -> (match mc0 with
  | C_SectionShape_SectionRight (dtb__192) -> dtb__192
  | C_SectionShape_SectionLeft (dtb__193) -> dtb__193
  | C_SectionShape_SectionOp (dtb__194) -> dtb__194
  | _ -> failwith "DT: impossible branch"
))

# 1070 "Vuna/Compiler/Frontend/Cst.vuna"
let v_openFrame = (fun (kind : t_CstKind) (nid : int) (at : int) (first : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (prev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> { f_ParenFrame_pfKind = kind; f_ParenFrame_pfId = nid; f_ParenFrame_pfOpen = at; f_ParenFrame_pfFirst = first; f_ParenFrame_pfPrev = prev; f_ParenFrame_pfKids = 0; f_ParenFrame_pfKidKind = B_dData_dMaybe.C_Maybe_Nothing; f_ParenFrame_pfKidOpen = 0; f_ParenFrame_pfKidEnd = 0; f_ParenFrame_pfKidStructDepth = 0 })

# 1074 "Vuna/Compiler/Frontend/Cst.vuna"
let v_addKid = (fun (kind : t_CstKind) (open_ : int) (end_ : int) (structD : int) (f : t_ParenFrame) -> { f_ParenFrame_pfKind = (f).f_ParenFrame_pfKind; f_ParenFrame_pfId = (f).f_ParenFrame_pfId; f_ParenFrame_pfOpen = (f).f_ParenFrame_pfOpen; f_ParenFrame_pfFirst = (f).f_ParenFrame_pfFirst; f_ParenFrame_pfPrev = (f).f_ParenFrame_pfPrev; f_ParenFrame_pfKids = ((f).f_ParenFrame_pfKids + 1); f_ParenFrame_pfKidKind = (B_dData_dMaybe.C_Maybe_Just (kind)); f_ParenFrame_pfKidOpen = open_; f_ParenFrame_pfKidEnd = end_; f_ParenFrame_pfKidStructDepth = structD })

# 1094 "Vuna/Compiler/Frontend/Cst.vuna"
let v_isOpenParen = (fun (mc0 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match dtb__195 with
  | Frontend_dLexer.C_Tok_TSym (dtb__196) -> (if (dtb__196 = "(") then true else false)
  | _ -> false
)
  | _ -> false
))

# 1098 "Vuna/Compiler/Frontend/Cst.vuna"
let v_isCloseParen = (fun (mc0 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> (match dtb__197 with
  | Frontend_dLexer.C_Tok_TSym (dtb__198) -> (if (dtb__198 = ")") then true else false)
  | _ -> false
)
  | _ -> false
))

# 1080 "Vuna/Compiler/Frontend/Cst.vuna"
let v_isParenFrame = (fun (endIdx : int) (lastTok : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (f : t_ParenFrame) -> (match (f).f_ParenFrame_pfKind with
  | C_CstKind_CstExprKind -> (if ((f).f_ParenFrame_pfKids = 1) then (let nd_uscrut3 = (f).f_ParenFrame_pfKidKind in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | C_CstKind_CstExprKind -> (if (if (if (v_isOpenParen (f).f_ParenFrame_pfFirst) then (v_isCloseParen lastTok) else false) then ((f).f_ParenFrame_pfKidOpen = ((f).f_ParenFrame_pfOpen + 1)) else false) then ((f).f_ParenFrame_pfKidEnd = (endIdx - 1)) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
))

# 1102 "Vuna/Compiler/Frontend/Cst.vuna"
let v_isExprFrame = (fun (mc0 : t_CstKind) -> (match mc0 with
  | C_CstKind_CstExprKind -> true
  | _ -> false
))

# 1107 "Vuna/Compiler/Frontend/Cst.vuna"
let v_adjacentParenDepth = (fun (kind : t_CstKind) (prev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (next : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (if (if (if (v_isExprFrame kind) then (v_isOpenParen prev) else false) then (v_isCloseParen next) else false) then 1 else 0))

# 1112 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_consumeParen = (fun (n : int) (last : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = toks; B_dData_dTuple.f_Tuple2_t2_u1 = last } else (match toks with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = last }
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (((v_consumeParen (n - 1)) (B_dData_dMaybe.C_Maybe_Just ((dtb__200).Frontend_dLexer.f_PTok_ptokTok))) dtb__201)
  | _ -> failwith "DT: impossible branch"
)))

# 1121 "Vuna/Compiler/Frontend/Cst.vuna"
let v_headTokOf = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__202).Frontend_dLexer.f_PTok_ptokTok))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1126 "Vuna/Compiler/Frontend/Cst.vuna"
let rec v_parenWalk = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : t_ParenFrame B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc5 : t_NodeEvent B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (match dtb__204 with
  | C_NodeEvent_EvClose (dtb__206) -> (let step = (((v_consumeParen (dtb__206 - mc2)) mc3) mc4) in (let live = (B_dData_dTuple_dOps.v_firstOf step) in (let last2 = (B_dData_dTuple_dOps.v_secondOf step) in (match mc1 with
  | B_dData_dList.C_List_Nil -> ((((((v_parenWalk mc0) B_dData_dList.C_List_Nil) dtb__206) last2) live) dtb__205)
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (let structD = (if (((v_isParenFrame dtb__206) last2) dtb__207) then ((dtb__207).f_ParenFrame_pfKidStructDepth + 1) else 0) in (let total = (structD + (((v_adjacentParenDepth (dtb__207).f_ParenFrame_pfKind) (dtb__207).f_ParenFrame_pfPrev) (v_headTokOf live))) in (let acc2 = (if (total > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__207).f_ParenFrame_pfId; B_dData_dTuple.f_Tuple2_t2_u1 = total }, mc0)) else mc0) in (let outer2 = (match dtb__208 with
  | B_dData_dList.C_List_Nil -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (B_dData_dList.C_List__x58__x58_ ((((((v_addKid (dtb__207).f_ParenFrame_pfKind) (dtb__207).f_ParenFrame_pfOpen) dtb__206) structD) dtb__209), dtb__210))
  | _ -> failwith "DT: impossible branch"
) in ((((((v_parenWalk acc2) outer2) dtb__206) last2) live) dtb__205)))))
  | _ -> failwith "DT: impossible branch"
))))
  | C_NodeEvent_EvOpen (dtb__211, dtb__212, dtb__213) -> (let step = (((v_consumeParen (dtb__212 - mc2)) mc3) mc4) in (let live = (B_dData_dTuple_dOps.v_firstOf step) in (let last2 = (B_dData_dTuple_dOps.v_secondOf step) in ((((((v_parenWalk mc0) (B_dData_dList.C_List__x58__x58_ ((((((v_openFrame dtb__211) dtb__213) dtb__212) (v_headTokOf live)) last2), mc1))) dtb__212) last2) live) dtb__205))))
  | C_NodeEvent_EvSem (dtb__214, dtb__215) -> ((((((v_parenWalk mc0) mc1) mc2) mc3) mc4) dtb__205)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1155 "Vuna/Compiler/Frontend/Cst.vuna"
let v_parenEntriesOf = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (events : t_NodeEvent B_dData_dList.t_List) -> ((((((v_parenWalk B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) 0) B_dData_dMaybe.C_Maybe_Nothing) toks) events))

# 62 "Vuna/Compiler/Frontend/Cst.vuna"
let v_triviaKind = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__216; f_Trivia_triviaText = dtb__217; f_Trivia_triviaSpan = dtb__218 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Frontend/Cst.vuna"
let v_triviaText = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__219; f_Trivia_triviaText = dtb__220; f_Trivia_triviaSpan = dtb__221 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Cst.vuna"
let v_triviaSpan = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__222; f_Trivia_triviaText = dtb__223; f_Trivia_triviaSpan = dtb__224 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstTag = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__225; f_CstToken_cstText = dtb__226; f_CstToken_cstSpan = dtb__227; f_CstToken_cstLeading = dtb__228 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstText = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__229; f_CstToken_cstText = dtb__230; f_CstToken_cstSpan = dtb__231; f_CstToken_cstLeading = dtb__232 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstSpan = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__233; f_CstToken_cstText = dtb__234; f_CstToken_cstSpan = dtb__235; f_CstToken_cstLeading = dtb__236 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstLeading = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__237; f_CstToken_cstText = dtb__238; f_CstToken_cstSpan = dtb__239; f_CstToken_cstLeading = dtb__240 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lcOff = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__241; f_LineCur_lcLine = dtb__242; f_LineCur_lcCol = dtb__243; f_LineCur_lcOffset = dtb__244 } -> dtb__241
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lcLine = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__245; f_LineCur_lcLine = dtb__246; f_LineCur_lcCol = dtb__247; f_LineCur_lcOffset = dtb__248 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lcCol = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__249; f_LineCur_lcLine = dtb__250; f_LineCur_lcCol = dtb__251; f_LineCur_lcOffset = dtb__252 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Cst.vuna"
let v_lcOffset = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__253; f_LineCur_lcLine = dtb__254; f_LineCur_lcCol = dtb__255; f_LineCur_lcOffset = dtb__256 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tcommKind = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__257; f_TrivComment_tcommSpan = dtb__258; f_TrivComment_tcommStart = dtb__259; f_TrivComment_tcommEnd = dtb__260 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tcommSpan = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__261; f_TrivComment_tcommSpan = dtb__262; f_TrivComment_tcommStart = dtb__263; f_TrivComment_tcommEnd = dtb__264 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tcommStart = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__265; f_TrivComment_tcommSpan = dtb__266; f_TrivComment_tcommStart = dtb__267; f_TrivComment_tcommEnd = dtb__268 } -> dtb__267
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Frontend/Cst.vuna"
let v_tcommEnd = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__269; f_TrivComment_tcommSpan = dtb__270; f_TrivComment_tcommStart = dtb__271; f_TrivComment_tcommEnd = dtb__272 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstParenDepth = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__273; f_CstSurface_cstBacktick = dtb__274; f_CstSurface_cstSection = dtb__275; f_CstSurface_cstInterpMulti = dtb__276; f_CstSurface_cstHoleTrees = dtb__277 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstBacktick = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__278; f_CstSurface_cstBacktick = dtb__279; f_CstSurface_cstSection = dtb__280; f_CstSurface_cstInterpMulti = dtb__281; f_CstSurface_cstHoleTrees = dtb__282 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstSection = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__283; f_CstSurface_cstBacktick = dtb__284; f_CstSurface_cstSection = dtb__285; f_CstSurface_cstInterpMulti = dtb__286; f_CstSurface_cstHoleTrees = dtb__287 } -> dtb__285
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstInterpMulti = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__288; f_CstSurface_cstBacktick = dtb__289; f_CstSurface_cstSection = dtb__290; f_CstSurface_cstInterpMulti = dtb__291; f_CstSurface_cstHoleTrees = dtb__292 } -> dtb__291
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Frontend/Cst.vuna"
let v_cstHoleTrees = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__293; f_CstSurface_cstBacktick = dtb__294; f_CstSurface_cstSection = dtb__295; f_CstSurface_cstInterpMulti = dtb__296; f_CstSurface_cstHoleTrees = dtb__297 } -> dtb__297
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nfKind = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__298; f_NestFrame_nfId = dtb__299; f_NestFrame_nfStart = dtb__300; f_NestFrame_nfKids = dtb__301; f_NestFrame_nfSem = dtb__302 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nfId = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__303; f_NestFrame_nfId = dtb__304; f_NestFrame_nfStart = dtb__305; f_NestFrame_nfKids = dtb__306; f_NestFrame_nfSem = dtb__307 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nfStart = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__308; f_NestFrame_nfId = dtb__309; f_NestFrame_nfStart = dtb__310; f_NestFrame_nfKids = dtb__311; f_NestFrame_nfSem = dtb__312 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nfKids = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__313; f_NestFrame_nfId = dtb__314; f_NestFrame_nfStart = dtb__315; f_NestFrame_nfKids = dtb__316; f_NestFrame_nfSem = dtb__317 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Frontend/Cst.vuna"
let v_nfSem = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__318; f_NestFrame_nfId = dtb__319; f_NestFrame_nfStart = dtb__320; f_NestFrame_nfKids = dtb__321; f_NestFrame_nfSem = dtb__322 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Frontend/Cst.vuna"
let v_ffParens = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__323; f_FixityFacts_ffBackticks = dtb__324; f_FixityFacts_ffSections = dtb__325 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Frontend/Cst.vuna"
let v_ffBackticks = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__326; f_FixityFacts_ffBackticks = dtb__327; f_FixityFacts_ffSections = dtb__328 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Frontend/Cst.vuna"
let v_ffSections = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__329; f_FixityFacts_ffBackticks = dtb__330; f_FixityFacts_ffSections = dtb__331 } -> dtb__331
  | _ -> failwith "DT: impossible branch"
))

# 813 "Vuna/Compiler/Frontend/Cst.vuna"
let v_feParens = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__332; f_FactEntries_feBackticks = dtb__333; f_FactEntries_feSections = dtb__334 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 814 "Vuna/Compiler/Frontend/Cst.vuna"
let v_feBackticks = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__335; f_FactEntries_feBackticks = dtb__336; f_FactEntries_feSections = dtb__337 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 815 "Vuna/Compiler/Frontend/Cst.vuna"
let v_feSections = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__338; f_FactEntries_feBackticks = dtb__339; f_FactEntries_feSections = dtb__340 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))

# 900 "Vuna/Compiler/Frontend/Cst.vuna"
let v_ciById = (fun (p : t_CstIndex) -> (match p with
  | { f_CstIndex_ciById = dtb__341; f_CstIndex_ciBySpan = dtb__342 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Frontend/Cst.vuna"
let v_ciBySpan = (fun (p : t_CstIndex) -> (match p with
  | { f_CstIndex_ciById = dtb__343; f_CstIndex_ciBySpan = dtb__344 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 904 "Vuna/Compiler/Frontend/Cst.vuna"
let v_iaById = (fun (p : t_IndexAcc) -> (match p with
  | { f_IndexAcc_iaById = dtb__345; f_IndexAcc_iaBySpan = dtb__346 } -> dtb__345
  | _ -> failwith "DT: impossible branch"
))

# 905 "Vuna/Compiler/Frontend/Cst.vuna"
let v_iaBySpan = (fun (p : t_IndexAcc) -> (match p with
  | { f_IndexAcc_iaById = dtb__347; f_IndexAcc_iaBySpan = dtb__348 } -> dtb__348
  | _ -> failwith "DT: impossible branch"
))

# 1058 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKind = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__349; f_ParenFrame_pfId = dtb__350; f_ParenFrame_pfOpen = dtb__351; f_ParenFrame_pfFirst = dtb__352; f_ParenFrame_pfPrev = dtb__353; f_ParenFrame_pfKids = dtb__354; f_ParenFrame_pfKidKind = dtb__355; f_ParenFrame_pfKidOpen = dtb__356; f_ParenFrame_pfKidEnd = dtb__357; f_ParenFrame_pfKidStructDepth = dtb__358 } -> dtb__349
  | _ -> failwith "DT: impossible branch"
))

# 1059 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfId = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__359; f_ParenFrame_pfId = dtb__360; f_ParenFrame_pfOpen = dtb__361; f_ParenFrame_pfFirst = dtb__362; f_ParenFrame_pfPrev = dtb__363; f_ParenFrame_pfKids = dtb__364; f_ParenFrame_pfKidKind = dtb__365; f_ParenFrame_pfKidOpen = dtb__366; f_ParenFrame_pfKidEnd = dtb__367; f_ParenFrame_pfKidStructDepth = dtb__368 } -> dtb__360
  | _ -> failwith "DT: impossible branch"
))

# 1060 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfOpen = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__369; f_ParenFrame_pfId = dtb__370; f_ParenFrame_pfOpen = dtb__371; f_ParenFrame_pfFirst = dtb__372; f_ParenFrame_pfPrev = dtb__373; f_ParenFrame_pfKids = dtb__374; f_ParenFrame_pfKidKind = dtb__375; f_ParenFrame_pfKidOpen = dtb__376; f_ParenFrame_pfKidEnd = dtb__377; f_ParenFrame_pfKidStructDepth = dtb__378 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 1061 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfFirst = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__379; f_ParenFrame_pfId = dtb__380; f_ParenFrame_pfOpen = dtb__381; f_ParenFrame_pfFirst = dtb__382; f_ParenFrame_pfPrev = dtb__383; f_ParenFrame_pfKids = dtb__384; f_ParenFrame_pfKidKind = dtb__385; f_ParenFrame_pfKidOpen = dtb__386; f_ParenFrame_pfKidEnd = dtb__387; f_ParenFrame_pfKidStructDepth = dtb__388 } -> dtb__382
  | _ -> failwith "DT: impossible branch"
))

# 1062 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfPrev = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__389; f_ParenFrame_pfId = dtb__390; f_ParenFrame_pfOpen = dtb__391; f_ParenFrame_pfFirst = dtb__392; f_ParenFrame_pfPrev = dtb__393; f_ParenFrame_pfKids = dtb__394; f_ParenFrame_pfKidKind = dtb__395; f_ParenFrame_pfKidOpen = dtb__396; f_ParenFrame_pfKidEnd = dtb__397; f_ParenFrame_pfKidStructDepth = dtb__398 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 1063 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKids = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__399; f_ParenFrame_pfId = dtb__400; f_ParenFrame_pfOpen = dtb__401; f_ParenFrame_pfFirst = dtb__402; f_ParenFrame_pfPrev = dtb__403; f_ParenFrame_pfKids = dtb__404; f_ParenFrame_pfKidKind = dtb__405; f_ParenFrame_pfKidOpen = dtb__406; f_ParenFrame_pfKidEnd = dtb__407; f_ParenFrame_pfKidStructDepth = dtb__408 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 1064 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKidKind = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__409; f_ParenFrame_pfId = dtb__410; f_ParenFrame_pfOpen = dtb__411; f_ParenFrame_pfFirst = dtb__412; f_ParenFrame_pfPrev = dtb__413; f_ParenFrame_pfKids = dtb__414; f_ParenFrame_pfKidKind = dtb__415; f_ParenFrame_pfKidOpen = dtb__416; f_ParenFrame_pfKidEnd = dtb__417; f_ParenFrame_pfKidStructDepth = dtb__418 } -> dtb__415
  | _ -> failwith "DT: impossible branch"
))

# 1065 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKidOpen = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__419; f_ParenFrame_pfId = dtb__420; f_ParenFrame_pfOpen = dtb__421; f_ParenFrame_pfFirst = dtb__422; f_ParenFrame_pfPrev = dtb__423; f_ParenFrame_pfKids = dtb__424; f_ParenFrame_pfKidKind = dtb__425; f_ParenFrame_pfKidOpen = dtb__426; f_ParenFrame_pfKidEnd = dtb__427; f_ParenFrame_pfKidStructDepth = dtb__428 } -> dtb__426
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKidEnd = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__429; f_ParenFrame_pfId = dtb__430; f_ParenFrame_pfOpen = dtb__431; f_ParenFrame_pfFirst = dtb__432; f_ParenFrame_pfPrev = dtb__433; f_ParenFrame_pfKids = dtb__434; f_ParenFrame_pfKidKind = dtb__435; f_ParenFrame_pfKidOpen = dtb__436; f_ParenFrame_pfKidEnd = dtb__437; f_ParenFrame_pfKidStructDepth = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 1067 "Vuna/Compiler/Frontend/Cst.vuna"
let v_pfKidStructDepth = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__439; f_ParenFrame_pfId = dtb__440; f_ParenFrame_pfOpen = dtb__441; f_ParenFrame_pfFirst = dtb__442; f_ParenFrame_pfPrev = dtb__443; f_ParenFrame_pfKids = dtb__444; f_ParenFrame_pfKidKind = dtb__445; f_ParenFrame_pfKidOpen = dtb__446; f_ParenFrame_pfKidEnd = dtb__447; f_ParenFrame_pfKidStructDepth = dtb__448 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))
