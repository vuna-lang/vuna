open Vuna_runtime
type t_TriviaKind = C_TriviaKind_TrivSpace | C_TriviaKind_TrivLineComment | C_TriviaKind_TrivBlockComment
and t_Trivia = { f_Trivia_triviaKind : t_TriviaKind; f_Trivia_triviaText : string; f_Trivia_triviaSpan : Base_dLoc.t_Span }
and t_CstToken = { f_CstToken_cstTag : string; f_CstToken_cstText : string; f_CstToken_cstSpan : Base_dLoc.t_Span; f_CstToken_cstLeading : t_Trivia Core.t_List }
and t_LineCur = { f_LineCur_lcOff : int; f_LineCur_lcLine : int; f_LineCur_lcCol : int; f_LineCur_lcOffset : int }
and t_TrivComment = { f_TrivComment_tcommKind : Frontend_dLexer.t_CKind; f_TrivComment_tcommSpan : Base_dLoc.t_Span; f_TrivComment_tcommStart : int; f_TrivComment_tcommEnd : int }
and t_CstKind = C_CstKind_CstFileKind | C_CstKind_CstModHeadKind | C_CstKind_CstImportKind | C_CstKind_CstFixityKind | C_CstKind_CstExportItemKind | C_CstKind_CstDeclKind | C_CstKind_CstCtorKind | C_CstKind_CstFieldKind | C_CstKind_CstMethodKind | C_CstKind_CstBindingKind | C_CstKind_CstAltKind | C_CstKind_CstExprKind | C_CstKind_CstPatKind | C_CstKind_CstDoStmtKind | C_CstKind_CstMacroKind
and t_CstSurface = { f_CstSurface_cstParenDepth : int; f_CstSurface_cstBacktick : bool; f_CstSurface_cstSection : t_SectionShape B_dData_dMaybe.t_Maybe; f_CstSurface_cstInterpMulti : bool B_dData_dMaybe.t_Maybe; f_CstSurface_cstHoleTrees : t_CstNode Core.t_List }
and t_CstNode = C_CstNode_CstLeaf of (t_CstToken) | C_CstNode_CstBranch of (t_CstKind) * (int) * (Base_dLoc.t_Span) * (t_CstSurface) * (t_CstSem B_dData_dMaybe.t_Maybe) * (t_CstNode Core.t_List)
and t_CstSem = C_CstSem_SemModHead of (Frontend_dAst.t_ModDecl) | C_CstSem_SemImport of (Frontend_dAst.t_Import) | C_CstSem_SemReexportImport of (Frontend_dAst.t_Import) * (Frontend_dAst.t_ExportItem Core.t_List) | C_CstSem_SemExportNamespace of (Frontend_dAst.t_ExportItem) | C_CstSem_SemExportItem of (Frontend_dAst.t_ExportItem) | C_CstSem_SemFixity of (Frontend_dAst.t_FixityDecl) | C_CstSem_SemMacroDecl of (Frontend_dAst.t_MacroDecl) | C_CstSem_SemDecl of (Frontend_dAst.t_Decl) * (Frontend_dAst.t_ExportSpec B_dData_dMaybe.t_Maybe) * (Frontend_dAst.t_OpacitySpec B_dData_dMaybe.t_Maybe) | C_CstSem_SemCtor of (Frontend_dAst.t_Ctor) | C_CstSem_SemField of (Frontend_dAst.t_Field) | C_CstSem_SemMethod of (Frontend_dAst.t_ClassMethod) | C_CstSem_SemBinding of (Frontend_dAst.t_Binding) | C_CstSem_SemBindingSig of (string) * (Frontend_dAst.t_Expr Core.t_List) * (Frontend_dAst.t_Expr) * (Frontend_dAst.t_NodeRef) | C_CstSem_SemAlt of (Frontend_dAst.t_Alt) | C_CstSem_SemExpr of (Frontend_dAst.t_Expr) | C_CstSem_SemPat of (Frontend_dAst.t_Pat) | C_CstSem_SemDoStmt of (Frontend_dAst.t_DoStmt) | C_CstSem_SemMacro of (string) * (int)
and t_CstProjection = C_CstProjection_ProjBytes | C_CstProjection_ProjNodes
and t_NodeEvent = C_NodeEvent_EvOpen of (t_CstKind) * (int) * (int) | C_NodeEvent_EvSem of (int) * (t_CstSem) | C_NodeEvent_EvClose of (int)
and t_NestFrame = { f_NestFrame_nfKind : t_CstKind; f_NestFrame_nfId : int; f_NestFrame_nfStart : Base_dLoc.t_Span; f_NestFrame_nfKids : t_CstNode Core.t_List; f_NestFrame_nfSem : t_CstSem B_dData_dMaybe.t_Maybe }
and t_FixityFacts = { f_FixityFacts_ffParens : (int, int) B_dContainer_dHashMap.t_HashMap; f_FixityFacts_ffBackticks : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List; f_FixityFacts_ffSections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_FactEntries = { f_FactEntries_feParens : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FactEntries_feBackticks : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List; f_FactEntries_feSections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_CstIndex = { f_CstIndex_ciById : (int, t_CstNode) B_dContainer_dHashMap.t_HashMap; f_CstIndex_ciBySpan : (int, t_CstNode) B_dContainer_dHashMap.t_HashMap }
and t_IndexAcc = { f_IndexAcc_iaById : (int, t_CstNode) B_dData_dTuple.t_Tuple2 Core.t_List; f_IndexAcc_iaBySpan : (int, t_CstNode) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_SectionShape = C_SectionShape_SectionOp of (string) | C_SectionShape_SectionLeft of (string) | C_SectionShape_SectionRight of (string)
and t_ParenFrame = { f_ParenFrame_pfKind : t_CstKind; f_ParenFrame_pfId : int; f_ParenFrame_pfOpen : int; f_ParenFrame_pfFirst : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe; f_ParenFrame_pfPrev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe; f_ParenFrame_pfKids : int; f_ParenFrame_pfKidKind : t_CstKind B_dData_dMaybe.t_Maybe; f_ParenFrame_pfKidOpen : int; f_ParenFrame_pfKidEnd : int; f_ParenFrame_pfKidStructDepth : int }

# 92 "Vunac/Frontend/Cst.vuna"
let v_lineCurStart = { f_LineCur_lcOff = 0; f_LineCur_lcLine = 1; f_LineCur_lcCol = 1; f_LineCur_lcOffset = 0 }

# 95 "Vunac/Frontend/Cst.vuna"
let v_curPos = (fun (c : t_LineCur) -> { Base_dLoc.f_Pos_posLine = (c).f_LineCur_lcLine; Base_dLoc.f_Pos_posCol = (c).f_LineCur_lcCol; Base_dLoc.f_Pos_posOffset = (c).f_LineCur_lcOffset; Base_dLoc.f_Pos_posEndOffset = (c).f_LineCur_lcOffset })

# 99 "Vunac/Frontend/Cst.vuna"
let v_stepCur = (fun (src : string) (c : t_LineCur) -> (if ((let b = src in let k = (c).f_LineCur_lcOff in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 10) then { f_LineCur_lcOff = ((c).f_LineCur_lcOff + 1); f_LineCur_lcLine = ((c).f_LineCur_lcLine + 1); f_LineCur_lcCol = 1; f_LineCur_lcOffset = ((c).f_LineCur_lcOffset + 1) } else { f_LineCur_lcOff = ((c).f_LineCur_lcOff + 1); f_LineCur_lcLine = (c).f_LineCur_lcLine; f_LineCur_lcCol = ((c).f_LineCur_lcCol + 1); f_LineCur_lcOffset = ((c).f_LineCur_lcOffset + 1) }))

# 108 "Vunac/Frontend/Cst.vuna"
let rec v_advanceTo = (fun (fuel : int) (src : string) (c : t_LineCur) (target : Base_dLoc.t_Pos) -> (if (fuel <= 0) then c else (if (if ((c).f_LineCur_lcLine > (Base_dLoc.v_posLine target)) then true else (if ((c).f_LineCur_lcLine = (Base_dLoc.v_posLine target)) then ((c).f_LineCur_lcCol >= (Base_dLoc.v_posCol target)) else false)) then c else (if ((c).f_LineCur_lcOff >= (String.length src)) then c else ((((v_advanceTo (fuel - 1)) src) ((v_stepCur src) c)) target)))))

# 117 "Vunac/Frontend/Cst.vuna"
let rec v_advanceBy = (fun (fuel : int) (src : string) (c : t_LineCur) (n : int) -> (if (fuel <= 0) then c else (if (n <= 0) then c else (if ((c).f_LineCur_lcOff >= (String.length src)) then c else ((((v_advanceBy (fuel - 1)) src) ((v_stepCur src) c)) (n - 1))))))

# 126 "Vunac/Frontend/Cst.vuna"
let v_sliceText = (fun (src : string) (from : int) (to_ : int) -> (if (to_ <= from) then "" else (((dtp_substring from) (to_ - from)) src)))

# 133 "Vunac/Frontend/Cst.vuna"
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

# 169 "Vunac/Frontend/Cst.vuna"
let v_spanStartOf = (fun (sp : Base_dLoc.t_Span) -> { Base_dLoc.f_Pos_posLine = (Base_dLoc.v_spanStartLine sp); Base_dLoc.f_Pos_posCol = (Base_dLoc.v_spanStartCol sp); Base_dLoc.f_Pos_posOffset = (Base_dLoc.v_spanStartOffset sp); Base_dLoc.f_Pos_posEndOffset = (Base_dLoc.v_spanStartOffset sp) })

# 172 "Vunac/Frontend/Cst.vuna"
let v_spanEndOf = (fun (sp : Base_dLoc.t_Span) -> { Base_dLoc.f_Pos_posLine = (Base_dLoc.v_spanEndLine sp); Base_dLoc.f_Pos_posCol = (Base_dLoc.v_spanEndCol sp); Base_dLoc.f_Pos_posOffset = (Base_dLoc.v_spanEndOffset sp); Base_dLoc.f_Pos_posEndOffset = (Base_dLoc.v_spanEndOffset sp) })

# 158 "Vunac/Frontend/Cst.vuna"
let rec v_toTrivComments = (fun (mc0 : int) (mc1 : string) (mc2 : t_LineCur) (mc3 : Frontend_dLexer.t_Comment Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__9 with
  | { Frontend_dLexer.f_Comment_commentKind = dtb__11; Frontend_dLexer.f_Comment_commentText = dtb__12; Frontend_dLexer.f_Comment_commentSpan = dtb__13 } -> (let c1 = ((((v_advanceTo mc0) mc1) mc2) (v_spanStartOf dtb__13)) in (let c2 = ((((v_advanceTo mc0) mc1) c1) (v_spanEndOf dtb__13)) in (let c3 = ((((v_advanceBy mc0) mc1) c2) 1) in (let tailRes = ((((v_toTrivComments mc0) mc1) c3) dtb__10) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ f_TrivComment_tcommKind = dtb__11; f_TrivComment_tcommSpan = dtb__13; f_TrivComment_tcommStart = (c1).f_LineCur_lcOff; f_TrivComment_tcommEnd = (c3).f_LineCur_lcOff }, (B_dData_dTuple_dOps.v_firstOf tailRes))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tailRes) }))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vunac/Frontend/Cst.vuna"
let v_spaceTrivia = (fun (src : string) (from : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) (to_ : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) -> (let fo = (B_dData_dTuple_dOps.v_firstOf from) in (let to2 = (B_dData_dTuple_dOps.v_firstOf to_) in (if (to2 <= fo) then Core.C_List_Nil else (let fp = (B_dData_dTuple_dOps.v_secondOf from) in (let tp = (B_dData_dTuple_dOps.v_secondOf to_) in (Core.C_List__x58__x58_ ({ f_Trivia_triviaKind = C_TriviaKind_TrivSpace; f_Trivia_triviaText = (((v_sliceText src) fo) to2); f_Trivia_triviaSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine fp); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol fp); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine tp); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_posCol tp); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset fp); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posOffset tp) } }, Core.C_List_Nil))))))))

# 190 "Vunac/Frontend/Cst.vuna"
let v_commentTriviaKind = (fun (mc0 : Frontend_dLexer.t_CKind) -> (match mc0 with
  | Frontend_dLexer.C_CKind_CBlock -> C_TriviaKind_TrivBlockComment
  | Frontend_dLexer.C_CKind_CLine -> C_TriviaKind_TrivLineComment
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vunac/Frontend/Cst.vuna"
let v_commentTrivia = (fun (src : string) (tc : t_TrivComment) -> (let start = (tc).f_TrivComment_tcommStart in { f_Trivia_triviaKind = (v_commentTriviaKind (tc).f_TrivComment_tcommKind); f_Trivia_triviaText = (((v_sliceText src) start) (tc).f_TrivComment_tcommEnd); f_Trivia_triviaSpan = (tc).f_TrivComment_tcommSpan }))

# 203 "Vunac/Frontend/Cst.vuna"
let v_commentEndPos = (fun (tc : t_TrivComment) -> (let endSp = (tc).f_TrivComment_tcommSpan in { B_dData_dTuple.f_Tuple2_t2_u0 = (tc).f_TrivComment_tcommEnd; B_dData_dTuple.f_Tuple2_t2_u1 = ((Frontend_dLexer.v_advanceChar 0) (v_spanEndOf endSp)) }))

# 210 "Vunac/Frontend/Cst.vuna"
let rec v_gapTrivia = (fun (mc0 : string) (mc1 : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) (mc2 : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) (mc3 : t_TrivComment Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (let cStart = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__14).f_TrivComment_tcommStart; B_dData_dTuple.f_Tuple2_t2_u1 = (v_spanStartOf (dtb__14).f_TrivComment_tcommSpan) } in ((B_dData_dList.v_append (((v_spaceTrivia mc0) mc1) cStart)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ (((v_commentTrivia mc0) dtb__14), Core.C_List_Nil))) ((((v_gapTrivia mc0) (v_commentEndPos dtb__14)) mc2) dtb__15))))
  | Core.C_List_Nil -> (((v_spaceTrivia mc0) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vunac/Frontend/Cst.vuna"
let rec v_takeCommentsBefore = (fun (mc0 : int) (mc1 : t_TrivComment Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (if ((dtb__16).f_TrivComment_tcommStart < mc0) then (let taken = ((v_takeCommentsBefore mc0) dtb__17) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__16, (B_dData_dTuple_dOps.v_firstOf taken))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf taken) }) else { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (dtb__16, dtb__17)) })
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vunac/Frontend/Cst.vuna"
let v_commentStartsAtOrAfter = (fun (bound : int) (c : t_TrivComment) -> ((c).f_TrivComment_tcommStart >= bound))

# 239 "Vunac/Frontend/Cst.vuna"
let v_tokenNode = (fun (src : string) (curStart : t_LineCur) (prevEnd : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) (comments : t_TrivComment Core.t_List) (t : Frontend_dLexer.t_PTok) -> (let end_ = (Base_dLoc.v_posEndOffset (t).Frontend_dLexer.f_PTok_ptokPos) in (let text = (((v_sliceText src) (curStart).f_LineCur_lcOff) end_) in (let curEnd = ((((v_advanceBy (String.length src)) src) curStart) (end_ - (curStart).f_LineCur_lcOff)) in (let startPos = (v_curPos curStart) in (let sp = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine startPos); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol startPos); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine (v_curPos curEnd)); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_posCol (v_curPos curEnd)); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset startPos); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posOffset (v_curPos curEnd)) } in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_CstToken_cstTag = (v_tokTag (t).Frontend_dLexer.f_PTok_ptokTok); f_CstToken_cstText = text; f_CstToken_cstSpan = sp; f_CstToken_cstLeading = ((((v_gapTrivia src) prevEnd) { B_dData_dTuple.f_Tuple2_t2_u0 = (curStart).f_LineCur_lcOff; B_dData_dTuple.f_Tuple2_t2_u1 = startPos }) comments) }; B_dData_dTuple.f_Tuple2_t2_u1 = curEnd }))))))

# 263 "Vunac/Frontend/Cst.vuna"
let rec v_buildTokens = (fun (mc0 : string) (mc1 : t_TrivComment Core.t_List) (mc2 : t_LineCur) (mc3 : (int, Base_dLoc.t_Pos) B_dData_dTuple.t_Tuple2) (mc4 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (let curStart = ((((v_advanceTo (String.length mc0)) mc0) mc2) (dtb__18).Frontend_dLexer.f_PTok_ptokPos) in (let start = (curStart).f_LineCur_lcOff in (let before = ((v_takeCommentsBefore start) mc1) in (let live = ((B_dData_dList.v_filter (v_commentStartsAtOrAfter (B_dData_dTuple_dOps.v_firstOf mc3))) (B_dData_dTuple_dOps.v_firstOf before)) in (let node = (((((v_tokenNode mc0) curStart) mc3) live) dtb__18) in (let curEnd = (B_dData_dTuple_dOps.v_secondOf node) in (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf node), (((((v_buildTokens mc0) (B_dData_dTuple_dOps.v_secondOf before)) curEnd) { B_dData_dTuple.f_Tuple2_t2_u0 = (curEnd).f_LineCur_lcOff; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curPos curEnd) }) dtb__19)))))))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vunac/Frontend/Cst.vuna"
let v_lexTokensOf = (fun (source : string) (toks : Frontend_dLexer.t_PTok Core.t_List) (comments : Frontend_dLexer.t_Comment Core.t_List) -> (let fuel = ((String.length source) + 1) in (let tcs = ((((v_toTrivComments fuel) source) v_lineCurStart) comments) in (((((v_buildTokens source) (B_dData_dTuple_dOps.v_firstOf tcs)) v_lineCurStart) { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dLoc.f_Pos_posLine = 1; Base_dLoc.f_Pos_posCol = 1; Base_dLoc.f_Pos_posOffset = 0; Base_dLoc.f_Pos_posEndOffset = 0 } }) toks))))

# 293 "Vunac/Frontend/Cst.vuna"
let v_lineCurAt = (fun (p : Base_dLoc.t_Pos) -> { f_LineCur_lcOff = (Base_dLoc.v_posOffset p); f_LineCur_lcLine = (Base_dLoc.v_posLine p); f_LineCur_lcCol = (Base_dLoc.v_posCol p); f_LineCur_lcOffset = (Base_dLoc.v_posOffset p) })

# 288 "Vunac/Frontend/Cst.vuna"
let v_lexTokensOfFrom = (fun (source : string) (start : Base_dLoc.t_Pos) (toks : Frontend_dLexer.t_PTok Core.t_List) -> (((((v_buildTokens source) Core.C_List_Nil) (v_lineCurAt start)) { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_posOffset start); B_dData_dTuple.f_Tuple2_t2_u1 = start }) toks))

# 298 "Vunac/Frontend/Cst.vuna"
let v_lexCst = (fun (source : string) -> (let nd_uscrut1 = (Frontend_dLexer.v_lexSourceWithComments source) in (match nd_uscrut1 with
  | Base_dDiagnostic.C_Check_OkC (dtb__20) -> (match dtb__20 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 } -> (B_dData_dMaybe.C_Maybe_Just (((Base_dCompilerObs.v_obsPure "vuna.parse.cst") (fun (_u : int) -> (((v_lexTokensOf source) dtb__21) dtb__22)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__23) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 305 "Vunac/Frontend/Cst.vuna"
let v_triviaTextOf = (fun (tr : t_Trivia) -> (tr).f_Trivia_triviaText)

# 309 "Vunac/Frontend/Cst.vuna"
let v_renderParts = (fun (t : t_CstToken) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_triviaTextOf) (t).f_CstToken_cstLeading)) (Core.C_List__x58__x58_ ((t).f_CstToken_cstText, Core.C_List_Nil))))

# 313 "Vunac/Frontend/Cst.vuna"
let v_renderCst = (fun (toks : t_CstToken Core.t_List) -> (Core.dtp_concatMany ((B_dData_dList.v_concatMap v_renderParts) toks)))

# 317 "Vunac/Frontend/Cst.vuna"
let v_roundtripOk = (fun (s : string) -> (match (v_lexCst s) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> ((v_renderCst dtb__24) = s)
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vunac/Frontend/Cst.vuna"
let v_emptyCstSurface = { f_CstSurface_cstParenDepth = 0; f_CstSurface_cstBacktick = false; f_CstSurface_cstSection = B_dData_dMaybe.C_Maybe_Nothing; f_CstSurface_cstInterpMulti = B_dData_dMaybe.C_Maybe_Nothing; f_CstSurface_cstHoleTrees = Core.C_List_Nil }

# 436 "Vunac/Frontend/Cst.vuna"
let v_nodeSem = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> dtb__29
  | C_CstNode_CstLeaf (dtb__31) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vunac/Frontend/Cst.vuna"
let v_nodeSpan = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> dtb__34
  | C_CstNode_CstLeaf (dtb__38) -> (dtb__38).f_CstToken_cstSpan
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vunac/Frontend/Cst.vuna"
let v_nodeSurface = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__39, dtb__40, dtb__41, dtb__42, dtb__43, dtb__44) -> dtb__42
  | C_CstNode_CstLeaf (dtb__45) -> v_emptyCstSurface
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vunac/Frontend/Cst.vuna"
let v_nodeId = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51) -> (B_dData_dMaybe.C_Maybe_Just (dtb__47))
  | C_CstNode_CstLeaf (dtb__52) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vunac/Frontend/Cst.vuna"
let v_nodeKind = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58) -> (B_dData_dMaybe.C_Maybe_Just (dtb__53))
  | C_CstNode_CstLeaf (dtb__59) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vunac/Frontend/Cst.vuna"
let v_cstChildren = (fun (mc0 : t_CstProjection) (mc1 : t_CstNode) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> (match mc0 with
  | C_CstProjection_ProjBytes -> dtb__65
  | C_CstProjection_ProjNodes -> ((B_dData_dList.v_append dtb__65) (dtb__63).f_CstSurface_cstHoleTrees)
  | _ -> failwith "DT: impossible branch"
)
  | C_CstNode_CstLeaf (dtb__66) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vunac/Frontend/Cst.vuna"
let v_cstWalkFuel = 1000000

# 487 "Vunac/Frontend/Cst.vuna"
let v_nodeChildren = (fun (node : t_CstNode) -> ((v_cstChildren C_CstProjection_ProjBytes) node))

# 491 "Vunac/Frontend/Cst.vuna"
let v_nodeChildrenAll = (fun (node : t_CstNode) -> ((v_cstChildren C_CstProjection_ProjNodes) node))

# 495 "Vunac/Frontend/Cst.vuna"
let v_nodeToken = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__67, dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_CstNode_CstLeaf (dtb__73) -> (B_dData_dMaybe.C_Maybe_Just (dtb__73))
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vunac/Frontend/Cst.vuna"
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

# 501 "Vunac/Frontend/Cst.vuna"
let v_nodeKindTag = (fun (mc0 : t_CstNode) -> (match mc0 with
  | C_CstNode_CstBranch (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78, dtb__79) -> (v_cstKindTag dtb__74)
  | C_CstNode_CstLeaf (dtb__80) -> "leaf"
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vunac/Frontend/Cst.vuna"
let v_spanFrom = (fun (a : Base_dLoc.t_Span) (b : Base_dLoc.t_Span) -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_spanStartLine a); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_spanStartCol a); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_spanEndLine b); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_spanEndCol b); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_spanStartOffset a); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_spanEndOffset b) })

# 561 "Vunac/Frontend/Cst.vuna"
let v_degenerateSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 1; Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = 1; Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 565 "Vunac/Frontend/Cst.vuna"
let rec v_lastSpanOfList = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Base_dLoc.t_Span Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> ((v_lastSpanOfList dtb__81) dtb__82)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vunac/Frontend/Cst.vuna"
let v_lastSpanOf = (fun (d : Base_dLoc.t_Span) (kids : t_CstNode Core.t_List) -> ((v_lastSpanOfList d) ((B_dData_dList.v_map v_nodeSpan) kids)))

# 574 "Vunac/Frontend/Cst.vuna"
let v_headSpan = (fun (mc0 : Base_dLoc.t_Span) (mc1 : t_CstToken Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (dtb__83).f_CstToken_cstSpan
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vunac/Frontend/Cst.vuna"
let v_finishFrame = (fun (f : t_NestFrame) -> (let kids = (B_dData_dList.v_reverse (f).f_NestFrame_nfKids) in (let endSp = ((v_lastSpanOf (f).f_NestFrame_nfStart) kids) in (C_CstNode_CstBranch ((f).f_NestFrame_nfKind, (f).f_NestFrame_nfId, ((v_spanFrom (f).f_NestFrame_nfStart) endSp), v_emptyCstSurface, (f).f_NestFrame_nfSem, kids)))))

# 587 "Vunac/Frontend/Cst.vuna"
let v_pushLeaves = (fun (mc0 : t_CstNode Core.t_List) (mc1 : t_NestFrame Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (Core.C_List__x58__x58_ ({ f_NestFrame_nfKind = (dtb__85).f_NestFrame_nfKind; f_NestFrame_nfId = (dtb__85).f_NestFrame_nfId; f_NestFrame_nfStart = (dtb__85).f_NestFrame_nfStart; f_NestFrame_nfKids = ((B_dData_dList.v_append (B_dData_dList.v_reverse mc0)) (dtb__85).f_NestFrame_nfKids); f_NestFrame_nfSem = (dtb__85).f_NestFrame_nfSem }, dtb__86))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vunac/Frontend/Cst.vuna"
let v_pushInto = (fun (node : t_CstNode) (f : t_NestFrame) -> { f_NestFrame_nfKind = (f).f_NestFrame_nfKind; f_NestFrame_nfId = (f).f_NestFrame_nfId; f_NestFrame_nfStart = (f).f_NestFrame_nfStart; f_NestFrame_nfKids = (Core.C_List__x58__x58_ (node, (f).f_NestFrame_nfKids)); f_NestFrame_nfSem = (f).f_NestFrame_nfSem })

# 597 "Vunac/Frontend/Cst.vuna"
let v_attachSem = (fun (mc0 : t_CstSem) (mc1 : t_NestFrame Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (Core.C_List__x58__x58_ ({ f_NestFrame_nfKind = (dtb__87).f_NestFrame_nfKind; f_NestFrame_nfId = (dtb__87).f_NestFrame_nfId; f_NestFrame_nfStart = (dtb__87).f_NestFrame_nfStart; f_NestFrame_nfKids = (dtb__87).f_NestFrame_nfKids; f_NestFrame_nfSem = (B_dData_dMaybe.C_Maybe_Just (mc0)) }, dtb__88))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vunac/Frontend/Cst.vuna"
let v_closeTopFrame = (fun (mc0 : t_NestFrame Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__90 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (Core.C_List__x58__x58_ (((v_pushInto (v_finishFrame dtb__89)) dtb__91), dtb__92))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__89, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vunac/Frontend/Cst.vuna"
let rec v_nestFrameCount = (fun (mc0 : t_NestFrame Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__93, dtb__94) -> (1 + (v_nestFrameCount dtb__94))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vunac/Frontend/Cst.vuna"
let rec v_closeAllFrames = (fun (fuel : int) (frames : t_NestFrame Core.t_List) -> (if (fuel <= 0) then frames else (let nd_uscrut2 = frames in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__96 with
  | Core.C_List__x58__x58_ (dtb__97, dtb__98) -> ((v_closeAllFrames (fuel - 1)) (v_closeTopFrame frames))
  | _ -> frames
)
  | _ -> frames
))))

# 623 "Vunac/Frontend/Cst.vuna"
let v_eventIndex = (fun (mc0 : t_NodeEvent) -> (match mc0 with
  | C_NodeEvent_EvClose (dtb__99) -> dtb__99
  | C_NodeEvent_EvSem (dtb__100, dtb__101) -> 0
  | C_NodeEvent_EvOpen (dtb__102, dtb__103, dtb__104) -> dtb__103
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vunac/Frontend/Cst.vuna"
let rec v_nestEvents = (fun (mc0 : t_CstToken Core.t_List) (mc1 : int) (mc2 : t_NestFrame Core.t_List) (mc3 : t_NodeEvent Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__105 with
  | C_NodeEvent_EvSem (dtb__107, dtb__108) -> ((((v_nestEvents mc0) mc1) ((v_attachSem dtb__108) mc2)) dtb__106)
  | _ -> (let at = (v_eventIndex dtb__105) in (let n = (at - mc1) in (let live2 = ((B_dData_dList.v_drop n) mc0) in (let frames1 = ((v_pushLeaves ((B_dData_dList.v_map (fun (t : t_CstToken) -> (C_CstNode_CstLeaf (t)))) ((B_dData_dList.v_take n) mc0))) mc2) in (match dtb__105 with
  | C_NodeEvent_EvSem (dtb__109, dtb__110) -> ((((v_nestEvents live2) at) ((v_attachSem dtb__110) frames1)) dtb__106)
  | C_NodeEvent_EvOpen (dtb__111, dtb__112, dtb__113) -> ((((v_nestEvents live2) at) (Core.C_List__x58__x58_ ({ f_NestFrame_nfKind = dtb__111; f_NestFrame_nfId = dtb__113; f_NestFrame_nfStart = ((v_headSpan v_degenerateSpan) live2); f_NestFrame_nfKids = Core.C_List_Nil; f_NestFrame_nfSem = B_dData_dMaybe.C_Maybe_Nothing }, frames1))) dtb__106)
  | C_NodeEvent_EvClose (dtb__114) -> ((((v_nestEvents live2) at) (v_closeTopFrame frames1)) dtb__106)
  | _ -> failwith "DT: impossible branch"
)))))
)
  | Core.C_List_Nil -> ((v_closeAllFrames ((v_nestFrameCount mc2) + 1)) ((v_pushLeaves ((B_dData_dList.v_map (fun (t : t_CstToken) -> (C_CstNode_CstLeaf (t)))) mc0)) mc2))
  | _ -> failwith "DT: impossible branch"
))

# 655 "Vunac/Frontend/Cst.vuna"
let v_finishRoot = (fun (mc0 : Base_dLoc.t_Span) (mc1 : t_NestFrame Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (C_CstNode_CstBranch (C_CstKind_CstFileKind, 0, mc0, v_emptyCstSurface, B_dData_dMaybe.C_Maybe_Nothing, Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__115, dtb__116) -> (C_CstNode_CstBranch (C_CstKind_CstFileKind, (dtb__115).f_NestFrame_nfId, mc0, v_emptyCstSurface, (dtb__115).f_NestFrame_nfSem, (B_dData_dList.v_reverse (dtb__115).f_NestFrame_nfKids)))
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vunac/Frontend/Cst.vuna"
let v_tokenSpanOf = (fun (t : t_CstToken) -> (t).f_CstToken_cstSpan)

# 664 "Vunac/Frontend/Cst.vuna"
let v_tokensSpan = (fun (mc0 : t_CstToken Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__117, dtb__118) -> ((v_spanFrom (dtb__117).f_CstToken_cstSpan) ((v_lastSpanOfList (dtb__117).f_CstToken_cstSpan) ((B_dData_dList.v_map v_tokenSpanOf) dtb__118)))
  | Core.C_List_Nil -> v_degenerateSpan
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vunac/Frontend/Cst.vuna"
let v_nestToTree = (fun (toks : t_CstToken Core.t_List) (events : t_NodeEvent Core.t_List) -> (let root = { f_NestFrame_nfKind = C_CstKind_CstFileKind; f_NestFrame_nfId = 0; f_NestFrame_nfStart = ((v_headSpan v_degenerateSpan) toks); f_NestFrame_nfKids = Core.C_List_Nil; f_NestFrame_nfSem = B_dData_dMaybe.C_Maybe_Nothing } in (let frames = ((((v_nestEvents toks) 0) (Core.C_List__x58__x58_ (root, Core.C_List_Nil))) events) in (let sp = (v_tokensSpan toks) in ((v_finishRoot sp) frames)))))

# 682 "Vunac/Frontend/Cst.vuna"
let v_holeRootOf = (fun (node : t_CstNode) -> (let nd_uscrut1 = (v_nodeChildren node) in (match nd_uscrut1 with
  | Core.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__120 with
  | Core.C_List_Nil -> dtb__119
  | _ -> node
)
  | _ -> node
)))

# 724 "Vunac/Frontend/Cst.vuna"
let rec v_lookupHoleTrees = (fun (mc0 : int) (mc1 : (int, t_CstNode Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__121 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (if (dtb__123 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__124)) else ((v_lookupHoleTrees mc0) dtb__122))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vunac/Frontend/Cst.vuna"
let v_emptyKey = (0 - 1)

# 741 "Vunac/Frontend/Cst.vuna"
let v_emptyParenTable = ((((B_dContainer_dHashMap.v_remove B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) v_emptyKey) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_emptyKey; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }, Core.C_List_Nil))))

# 747 "Vunac/Frontend/Cst.vuna"
let v_emptyFixityFacts = { f_FixityFacts_ffParens = v_emptyParenTable; f_FixityFacts_ffBackticks = Core.C_List_Nil; f_FixityFacts_ffSections = Core.C_List_Nil }

# 758 "Vunac/Frontend/Cst.vuna"
let v_parenDepthOfFacts = (fun (f : t_FixityFacts) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) nid) (f).f_FixityFacts_ffParens) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> dtb__125
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vunac/Frontend/Cst.vuna"
let rec v_lookupBacktick = (fun (mc0 : int) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__126, dtb__127) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__126) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__126) else ((v_lookupBacktick mc0) dtb__127))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vunac/Frontend/Cst.vuna"
let v_backtickOfFacts = (fun (f : t_FixityFacts) (nid : int) -> ((v_lookupBacktick nid) (f).f_FixityFacts_ffBackticks))

# 776 "Vunac/Frontend/Cst.vuna"
let rec v_lookupSection = (fun (mc0 : int) (mc1 : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__128, dtb__129) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__128) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__128))) else ((v_lookupSection mc0) dtb__129))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vunac/Frontend/Cst.vuna"
let v_sectionOfFacts = (fun (f : t_FixityFacts) (sp : Base_dLoc.t_Span) -> ((v_lookupSection (Base_dLoc.v_spanStartOffset sp)) (f).f_FixityFacts_ffSections))

# 782 "Vunac/Frontend/Cst.vuna"
let rec v_lookupInterp = (fun (mc0 : int) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__130) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__130) else ((v_lookupInterp mc0) dtb__131))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vunac/Frontend/Cst.vuna"
let rec v_applySurfaceTree = (fun (mc0 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc1 : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : (int, t_CstNode Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc5 : t_CstNode) -> (match mc5 with
  | C_CstNode_CstBranch (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136, dtb__137) -> (let parenDepth = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) dtb__133) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> dtb__139
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in (let surface = { f_CstSurface_cstParenDepth = parenDepth; f_CstSurface_cstBacktick = ((v_lookupBacktick dtb__133) mc1); f_CstSurface_cstSection = ((v_lookupSection (Base_dLoc.v_spanStartOffset dtb__134)) mc2); f_CstSurface_cstInterpMulti = (if ((v_lookupInterp (Base_dLoc.v_spanStartOffset dtb__134)) mc3) then (B_dData_dMaybe.C_Maybe_Just (true)) else B_dData_dMaybe.C_Maybe_Nothing); f_CstSurface_cstHoleTrees = (match ((v_lookupHoleTrees dtb__133) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> dtb__138
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) } in (C_CstNode_CstBranch (dtb__132, dtb__133, dtb__134, surface, dtb__136, ((B_dData_dList.v_map (((((v_applySurfaceTree mc0) mc1) mc2) mc3) mc4)) dtb__137)))))
  | C_CstNode_CstLeaf (dtb__140) -> (C_CstNode_CstLeaf (dtb__140))
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vunac/Frontend/Cst.vuna"
let v_nestToTreeWithSurface = (fun (toks : t_CstToken Core.t_List) (events : t_NodeEvent Core.t_List) (parenEntries : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (backticks : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (sections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List) (interps : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (holeTrees : (int, t_CstNode Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let parens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) parenEntries) in ((((((v_applySurfaceTree parens) backticks) sections) interps) holeTrees) ((v_nestToTree toks) events))))

# 791 "Vunac/Frontend/Cst.vuna"
let v_emptyFactEntries = { f_FactEntries_feParens = Core.C_List_Nil; f_FactEntries_feBackticks = Core.C_List_Nil; f_FactEntries_feSections = Core.C_List_Nil }

# 794 "Vunac/Frontend/Cst.vuna"
let rec v_factsGo = (fun (fuel : int) (node : t_CstNode) (acc : t_FactEntries) -> (if (fuel <= 0) then acc else (((v_factsStep fuel) node) acc)))
# 797 "Vunac/Frontend/Cst.vuna"
and v_factsStep = (fun (mc0 : int) (mc1 : t_CstNode) (mc2 : t_FactEntries) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> (let acc1 = (if ((dtb__144).f_CstSurface_cstParenDepth > 0) then { mc2 with f_FactEntries_feParens = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__144).f_CstSurface_cstParenDepth }, (mc2).f_FactEntries_feParens)) } else mc2) in (let acc2 = (if (dtb__144).f_CstSurface_cstBacktick then { acc1 with f_FactEntries_feBackticks = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = true }, (acc1).f_FactEntries_feBackticks)) } else acc1) in (let acc3 = (match (dtb__144).f_CstSurface_cstSection with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> { acc2 with f_FactEntries_feSections = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_spanStartOffset dtb__143); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 }, (acc2).f_FactEntries_feSections)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> acc2
  | _ -> failwith "DT: impossible branch"
) in (((v_factsGoList mc0) ((v_cstChildren C_CstProjection_ProjNodes) mc1)) acc3))))
  | C_CstNode_CstLeaf (dtb__148) -> mc2
  | _ -> failwith "DT: impossible branch"
))
# 814 "Vunac/Frontend/Cst.vuna"
and v_factsGoList = (fun (mc0 : int) (mc1 : t_CstNode Core.t_List) (mc2 : t_FactEntries) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (((v_factsGoList mc0) dtb__150) (((v_factsGo (mc0 - 1)) dtb__149) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vunac/Frontend/Cst.vuna"
let v_fixityFactsOf = (fun (root : t_CstNode) -> (let entries = (((v_factsGo v_cstWalkFuel) root) v_emptyFactEntries) in { f_FixityFacts_ffParens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (entries).f_FactEntries_feParens); f_FixityFacts_ffBackticks = (entries).f_FactEntries_feBackticks; f_FixityFacts_ffSections = (entries).f_FactEntries_feSections }))

# 823 "Vunac/Frontend/Cst.vuna"
let v_fixityFactsOfParts = (fun (parens : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (backticks : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (sections : (int, t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List) (holeRoots : t_CstNode Core.t_List) -> (let holes = (((v_factsGoList v_cstWalkFuel) holeRoots) v_emptyFactEntries) in (let liveParens = ((B_dData_dList.v_filter (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) > 0))) parens) in (let liveBackticks = ((B_dData_dList.v_filter (fun (p : (int, bool) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) backticks) in (let parenEntries = ((B_dData_dList.v_append liveParens) (holes).f_FactEntries_feParens) in (let backtickEntries = ((B_dData_dList.v_append liveBackticks) (holes).f_FactEntries_feBackticks) in (let sectionEntries = ((B_dData_dList.v_append sections) (holes).f_FactEntries_feSections) in { f_FixityFacts_ffParens = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) parenEntries); f_FixityFacts_ffBackticks = backtickEntries; f_FixityFacts_ffSections = sectionEntries })))))))

# 838 "Vunac/Frontend/Cst.vuna"
let rec v_collectLeavesAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then Core.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__151) -> (Core.C_List__x58__x58_ (dtb__151, Core.C_List_Nil))
  | _ -> ((B_dData_dList.v_concatMap (v_collectLeavesAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node))
)))

# 835 "Vunac/Frontend/Cst.vuna"
let v_collectLeaves = (fun (node : t_CstNode) -> ((v_collectLeavesAt v_cstWalkFuel) node))

# 854 "Vunac/Frontend/Cst.vuna"
let rec v_nodeTableAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then Core.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__152) -> Core.C_List_Nil
  | C_CstNode_CstBranch (dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = node }, ((B_dData_dList.v_concatMap (v_nodeTableAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjNodes) node))))
  | _ -> failwith "DT: impossible branch"
)))

# 849 "Vunac/Frontend/Cst.vuna"
let v_nodeTable = (fun (n : t_CstNode) -> ((v_nodeTableAt 1000000) n))

# 865 "Vunac/Frontend/Cst.vuna"
let v_nodeIndex = (fun (tree : t_CstNode) -> (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (v_nodeTable tree)))

# 881 "Vunac/Frontend/Cst.vuna"
let v_emptyIndexAcc = { f_IndexAcc_iaById = Core.C_List_Nil; f_IndexAcc_iaBySpan = Core.C_List_Nil }

# 890 "Vunac/Frontend/Cst.vuna"
let rec v_indexGo = (fun (fuel : int) (node : t_CstNode) (acc : t_IndexAcc) -> (if (fuel <= 0) then acc else (((v_indexStep fuel) node) acc)))
# 893 "Vunac/Frontend/Cst.vuna"
and v_indexStep = (fun (mc0 : int) (mc1 : t_CstNode) (mc2 : t_IndexAcc) -> (match mc1 with
  | C_CstNode_CstBranch (dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> (let hasIdFact = (if ((dtb__162).f_CstSurface_cstParenDepth > 0) then true else (dtb__162).f_CstSurface_cstBacktick) in (let hasSpanFact = (match (dtb__162).f_CstSurface_cstSection with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (dtb__162).f_CstSurface_cstInterpMulti with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (let acc1 = (if hasIdFact then { mc2 with f_IndexAcc_iaById = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__160; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, (mc2).f_IndexAcc_iaById)) } else mc2) in (let acc2 = (if hasSpanFact then { acc1 with f_IndexAcc_iaBySpan = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_spanStartOffset dtb__161); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, (acc1).f_IndexAcc_iaBySpan)) } else acc1) in (((v_indexGoList mc0) ((v_cstChildren C_CstProjection_ProjNodes) mc1)) acc2)))))
  | C_CstNode_CstLeaf (dtb__167) -> mc2
  | _ -> failwith "DT: impossible branch"
))
# 910 "Vunac/Frontend/Cst.vuna"
and v_indexGoList = (fun (mc0 : int) (mc1 : t_CstNode Core.t_List) (mc2 : t_IndexAcc) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (((v_indexGoList mc0) dtb__169) (((v_indexGo (mc0 - 1)) dtb__168) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 884 "Vunac/Frontend/Cst.vuna"
let v_cstIndexOf = (fun (root : t_CstNode) -> (let acc = (((v_indexGo v_cstWalkFuel) root) v_emptyIndexAcc) in { f_CstIndex_ciById = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (acc).f_IndexAcc_iaById); f_CstIndex_ciBySpan = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (acc).f_IndexAcc_iaBySpan) }))

# 920 "Vunac/Frontend/Cst.vuna"
let v_emptyNodeTable = ((((B_dContainer_dHashMap.v_remove B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) v_emptyKey) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_emptyKey; B_dData_dTuple.f_Tuple2_t2_u1 = (C_CstNode_CstBranch (C_CstKind_CstFileKind, v_emptyKey, Base_dLoc.v_spanEmpty, v_emptyCstSurface, B_dData_dMaybe.C_Maybe_Nothing, Core.C_List_Nil)) }, Core.C_List_Nil))))

# 915 "Vunac/Frontend/Cst.vuna"
let v_emptyCstIndex = { f_CstIndex_ciById = v_emptyNodeTable; f_CstIndex_ciBySpan = v_emptyNodeTable }

# 927 "Vunac/Frontend/Cst.vuna"
let v_parenDepthOfIndex = (fun (ix : t_CstIndex) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) nid) (ix).f_CstIndex_ciById) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (let s = (v_nodeSurface dtb__170) in (s).f_CstSurface_cstParenDepth)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 937 "Vunac/Frontend/Cst.vuna"
let v_backtickOfIndex = (fun (ix : t_CstIndex) (nid : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) nid) (ix).f_CstIndex_ciById) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (let s = (v_nodeSurface dtb__171) in (s).f_CstSurface_cstBacktick)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vunac/Frontend/Cst.vuna"
let v_sectionOfIndex = (fun (ix : t_CstIndex) (sp : Base_dLoc.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Base_dLoc.v_spanStartOffset sp)) (ix).f_CstIndex_ciBySpan) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> (let s = (v_nodeSurface dtb__172) in (s).f_CstSurface_cstSection)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 957 "Vunac/Frontend/Cst.vuna"
let v_interpMultiOfIndex = (fun (ix : t_CstIndex) (sp : Base_dLoc.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Base_dLoc.v_spanStartOffset sp)) (ix).f_CstIndex_ciBySpan) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (let s = (v_nodeSurface dtb__173) in (let nd_uscrut5 = (s).f_CstSurface_cstInterpMulti in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (if dtb__174 then true else false)
  | _ -> false
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 972 "Vunac/Frontend/Cst.vuna"
let rec v_renderCstTreeAt = (fun (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then "" else (match node with
  | C_CstNode_CstLeaf (dtb__175) -> (Core.dtp_concatMany (v_renderParts dtb__175))
  | _ -> (Core.dtp_concatMany ((B_dData_dList.v_map (v_renderCstTreeAt (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node)))
)))

# 969 "Vunac/Frontend/Cst.vuna"
let v_renderCstTree = (fun (node : t_CstNode) -> ((v_renderCstTreeAt v_cstWalkFuel) node))

# 992 "Vunac/Frontend/Cst.vuna"
let rec v_anchorRefsAt = (fun (keep : (t_CstKind) -> bool) (fuel : int) (node : t_CstNode) -> (if (fuel <= 0) then Core.C_List_Nil else (match node with
  | C_CstNode_CstLeaf (dtb__176) -> Core.C_List_Nil
  | C_CstNode_CstBranch (dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182) -> ((B_dData_dList.v_append (if (keep dtb__177) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 }, Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_concatMap ((v_anchorRefsAt keep) (fuel - 1))) ((v_cstChildren C_CstProjection_ProjBytes) node)))
  | _ -> failwith "DT: impossible branch"
)))

# 989 "Vunac/Frontend/Cst.vuna"
let v_anchorRefsOfTree = (fun (keep : (t_CstKind) -> bool) (node : t_CstNode) -> (((v_anchorRefsAt keep) v_cstWalkFuel) node))

# 1012 "Vunac/Frontend/Cst.vuna"
let v_sectionOpOf = (fun (mc0 : t_SectionShape) -> (match mc0 with
  | C_SectionShape_SectionRight (dtb__183) -> dtb__183
  | C_SectionShape_SectionLeft (dtb__184) -> dtb__184
  | C_SectionShape_SectionOp (dtb__185) -> dtb__185
  | _ -> failwith "DT: impossible branch"
))

# 1043 "Vunac/Frontend/Cst.vuna"
let v_openFrame = (fun (kind : t_CstKind) (nid : int) (at : int) (first : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (prev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> { f_ParenFrame_pfKind = kind; f_ParenFrame_pfId = nid; f_ParenFrame_pfOpen = at; f_ParenFrame_pfFirst = first; f_ParenFrame_pfPrev = prev; f_ParenFrame_pfKids = 0; f_ParenFrame_pfKidKind = B_dData_dMaybe.C_Maybe_Nothing; f_ParenFrame_pfKidOpen = 0; f_ParenFrame_pfKidEnd = 0; f_ParenFrame_pfKidStructDepth = 0 })

# 1047 "Vunac/Frontend/Cst.vuna"
let v_addKid = (fun (kind : t_CstKind) (open_ : int) (end_ : int) (structD : int) (f : t_ParenFrame) -> { f_ParenFrame_pfKind = (f).f_ParenFrame_pfKind; f_ParenFrame_pfId = (f).f_ParenFrame_pfId; f_ParenFrame_pfOpen = (f).f_ParenFrame_pfOpen; f_ParenFrame_pfFirst = (f).f_ParenFrame_pfFirst; f_ParenFrame_pfPrev = (f).f_ParenFrame_pfPrev; f_ParenFrame_pfKids = ((f).f_ParenFrame_pfKids + 1); f_ParenFrame_pfKidKind = (B_dData_dMaybe.C_Maybe_Just (kind)); f_ParenFrame_pfKidOpen = open_; f_ParenFrame_pfKidEnd = end_; f_ParenFrame_pfKidStructDepth = structD })

# 1067 "Vunac/Frontend/Cst.vuna"
let v_isOpenParen = (fun (mc0 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (match dtb__186 with
  | Frontend_dLexer.C_Tok_TSym (dtb__187) -> (if (dtb__187 = "(") then true else false)
  | _ -> false
)
  | _ -> false
))

# 1071 "Vunac/Frontend/Cst.vuna"
let v_isCloseParen = (fun (mc0 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (match dtb__188 with
  | Frontend_dLexer.C_Tok_TSym (dtb__189) -> (if (dtb__189 = ")") then true else false)
  | _ -> false
)
  | _ -> false
))

# 1053 "Vunac/Frontend/Cst.vuna"
let v_isParenFrame = (fun (endIdx : int) (lastTok : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (f : t_ParenFrame) -> (match (f).f_ParenFrame_pfKind with
  | C_CstKind_CstExprKind -> (if ((f).f_ParenFrame_pfKids = 1) then (let nd_uscrut3 = (f).f_ParenFrame_pfKidKind in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (match dtb__190 with
  | C_CstKind_CstExprKind -> (if (if (if (v_isOpenParen (f).f_ParenFrame_pfFirst) then (v_isCloseParen lastTok) else false) then ((f).f_ParenFrame_pfKidOpen = ((f).f_ParenFrame_pfOpen + 1)) else false) then ((f).f_ParenFrame_pfKidEnd = (endIdx - 1)) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
))

# 1075 "Vunac/Frontend/Cst.vuna"
let v_isExprFrame = (fun (mc0 : t_CstKind) -> (match mc0 with
  | C_CstKind_CstExprKind -> true
  | _ -> false
))

# 1080 "Vunac/Frontend/Cst.vuna"
let v_adjacentParenDepth = (fun (kind : t_CstKind) (prev : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (next : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) -> (if (if (if (v_isExprFrame kind) then (v_isOpenParen prev) else false) then (v_isCloseParen next) else false) then 1 else 0))

# 1085 "Vunac/Frontend/Cst.vuna"
let rec v_consumeParen = (fun (n : int) (last : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (toks : Frontend_dLexer.t_PTok Core.t_List) -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = toks; B_dData_dTuple.f_Tuple2_t2_u1 = last } else (match toks with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = last }
  | Core.C_List__x58__x58_ (dtb__191, dtb__192) -> (((v_consumeParen (n - 1)) (B_dData_dMaybe.C_Maybe_Just ((dtb__191).Frontend_dLexer.f_PTok_ptokTok))) dtb__192)
  | _ -> failwith "DT: impossible branch"
)))

# 1094 "Vunac/Frontend/Cst.vuna"
let v_headTokOf = (fun (mc0 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__193).Frontend_dLexer.f_PTok_ptokTok))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1099 "Vunac/Frontend/Cst.vuna"
let rec v_parenWalk = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_ParenFrame Core.t_List) (mc2 : int) (mc3 : Frontend_dLexer.t_Tok B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dLexer.t_PTok Core.t_List) (mc5 : t_NodeEvent Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__195 with
  | C_NodeEvent_EvClose (dtb__197) -> (let step = (((v_consumeParen (dtb__197 - mc2)) mc3) mc4) in (let live = (B_dData_dTuple_dOps.v_firstOf step) in (let last2 = (B_dData_dTuple_dOps.v_secondOf step) in (match mc1 with
  | Core.C_List_Nil -> ((((((v_parenWalk mc0) Core.C_List_Nil) dtb__197) last2) live) dtb__196)
  | Core.C_List__x58__x58_ (dtb__198, dtb__199) -> (let structD = (if (((v_isParenFrame dtb__197) last2) dtb__198) then ((dtb__198).f_ParenFrame_pfKidStructDepth + 1) else 0) in (let total = (structD + (((v_adjacentParenDepth (dtb__198).f_ParenFrame_pfKind) (dtb__198).f_ParenFrame_pfPrev) (v_headTokOf live))) in (let acc2 = (if (total > 0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__198).f_ParenFrame_pfId; B_dData_dTuple.f_Tuple2_t2_u1 = total }, mc0)) else mc0) in (let outer2 = (match dtb__199 with
  | Core.C_List_Nil -> (Obj.magic Core.C_List_Nil)
  | Core.C_List__x58__x58_ (dtb__200, dtb__201) -> (Core.C_List__x58__x58_ ((((((v_addKid (dtb__198).f_ParenFrame_pfKind) (dtb__198).f_ParenFrame_pfOpen) dtb__197) structD) dtb__200), dtb__201))
  | _ -> failwith "DT: impossible branch"
) in ((((((v_parenWalk acc2) outer2) dtb__197) last2) live) dtb__196)))))
  | _ -> failwith "DT: impossible branch"
))))
  | C_NodeEvent_EvOpen (dtb__202, dtb__203, dtb__204) -> (let step = (((v_consumeParen (dtb__203 - mc2)) mc3) mc4) in (let live = (B_dData_dTuple_dOps.v_firstOf step) in (let last2 = (B_dData_dTuple_dOps.v_secondOf step) in ((((((v_parenWalk mc0) (Core.C_List__x58__x58_ ((((((v_openFrame dtb__202) dtb__204) dtb__203) (v_headTokOf live)) last2), mc1))) dtb__203) last2) live) dtb__196))))
  | C_NodeEvent_EvSem (dtb__205, dtb__206) -> ((((((v_parenWalk mc0) mc1) mc2) mc3) mc4) dtb__196)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vunac/Frontend/Cst.vuna"
let v_parenEntriesOf = (fun (toks : Frontend_dLexer.t_PTok Core.t_List) (events : t_NodeEvent Core.t_List) -> ((((((v_parenWalk Core.C_List_Nil) Core.C_List_Nil) 0) B_dData_dMaybe.C_Maybe_Nothing) toks) events))

# 63 "Vunac/Frontend/Cst.vuna"
let v_triviaKind = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__207; f_Trivia_triviaText = dtb__208; f_Trivia_triviaSpan = dtb__209 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vunac/Frontend/Cst.vuna"
let v_triviaText = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__210; f_Trivia_triviaText = dtb__211; f_Trivia_triviaSpan = dtb__212 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Frontend/Cst.vuna"
let v_triviaSpan = (fun (p : t_Trivia) -> (match p with
  | { f_Trivia_triviaKind = dtb__213; f_Trivia_triviaText = dtb__214; f_Trivia_triviaSpan = dtb__215 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Frontend/Cst.vuna"
let v_cstTag = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__216; f_CstToken_cstText = dtb__217; f_CstToken_cstSpan = dtb__218; f_CstToken_cstLeading = dtb__219 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Frontend/Cst.vuna"
let v_cstText = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__220; f_CstToken_cstText = dtb__221; f_CstToken_cstSpan = dtb__222; f_CstToken_cstLeading = dtb__223 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Frontend/Cst.vuna"
let v_cstSpan = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__224; f_CstToken_cstText = dtb__225; f_CstToken_cstSpan = dtb__226; f_CstToken_cstLeading = dtb__227 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Frontend/Cst.vuna"
let v_cstLeading = (fun (p : t_CstToken) -> (match p with
  | { f_CstToken_cstTag = dtb__228; f_CstToken_cstText = dtb__229; f_CstToken_cstSpan = dtb__230; f_CstToken_cstLeading = dtb__231 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Frontend/Cst.vuna"
let v_lcOff = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__232; f_LineCur_lcLine = dtb__233; f_LineCur_lcCol = dtb__234; f_LineCur_lcOffset = dtb__235 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Frontend/Cst.vuna"
let v_lcLine = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__236; f_LineCur_lcLine = dtb__237; f_LineCur_lcCol = dtb__238; f_LineCur_lcOffset = dtb__239 } -> dtb__237
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vunac/Frontend/Cst.vuna"
let v_lcCol = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__240; f_LineCur_lcLine = dtb__241; f_LineCur_lcCol = dtb__242; f_LineCur_lcOffset = dtb__243 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Frontend/Cst.vuna"
let v_lcOffset = (fun (p : t_LineCur) -> (match p with
  | { f_LineCur_lcOff = dtb__244; f_LineCur_lcLine = dtb__245; f_LineCur_lcCol = dtb__246; f_LineCur_lcOffset = dtb__247 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vunac/Frontend/Cst.vuna"
let v_tcommKind = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__248; f_TrivComment_tcommSpan = dtb__249; f_TrivComment_tcommStart = dtb__250; f_TrivComment_tcommEnd = dtb__251 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vunac/Frontend/Cst.vuna"
let v_tcommSpan = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__252; f_TrivComment_tcommSpan = dtb__253; f_TrivComment_tcommStart = dtb__254; f_TrivComment_tcommEnd = dtb__255 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vunac/Frontend/Cst.vuna"
let v_tcommStart = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__256; f_TrivComment_tcommSpan = dtb__257; f_TrivComment_tcommStart = dtb__258; f_TrivComment_tcommEnd = dtb__259 } -> dtb__258
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vunac/Frontend/Cst.vuna"
let v_tcommEnd = (fun (p : t_TrivComment) -> (match p with
  | { f_TrivComment_tcommKind = dtb__260; f_TrivComment_tcommSpan = dtb__261; f_TrivComment_tcommStart = dtb__262; f_TrivComment_tcommEnd = dtb__263 } -> dtb__263
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vunac/Frontend/Cst.vuna"
let v_cstParenDepth = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__264; f_CstSurface_cstBacktick = dtb__265; f_CstSurface_cstSection = dtb__266; f_CstSurface_cstInterpMulti = dtb__267; f_CstSurface_cstHoleTrees = dtb__268 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vunac/Frontend/Cst.vuna"
let v_cstBacktick = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__269; f_CstSurface_cstBacktick = dtb__270; f_CstSurface_cstSection = dtb__271; f_CstSurface_cstInterpMulti = dtb__272; f_CstSurface_cstHoleTrees = dtb__273 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vunac/Frontend/Cst.vuna"
let v_cstSection = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__274; f_CstSurface_cstBacktick = dtb__275; f_CstSurface_cstSection = dtb__276; f_CstSurface_cstInterpMulti = dtb__277; f_CstSurface_cstHoleTrees = dtb__278 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vunac/Frontend/Cst.vuna"
let v_cstInterpMulti = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__279; f_CstSurface_cstBacktick = dtb__280; f_CstSurface_cstSection = dtb__281; f_CstSurface_cstInterpMulti = dtb__282; f_CstSurface_cstHoleTrees = dtb__283 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vunac/Frontend/Cst.vuna"
let v_cstHoleTrees = (fun (p : t_CstSurface) -> (match p with
  | { f_CstSurface_cstParenDepth = dtb__284; f_CstSurface_cstBacktick = dtb__285; f_CstSurface_cstSection = dtb__286; f_CstSurface_cstInterpMulti = dtb__287; f_CstSurface_cstHoleTrees = dtb__288 } -> dtb__288
  | _ -> failwith "DT: impossible branch"
))

# 541 "Vunac/Frontend/Cst.vuna"
let v_nfKind = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__289; f_NestFrame_nfId = dtb__290; f_NestFrame_nfStart = dtb__291; f_NestFrame_nfKids = dtb__292; f_NestFrame_nfSem = dtb__293 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vunac/Frontend/Cst.vuna"
let v_nfId = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__294; f_NestFrame_nfId = dtb__295; f_NestFrame_nfStart = dtb__296; f_NestFrame_nfKids = dtb__297; f_NestFrame_nfSem = dtb__298 } -> dtb__295
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vunac/Frontend/Cst.vuna"
let v_nfStart = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__299; f_NestFrame_nfId = dtb__300; f_NestFrame_nfStart = dtb__301; f_NestFrame_nfKids = dtb__302; f_NestFrame_nfSem = dtb__303 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vunac/Frontend/Cst.vuna"
let v_nfKids = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__304; f_NestFrame_nfId = dtb__305; f_NestFrame_nfStart = dtb__306; f_NestFrame_nfKids = dtb__307; f_NestFrame_nfSem = dtb__308 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vunac/Frontend/Cst.vuna"
let v_nfSem = (fun (p : t_NestFrame) -> (match p with
  | { f_NestFrame_nfKind = dtb__309; f_NestFrame_nfId = dtb__310; f_NestFrame_nfStart = dtb__311; f_NestFrame_nfKids = dtb__312; f_NestFrame_nfSem = dtb__313 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vunac/Frontend/Cst.vuna"
let v_ffParens = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__314; f_FixityFacts_ffBackticks = dtb__315; f_FixityFacts_ffSections = dtb__316 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vunac/Frontend/Cst.vuna"
let v_ffBackticks = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__317; f_FixityFacts_ffBackticks = dtb__318; f_FixityFacts_ffSections = dtb__319 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vunac/Frontend/Cst.vuna"
let v_ffSections = (fun (p : t_FixityFacts) -> (match p with
  | { f_FixityFacts_ffParens = dtb__320; f_FixityFacts_ffBackticks = dtb__321; f_FixityFacts_ffSections = dtb__322 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vunac/Frontend/Cst.vuna"
let v_feParens = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__323; f_FactEntries_feBackticks = dtb__324; f_FactEntries_feSections = dtb__325 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 787 "Vunac/Frontend/Cst.vuna"
let v_feBackticks = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__326; f_FactEntries_feBackticks = dtb__327; f_FactEntries_feSections = dtb__328 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vunac/Frontend/Cst.vuna"
let v_feSections = (fun (p : t_FactEntries) -> (match p with
  | { f_FactEntries_feParens = dtb__329; f_FactEntries_feBackticks = dtb__330; f_FactEntries_feSections = dtb__331 } -> dtb__331
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vunac/Frontend/Cst.vuna"
let v_ciById = (fun (p : t_CstIndex) -> (match p with
  | { f_CstIndex_ciById = dtb__332; f_CstIndex_ciBySpan = dtb__333 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 874 "Vunac/Frontend/Cst.vuna"
let v_ciBySpan = (fun (p : t_CstIndex) -> (match p with
  | { f_CstIndex_ciById = dtb__334; f_CstIndex_ciBySpan = dtb__335 } -> dtb__335
  | _ -> failwith "DT: impossible branch"
))

# 877 "Vunac/Frontend/Cst.vuna"
let v_iaById = (fun (p : t_IndexAcc) -> (match p with
  | { f_IndexAcc_iaById = dtb__336; f_IndexAcc_iaBySpan = dtb__337 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 878 "Vunac/Frontend/Cst.vuna"
let v_iaBySpan = (fun (p : t_IndexAcc) -> (match p with
  | { f_IndexAcc_iaById = dtb__338; f_IndexAcc_iaBySpan = dtb__339 } -> dtb__339
  | _ -> failwith "DT: impossible branch"
))

# 1031 "Vunac/Frontend/Cst.vuna"
let v_pfKind = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__340; f_ParenFrame_pfId = dtb__341; f_ParenFrame_pfOpen = dtb__342; f_ParenFrame_pfFirst = dtb__343; f_ParenFrame_pfPrev = dtb__344; f_ParenFrame_pfKids = dtb__345; f_ParenFrame_pfKidKind = dtb__346; f_ParenFrame_pfKidOpen = dtb__347; f_ParenFrame_pfKidEnd = dtb__348; f_ParenFrame_pfKidStructDepth = dtb__349 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vunac/Frontend/Cst.vuna"
let v_pfId = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__350; f_ParenFrame_pfId = dtb__351; f_ParenFrame_pfOpen = dtb__352; f_ParenFrame_pfFirst = dtb__353; f_ParenFrame_pfPrev = dtb__354; f_ParenFrame_pfKids = dtb__355; f_ParenFrame_pfKidKind = dtb__356; f_ParenFrame_pfKidOpen = dtb__357; f_ParenFrame_pfKidEnd = dtb__358; f_ParenFrame_pfKidStructDepth = dtb__359 } -> dtb__351
  | _ -> failwith "DT: impossible branch"
))

# 1033 "Vunac/Frontend/Cst.vuna"
let v_pfOpen = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__360; f_ParenFrame_pfId = dtb__361; f_ParenFrame_pfOpen = dtb__362; f_ParenFrame_pfFirst = dtb__363; f_ParenFrame_pfPrev = dtb__364; f_ParenFrame_pfKids = dtb__365; f_ParenFrame_pfKidKind = dtb__366; f_ParenFrame_pfKidOpen = dtb__367; f_ParenFrame_pfKidEnd = dtb__368; f_ParenFrame_pfKidStructDepth = dtb__369 } -> dtb__362
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vunac/Frontend/Cst.vuna"
let v_pfFirst = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__370; f_ParenFrame_pfId = dtb__371; f_ParenFrame_pfOpen = dtb__372; f_ParenFrame_pfFirst = dtb__373; f_ParenFrame_pfPrev = dtb__374; f_ParenFrame_pfKids = dtb__375; f_ParenFrame_pfKidKind = dtb__376; f_ParenFrame_pfKidOpen = dtb__377; f_ParenFrame_pfKidEnd = dtb__378; f_ParenFrame_pfKidStructDepth = dtb__379 } -> dtb__373
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vunac/Frontend/Cst.vuna"
let v_pfPrev = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__380; f_ParenFrame_pfId = dtb__381; f_ParenFrame_pfOpen = dtb__382; f_ParenFrame_pfFirst = dtb__383; f_ParenFrame_pfPrev = dtb__384; f_ParenFrame_pfKids = dtb__385; f_ParenFrame_pfKidKind = dtb__386; f_ParenFrame_pfKidOpen = dtb__387; f_ParenFrame_pfKidEnd = dtb__388; f_ParenFrame_pfKidStructDepth = dtb__389 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vunac/Frontend/Cst.vuna"
let v_pfKids = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__390; f_ParenFrame_pfId = dtb__391; f_ParenFrame_pfOpen = dtb__392; f_ParenFrame_pfFirst = dtb__393; f_ParenFrame_pfPrev = dtb__394; f_ParenFrame_pfKids = dtb__395; f_ParenFrame_pfKidKind = dtb__396; f_ParenFrame_pfKidOpen = dtb__397; f_ParenFrame_pfKidEnd = dtb__398; f_ParenFrame_pfKidStructDepth = dtb__399 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vunac/Frontend/Cst.vuna"
let v_pfKidKind = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__400; f_ParenFrame_pfId = dtb__401; f_ParenFrame_pfOpen = dtb__402; f_ParenFrame_pfFirst = dtb__403; f_ParenFrame_pfPrev = dtb__404; f_ParenFrame_pfKids = dtb__405; f_ParenFrame_pfKidKind = dtb__406; f_ParenFrame_pfKidOpen = dtb__407; f_ParenFrame_pfKidEnd = dtb__408; f_ParenFrame_pfKidStructDepth = dtb__409 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vunac/Frontend/Cst.vuna"
let v_pfKidOpen = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__410; f_ParenFrame_pfId = dtb__411; f_ParenFrame_pfOpen = dtb__412; f_ParenFrame_pfFirst = dtb__413; f_ParenFrame_pfPrev = dtb__414; f_ParenFrame_pfKids = dtb__415; f_ParenFrame_pfKidKind = dtb__416; f_ParenFrame_pfKidOpen = dtb__417; f_ParenFrame_pfKidEnd = dtb__418; f_ParenFrame_pfKidStructDepth = dtb__419 } -> dtb__417
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vunac/Frontend/Cst.vuna"
let v_pfKidEnd = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__420; f_ParenFrame_pfId = dtb__421; f_ParenFrame_pfOpen = dtb__422; f_ParenFrame_pfFirst = dtb__423; f_ParenFrame_pfPrev = dtb__424; f_ParenFrame_pfKids = dtb__425; f_ParenFrame_pfKidKind = dtb__426; f_ParenFrame_pfKidOpen = dtb__427; f_ParenFrame_pfKidEnd = dtb__428; f_ParenFrame_pfKidStructDepth = dtb__429 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vunac/Frontend/Cst.vuna"
let v_pfKidStructDepth = (fun (p : t_ParenFrame) -> (match p with
  | { f_ParenFrame_pfKind = dtb__430; f_ParenFrame_pfId = dtb__431; f_ParenFrame_pfOpen = dtb__432; f_ParenFrame_pfFirst = dtb__433; f_ParenFrame_pfPrev = dtb__434; f_ParenFrame_pfKids = dtb__435; f_ParenFrame_pfKidKind = dtb__436; f_ParenFrame_pfKidOpen = dtb__437; f_ParenFrame_pfKidEnd = dtb__438; f_ParenFrame_pfKidStructDepth = dtb__439 } -> dtb__439
  | _ -> failwith "DT: impossible branch"
))
