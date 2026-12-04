open Vuna_runtime
type t_ParsedSource = { f_ParsedSource_parsedFile : Frontend_dAst.t_SourceFile; f_ParsedSource_parsedComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedSource_parsedRawToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedSource_parsedCst : Frontend_dCst.t_CstNode; f_ParsedSource_parsedToks : Frontend_dCst.t_CstToken B_dData_dList.t_List }
and t_ParsedCore = { f_ParsedCore_pcSource : Frontend_dAst.t_SourceFile; f_ParsedCore_pcComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedCore_pcToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedCore_pcFin : Frontend_dParser_dSupport.t_PState }
and t_DeclAcc = { f_DeclAcc_declAccFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_DeclAcc_declAccDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DeclAcc_declAccExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List; f_DeclAcc_declAccOpacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List }
and t_ParsedDecl = { f_ParsedDecl_parsedFixity : Frontend_dAst.t_FixityDecl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedDecl : Frontend_dAst.t_Decl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedExport : Frontend_dAst.t_ExportSpec B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedOpacity : Frontend_dAst.t_OpacitySpec B_dData_dMaybe.t_Maybe }
and t_DeclStart = { f_DeclStart_declStartId : int; f_DeclStart_declStartPos : Base_dSource.t_Pos }
and t_SourceHeader = { f_SourceHeader_shModDecl : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe; f_SourceHeader_shImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_SourceHeader_shReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List }
and t_DeclBlock = { f_DeclBlock_dbOpen : string B_dData_dMaybe.t_Maybe; f_DeclBlock_dbClauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DeclBlock_dbFirst : (string, Base_dSource.t_Span) B_dContainer_dHashMap.t_HashMap; f_DeclBlock_dbResume : bool }
and t_ClassHead = { f_ClassHead_classHeadName : string; f_ClassHead_classHeadParams : Frontend_dAst.t_ClassParam B_dData_dList.t_List; f_ClassHead_classHeadSupers : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_BindingItem = C_BindingItem_BISig of (string) * (Frontend_dAst.t_Expr) * (Frontend_dAst.t_NodeRef) | C_BindingItem_BIBind of (Frontend_dAst.t_Binding)
and t_HandleOp = C_HandleOp_HandleOp of (string) * (Frontend_dAst.t_Pat B_dData_dList.t_List) * (Frontend_dAst.t_NodeRef) * (Frontend_dAst.t_NodeRef) * (string) * (Frontend_dAst.t_Expr)
and t_HandleBlock = C_HandleBlock_HandleBlock of ((string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (t_HandleOp B_dData_dList.t_List)

# 22 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ps0 = (fun (st : Frontend_dParser_dSupport.t_PState) (e : Base_dDiagnostics_dFrontend.t_PsDiag) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dParser_dSupport.v_tokSpan st)) e))

# 25 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ps1 = (fun (st : Frontend_dParser_dSupport.t_PState) (e : Base_dDiagnostics_dFrontend.t_PsDiag) (a0 : string) -> (((Base_dDiagnostics_dFrontend.v_psErr1At (Frontend_dParser_dSupport.v_tokSpan st)) e) a0))

# 30 "Vuna/Compiler/Frontend/Parser.vuna"
let v_psDiagAt = (fun (st : Frontend_dParser_dSupport.t_PState) (e : Base_dDiagnostics_dFrontend.t_PsDiag) (args : string B_dData_dVec.t_Vec) -> ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dParser_dSupport.v_tokSpan st))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg e) args)))

# 35 "Vuna/Compiler/Frontend/Parser.vuna"
let v_endOfInputDiag = (fun (st : Frontend_dParser_dSupport.t_PState) -> (((v_psDiagAt st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfInput) B_dData_dVec.C_Vec_Nil))

# 48 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_dottedIdentRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) ".") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (seg : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_dottedIdentRest (fuel - 1)) st2) (String.concat "" [acc; "."; seg])))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 41 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectDottedIdent = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__0; Frontend_dLexer.f_PTok_ptokPos = dtb__1 } -> (match dtb__0 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__2) -> (((v_dottedIdentRest (Frontend_dParser_dSupport.v_stateFuel st)) (Frontend_dParser_dSupport.v_advance st)) dtb__2)
  | _ -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dParser_dSupport.v_tokSpan st)) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 158 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclAcc = { f_DeclAcc_declAccFixities = B_dData_dList.C_List_Nil; f_DeclAcc_declAccDecls = B_dData_dList.C_List_Nil; f_DeclAcc_declAccExports = B_dData_dList.C_List_Nil; f_DeclAcc_declAccOpacity = B_dData_dList.C_List_Nil }

# 173 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declRefAt = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) (end_ : Frontend_dParser_dSupport.t_PState) -> { Frontend_dAst.f_NodeRef_nodeRefId = (ds).f_DeclStart_declStartId; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) end_) })

# 180 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semModHead = (fun (mc0 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemModHead (dtb__3))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semImport = (fun (i : Frontend_dAst.t_Import) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemImport (i)))))

# 187 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semReexportImport = (fun (p : (Frontend_dAst.t_Import, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemReexportImport ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_secondOf p))))))

# 190 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExportNamespace = (fun (item : Frontend_dAst.t_ExportItem) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExportNamespace (item)))))

# 193 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExportItem = (fun (item : Frontend_dAst.t_ExportItem) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExportItem (item)))))

# 196 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semFixity = (fun (f : Frontend_dAst.t_FixityDecl) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemFixity (f)))))

# 199 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semDecl = (fun (d : Frontend_dAst.t_Decl) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDecl (d, B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing)))))

# 202 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semParsedDecl = (fun (mc0 : t_ParsedDecl) -> (match mc0 with
  | { f_ParsedDecl_parsedFixity = dtb__4; f_ParsedDecl_parsedDecl = dtb__5; f_ParsedDecl_parsedExport = dtb__6; f_ParsedDecl_parsedOpacity = dtb__7 } -> (match dtb__5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDecl (dtb__8, dtb__6, dtb__7))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semCtor = (fun (c : Frontend_dAst.t_Ctor) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemCtor (c)))))

# 209 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semField = (fun (f : Frontend_dAst.t_Field) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemField (f)))))

# 212 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMethod = (fun (m : Frontend_dAst.t_ClassMethod) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMethod (m)))))

# 215 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semBindingItem = (fun (mc0 : t_BindingItem) -> (match mc0 with
  | C_BindingItem_BIBind (dtb__9) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemBinding (dtb__9))))
  | C_BindingItem_BISig (dtb__10, dtb__11, dtb__12) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemBindingSig (dtb__10, dtb__11, dtb__12))))
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semAlt = (fun (a : Frontend_dAst.t_Alt) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemAlt (a)))))

# 222 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExpr = (fun (e : Frontend_dAst.t_Expr) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExpr (e)))))

# 225 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semPat = (fun (p : Frontend_dAst.t_Pat) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemPat (p)))))

# 228 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semDoStmt = (fun (s : Frontend_dAst.t_DoStmt) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDoStmt (s)))))

# 237 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroNamed = (fun (arity : int) (n : string) -> (match (Frontend_dReserved.v_macroNameOf n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMacro (dtb__13, arity))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroAtom = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__14, dtb__15, dtb__16) -> (match dtb__14 with
  | Frontend_dAst.C_Expr_EVar (dtb__17, dtb__18) -> ((v_semMacroNamed (B_dData_dList.v_length dtb__15)) dtb__17)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__19, dtb__20) -> ((v_semMacroNamed 0) dtb__19)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 244 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleRet = (fun (_u : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) -> B_dData_dMaybe.C_Maybe_Nothing)

# 276 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerBudget = 4096

# 423 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportItemOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportMembers) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__21) -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, dtb__21, mc2))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, B_dData_dList.C_List_Nil, mc2))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (mc0, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespaceBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "module")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st2)) (fun (name : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st3) "as") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "as")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st4)) (fun (alias : string) (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, (B_dData_dMaybe.C_Maybe_Just (alias)), { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st5) })); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, B_dData_dMaybe.C_Maybe_Nothing, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))

# 442 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespace = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semExportNamespace) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseExportNamespaceBody st0))))

# 473 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reexportPrefix = (fun (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> (imp).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Frontend/Parser.vuna"
let v_qualifyExportItem = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__23, dtb__24, dtb__25) -> (Frontend_dAst.C_ExportItem_XNamespace (dtb__23, dtb__24, dtb__25))
  | Frontend_dAst.C_ExportItem_XModule (dtb__26, dtb__27) -> (Frontend_dAst.C_ExportItem_XModule (dtb__26, dtb__27))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__28, dtb__29, dtb__30) -> (Frontend_dAst.C_ExportItem_XTypeSome ((String.concat "" [mc0; "."; dtb__28]), dtb__29, dtb__30))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__31, dtb__32) -> (Frontend_dAst.C_ExportItem_XTypeAll ((String.concat "" [mc0; "."; dtb__31]), dtb__32))
  | Frontend_dAst.C_ExportItem_XBare (dtb__33, dtb__34) -> (Frontend_dAst.C_ExportItem_XBare ((String.concat "" [mc0; "."; dtb__33]), dtb__34))
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAlias = (fun (start : Base_dSource.t_Pos) (nid : int) (st : Frontend_dParser_dSupport.t_PState) (isQualified : bool) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "as") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "as")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st2)) (fun (alias : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = (B_dData_dMaybe.C_Maybe_Just (alias)); Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) start) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) start) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 454 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAfterKeyword = (fun (start : Base_dSource.t_Pos) (nid : int) (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "qualified") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "qualified")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseImportAlias start) nid) st1) true))) else ((((v_parseImportAlias start) nid) st) false)))

# 489 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpecBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "import")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseImportAfterKeyword (Frontend_dParser_dSupport.v_peekPos st)) (st).Frontend_dParser_dSupport.f_PState_openNodeId) st1))))

# 486 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpec = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semImport) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseImportSpecBody st0))))

# 551 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclBlock = { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_DeclBlock_dbResume = false }

# 555 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbMarkResume = (fun (b : t_DeclBlock) -> { b with f_DeclBlock_dbResume = true })

# 558 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClose = (fun (b : t_DeclBlock) -> { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 562 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpenAt = (fun (n : string) (sp : Base_dSource.t_Span) (b : t_DeclBlock) -> (let first2 = (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) then (b).f_DeclBlock_dbFirst else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) sp) (b).f_DeclBlock_dbFirst)) in { f_DeclBlock_dbOpen = (B_dData_dMaybe.C_Maybe_Just (n)); f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = first2; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume }))

# 568 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbAddClause = (fun (b : t_DeclBlock) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> { f_DeclBlock_dbOpen = (b).f_DeclBlock_dbOpen; f_DeclBlock_dbClauses = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = pats; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (b).f_DeclBlock_dbClauses)); f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 571 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyNullary = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match dtb__35 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__37; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 } -> (match dtb__37 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_anyNullary dtb__36)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_findShadow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (if ((Frontend_dAst.v_clauseSubsumedBy dtb__41) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__42)) else ((v_findShadow dtb__40) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shadowDiag = (fun (n : string) (sp : Base_dSource.t_Span) (firstSp : Base_dSource.t_Span) -> ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiag.f_Label_labelText = "an earlier clause already matches these values"; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelSecondary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_ClauseShadowed (n))) (B_dData_dVec.C_Vec__x58__x58_ (n, B_dData_dVec.C_Vec_Nil))))))

# 582 "Vuna/Compiler/Frontend/Parser.vuna"
let v_clauseVerdict = (fun (mc0 : t_DeclBlock) (mc1 : string) (mc2 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (if (v_anyNullary (mc0).f_DeclBlock_dbClauses) then (B_dData_dMaybe.C_Maybe_Just (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (mc3)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_DefinitionDuplicate (mc1))) (B_dData_dVec.C_Vec__x58__x58_ (mc1, B_dData_dVec.C_Vec_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (match ((v_findShadow (mc0).f_DeclBlock_dbClauses) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dMaybe.C_Maybe_Just ((((v_shadowDiag mc1) mc3) dtb__43)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
))

# 605 "Vuna/Compiler/Frontend/Parser.vuna"
let v_notAdjacentDiag = (fun (n : string) (sp : Base_dSource.t_Span) (firstSp : Base_dSource.t_Span) -> ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiag.f_Label_labelText = "the definition starts here"; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelSecondary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_ClauseNotAdjacent (n))) (B_dData_dVec.C_Vec__x58__x58_ (n, B_dData_dVec.C_Vec_Nil))))))

# 599 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reopenDiag = (fun (b : t_DeclBlock) (n : string) (sp : Base_dSource.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (B_dData_dMaybe.C_Maybe_Just ((((v_notAdjacentDiag n) sp) dtb__44)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockFun = (fun (b : t_DeclBlock) (n : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (if (dtb__45 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_clauseVerdict b) n) pats) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbAddClause b) pats) sp) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) }
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockSig = (fun (b : t_DeclBlock) (n : string) (sp : Base_dSource.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (if (dtb__46 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = b } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) b) }
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStepRaw = (fun (mc0 : t_DeclBlock) (mc1 : t_ParsedDecl) -> (match mc1 with
  | { f_ParsedDecl_parsedFixity = dtb__47; f_ParsedDecl_parsedDecl = dtb__48; f_ParsedDecl_parsedExport = dtb__49; f_ParsedDecl_parsedOpacity = dtb__50 } -> (match dtb__47 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__48 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (match dtb__53 with
  | Frontend_dAst.C_Decl_DSig (dtb__54, dtb__55, dtb__56, dtb__57) -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_blockSig mc0) dtb__54) (Frontend_dAst.v_nodeRefSpan dtb__57))
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DFun (dtb__60, dtb__61, dtb__62, dtb__63) -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_blockFun mc0) dtb__60) dtb__61) (Frontend_dAst.v_nodeRefSpan dtb__63))
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStep = (fun (b : t_DeclBlock) (pd : t_ParsedDecl) -> (match ((v_blockStepRaw b) pd) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (b).f_DeclBlock_dbResume then B_dData_dMaybe.C_Maybe_Nothing else dtb__69); B_dData_dTuple.f_Tuple2_t2_u1 = { dtb__70 with f_DeclBlock_dbResume = false } }
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declColumnDiag = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let col = (string_of_int blockCol) in (((v_psDiagAt st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedDeclAtColumn (col))) (B_dData_dVec.C_Vec__x58__x58_ (col, B_dData_dVec.C_Vec_Nil)))))

# 707 "Vuna/Compiler/Frontend/Parser.vuna"
let v_addParsedDecl = (fun (mc0 : t_ParsedDecl) (mc1 : t_DeclAcc) -> (match mc0 with
  | { f_ParsedDecl_parsedFixity = dtb__71; f_ParsedDecl_parsedDecl = dtb__72; f_ParsedDecl_parsedExport = dtb__73; f_ParsedDecl_parsedOpacity = dtb__74 } -> (match mc1 with
  | { f_DeclAcc_declAccFixities = dtb__75; f_DeclAcc_declAccDecls = dtb__76; f_DeclAcc_declAccExports = dtb__77; f_DeclAcc_declAccOpacity = dtb__78 } -> (let fixities2 = (match dtb__71 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__75))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__75
  | _ -> failwith "DT: impossible branch"
) in (let decls2 = (match dtb__72 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__76))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__76
  | _ -> failwith "DT: impossible branch"
) in (let exports2 = (match dtb__73 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__77))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__77
  | _ -> failwith "DT: impossible branch"
) in (let opacity2 = (match dtb__74 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__78))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__78
  | _ -> failwith "DT: impossible branch"
) in { f_DeclAcc_declAccFixities = fixities2; f_DeclAcc_declAccDecls = decls2; f_DeclAcc_declAccExports = exports2; f_DeclAcc_declAccOpacity = opacity2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reverseDeclAcc = (fun (mc0 : t_DeclAcc) -> (match mc0 with
  | { f_DeclAcc_declAccFixities = dtb__83; f_DeclAcc_declAccDecls = dtb__84; f_DeclAcc_declAccExports = dtb__85; f_DeclAcc_declAccOpacity = dtb__86 } -> { f_DeclAcc_declAccFixities = (B_dData_dList.v_reverse dtb__83); f_DeclAcc_declAccDecls = (B_dData_dList.v_reverse dtb__84); f_DeclAcc_declAccExports = (B_dData_dList.v_reverse dtb__85); f_DeclAcc_declAccOpacity = (B_dData_dList.v_reverse dtb__86) }
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Frontend/Parser.vuna"
let v_closesBracket = (fun (mc0 : Frontend_dLexer.t_Tok) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__87) -> (if (dtb__87 = ")") then true else (if (dtb__87 = "]") then true else (if (dtb__87 = "}") then true else false)))
  | _ -> false
))

# 758 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartsAt = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) (mc2 : int) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__88; Frontend_dLexer.f_PTok_ptokPos = dtb__89 } -> (if (if (mc0 = 0) then ((Base_dSource.v_posCol dtb__89) = mc2) else false) then (B_dData_dBool.v_not (v_closesBracket dtb__88)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declDepthAfter = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__90; Frontend_dLexer.f_PTok_ptokPos = dtb__91 } -> (match ((Frontend_dParser_dSupport.v_tokBracketStep dtb__90) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> dtb__92
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_skipToDeclLine = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (if (((v_declStartsAt mc2) dtb__93) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94)) else (((v_skipToDeclLine dtb__94) mc1) ((v_declDepthAfter mc2) dtb__93)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vuna/Compiler/Frontend/Parser.vuna"
let v_skipPastDeclStart = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (((v_skipToDeclLine dtb__96) mc1) 0)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Frontend/Parser.vuna"
let v_recoverDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let rest = ((v_skipPastDeclStart (st).Frontend_dParser_dSupport.f_PState_toksOf) blockCol) in (let skipped = (bi_natSub (B_dData_dList.v_length (st).Frontend_dParser_dSupport.f_PState_toksOf) (B_dData_dList.v_length rest)) in { st with Frontend_dParser_dSupport.f_PState_toksOf = rest; Frontend_dParser_dSupport.f_PState_toksLeft = (B_dData_dList.v_length rest); Frontend_dParser_dSupport.f_PState_tokIndex = ((st).Frontend_dParser_dSupport.f_PState_tokIndex + skipped) })))

# 808 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportMarkerFollows = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__97; Frontend_dLexer.f_PTok_ptokPos = dtb__98 } -> (match dtb__97 with
  | Frontend_dLexer.C_Tok_TKw (dtb__99) -> (if (dtb__99 = "data") then true else (if (dtb__99 = "newtype") then true else (if (dtb__99 = "record") then true else (if (dtb__99 = "class") then true else (if (dtb__99 = "axiom") then true else (if (dtb__99 = "extern") then true else (if (dtb__99 = "linear") then true else (if (dtb__99 = "opaque") then true else (if (dtb__99 = "transparent") then true else (if (dtb__99 = "import") then true else false))))))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__100) -> (if (dtb__100 = ":") then false else true)
  | Frontend_dLexer.C_Tok_TIdent (dtb__101) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 802 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__102; Frontend_dLexer.f_PTok_ptokPos = dtb__103 } -> (match dtb__102 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__104) -> (if (dtb__104 = "export") then (v_exportMarkerFollows (Frontend_dParser_dSupport.v_advance st)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 827 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__105; Frontend_dLexer.f_PTok_ptokPos = dtb__106 } -> (match dtb__105 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__107) -> (if (dtb__107 = "abstract") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__108) -> (if (dtb__108 = "opaque") then true else (if (dtb__108 = "transparent") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 887 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityGiven = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 891 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacitySpecOf = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (mc1 : string) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = mc1; Frontend_dAst.f_OpacitySpec_opacityKind = dtb__110; Frontend_dAst.f_OpacitySpec_opacitySpan = mc2 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1081 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_classSupersFollowGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__111 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__113; Frontend_dLexer.f_PTok_ptokPos = dtb__114 } -> (let nd_uscrut7 = dtb__113 in (match nd_uscrut7 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__115) -> ((v_classSupersFollowGo mc0) dtb__112)
  | Frontend_dLexer.C_Tok_TEof -> ((v_classSupersFollowGo mc0) dtb__112)
  | Frontend_dLexer.C_Tok_TSym (dtb__116) -> (if (dtb__116 = "=>") then (mc0 = 0) else (if (dtb__116 = "(") then ((v_classSupersFollowGo (mc0 + 1)) dtb__112) else (if (dtb__116 = ")") then ((v_classSupersFollowGo (if (mc0 > 0) then (mc0 - 1) else 0)) dtb__112) else ((v_classSupersFollowGo mc0) dtb__112))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__117, dtb__118, dtb__119) -> ((v_classSupersFollowGo mc0) dtb__112)
  | Frontend_dLexer.C_Tok_TStr (dtb__120) -> ((v_classSupersFollowGo mc0) dtb__112)
  | Frontend_dLexer.C_Tok_TInt (dtb__121) -> ((v_classSupersFollowGo mc0) dtb__112)
  | Frontend_dLexer.C_Tok_TKw (dtb__122) -> (if (dtb__122 = "where") then false else ((v_classSupersFollowGo mc0) dtb__112))
  | Frontend_dLexer.C_Tok_TIdent (dtb__123) -> ((v_classSupersFollowGo mc0) dtb__112)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classSupersFollow = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((v_classSupersFollowGo 0) (st).Frontend_dParser_dSupport.f_PState_toksOf))

# 1124 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parenIsMemberList = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok (Frontend_dParser_dSupport.v_advance st)) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__124; Frontend_dLexer.f_PTok_ptokPos = dtb__125 } -> (match dtb__124 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__126) -> (let nd_uscrut5 = (Frontend_dParser_dSupport.v_peekTok (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st))) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__127; Frontend_dLexer.f_PTok_ptokPos = dtb__128 } -> (match dtb__127 with
  | Frontend_dLexer.C_Tok_TSym (dtb__129) -> (if (dtb__129 = ",") then true else (if (dtb__129 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dLexer.C_Tok_TSym (dtb__130) -> (if (dtb__130 = "..") then true else (if (dtb__130 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1157 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectDeclName = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__131; Frontend_dLexer.f_PTok_ptokPos = dtb__132 } -> (match dtb__131 with
  | Frontend_dLexer.C_Tok_TSym (dtb__133) -> (if (dtb__133 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match dtb__134 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__135; Frontend_dLexer.f_PTok_ptokPos = dtb__136 } -> (match dtb__135 with
  | Frontend_dLexer.C_Tok_TSym (dtb__137) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__137) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (let nd_uscrut11 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match dtb__138 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__139; Frontend_dLexer.f_PTok_ptokPos = dtb__140 } -> (match dtb__139 with
  | Frontend_dLexer.C_Tok_TSym (dtb__141) -> (if (dtb__141 = ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__137; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st))) })) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator"))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__133) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__142) -> (v_expectDottedIdent st)
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 414 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMemberNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseMemberNames (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 408 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else (if ((Frontend_dParser_dSupport.v_atSym st1) "..") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "..")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMAll; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCommon.v_step ((v_parseMemberNames (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportMembers_EMOnly (names)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 388 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItem = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__143; Frontend_dLexer.f_PTok_ptokPos = dtb__144 } -> (match dtb__143 with
  | Frontend_dLexer.C_Tok_TSym (dtb__145) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__145) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (dtb__145, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__146) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "(") then ((Base_dCommon.v_step (v_parseExportMembers st1)) (fun (members : Frontend_dAst.t_ExportMembers) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_exportItemOf name) members) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TKw (dtb__147) -> (if (dtb__147 = "module") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XModule (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem)
)
  | _ -> failwith "DT: impossible branch"
)))

# 379 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItemAt = (fun (mc0 : bool) (mc1 : Frontend_dParser_dSupport.t_PState) -> (if mc0 then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExportItemKind) v_semExportItem) mc1) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseExportItem st0)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExportItemRef { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf mc1) st1) }) item); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))) else (v_parseExportItem mc1)))

# 370 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseExportItemsFrom = (fun (anchored : bool) (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExportItemAt anchored) st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parseExportItemsFrom anchored) (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 364 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItems = (fun (anchored : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else (((v_parseExportItemsFrom anchored) (Frontend_dParser_dSupport.v_stateFuel st1)) st1)))))

# 353 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "module") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) "(") then ((Base_dCommon.v_step ((v_parseExportItems true) st2)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = true; Frontend_dAst.f_ModDecl_modDeclExportItems = items; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = false; Frontend_dAst.f_ModDecl_modDeclExportItems = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 346 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "module") then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstModHeadKind) v_semModHead) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseModDeclBody st0))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 463 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseReexportTail = (fun (imp : Frontend_dAst.t_Import) (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "(") then ((Base_dCommon.v_step ((v_parseExportItems false) st)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map (v_qualifyExportItem (v_reexportPrefix imp))) items) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 434 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImportBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "import") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "import")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseImportAfterKeyword (Frontend_dParser_dSupport.v_peekPos st)) (st).Frontend_dParser_dSupport.f_PState_openNodeId) st2)) (fun (imp : Frontend_dAst.t_Import) (st3 : Frontend_dParser_dSupport.t_PState) -> ((v_parseReexportTail imp) st3))))) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))))

# 430 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImport = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semReexportImport) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseExportImportBody st0))))

# 1136 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOptionalMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "(") then (v_parseExportMembers st) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1119 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExportMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> (v_parseOptionalMembers st))

# 1178 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectFixityLevel = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__148; Frontend_dLexer.f_PTok_ptokPos = dtb__149 } -> (match dtb__148 with
  | Frontend_dLexer.C_Tok_TInt (dtb__150) -> (if (if (dtb__150 >= 0) then (dtb__150 <= 9) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_FixityLevelRange))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedFixityLevel)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1186 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectOpName = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__151; Frontend_dLexer.f_PTok_ptokPos = dtb__152 } -> (match dtb__151 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__153) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isReservedValueName name) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TSym (dtb__154) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__154) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)))

# 1149 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (_ublockCol : int) (assoc : int) (kwPos : Base_dSource.t_Pos) (nid : int) -> ((Base_dCommon.v_step (v_expectFixityLevel (Frontend_dParser_dSupport.v_advance st))) (fun (level : int) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectOpName st1)) (fun (op : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_FixityDecl_fixityOp = op; Frontend_dAst.f_FixityDecl_fixityLevel = level; Frontend_dAst.f_FixityDecl_fixityAssoc = assoc; Frontend_dAst.f_FixityDecl_fixityRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) kwPos) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 1141 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (assoc : int) (kwPos : Base_dSource.t_Pos) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstFixityKind) v_semFixity) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseFixityDeclBody st0) blockCol) assoc) kwPos) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1268 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rejectCtxSuffix = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ConstraintUnsupportedHere) else (Base_dDiag.C_Check_OkC (st))))

# 1447 "Vuna/Compiler/Frontend/Parser.vuna"
let v_localFunMerge = (fun (mc0 : string) (mc1 : Frontend_dAst.t_BindingValue) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match (dtb__155).Frontend_dAst.f_Binding_bindPat with
  | Frontend_dAst.C_Pat_PVar (dtb__157, dtb__158) -> (if (dtb__157 = mc0) then (match (dtb__155).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__159) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__160) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__157, dtb__158)); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_append dtb__159) dtb__160))); Frontend_dAst.f_Binding_bindSig = (dtb__155).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__155).Frontend_dAst.f_Binding_bindRef }, dtb__156))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1464 "Vuna/Compiler/Frontend/Parser.vuna"
let v_patBoundName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PVar (dtb__161, dtb__162) -> dtb__161
  | _ -> ""
))

# 1468 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingSigOf = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match dtb__163 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__165; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__166; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__167 } -> (if (dtb__165 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__166; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 })) else ((v_bindingSigOf mc0) dtb__164))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1472 "Vuna/Compiler/Frontend/Parser.vuna"
let v_hasBindingSig = (fun (name : string) (sigs : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match ((v_bindingSigOf name) sigs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1478 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstDanglingSig = (fun (mc0 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__171; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__172; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__173 } -> (if ((B_dData_dList.v_memName dtb__171) mc1) then ((v_firstDanglingSig dtb__170) mc1) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__173 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1408 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingBindsGo = (fun (mc0 : t_BindingItem B_dData_dList.t_List) (mc1 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | C_BindingItem_BISig (dtb__176, dtb__177, dtb__178) -> (if ((B_dData_dList.v_memName dtb__176) mc2) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__178))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigBeforeClause (dtb__176))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__176, B_dData_dVec.C_Vec_Nil)))))) else (if ((v_hasBindingSig dtb__176) mc1) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__178))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigDuplicate (dtb__176))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__176, B_dData_dVec.C_Vec_Nil)))))) else ((((v_bindingBindsGo dtb__175) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__176; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__178 }, mc1))) mc2) mc3)))
  | C_BindingItem_BIBind (dtb__179) -> (match (((v_localFunMerge (v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat)) (dtb__179).Frontend_dAst.f_Binding_bindValue) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> ((((v_bindingBindsGo dtb__175) mc1) mc2) dtb__180)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = ((v_bindingSigOf (v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat)) mc1) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_bindingBindsGo dtb__175) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__179, mc3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (match dtb__181 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 } -> (if ((B_dData_dList.v_memName (v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat)) mc2) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__183))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigMultiClause ((v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat)))) (B_dData_dVec.C_Vec__x58__x58_ ((v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat), B_dData_dVec.C_Vec_Nil)))))) else ((((v_bindingBindsGo dtb__175) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__179).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__179).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = (dtb__179).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigType = dtb__182; Frontend_dAst.f_BindingSig_sigRef = dtb__183 })); Frontend_dAst.f_Binding_bindRef = (dtb__179).Frontend_dAst.f_Binding_bindRef }, mc3))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let nd_uscrut5 = ((v_firstDanglingSig (B_dData_dList.v_reverse mc1)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__185; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__186 } -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__186))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigNoDef (dtb__185))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__185, B_dData_dVec.C_Vec_Nil))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1405 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindingItemsToBinds = (fun (items : t_BindingItem B_dData_dList.t_List) -> ((((v_bindingBindsGo items) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1558 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactAtomStarts = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__187; Frontend_dLexer.f_PTok_ptokPos = dtb__188 } -> (match dtb__187 with
  | Frontend_dLexer.C_Tok_TSym (dtb__189) -> (if (dtb__189 = "(") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__190) -> (if (dtb__190 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TIdent (dtb__191) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1566 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactFamilyTy = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (mc0, mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc2)), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, mc2)))) mc1), mc2))
))

# 1570 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactArrow = (fun (ref : Frontend_dAst.t_NodeRef) (a : Frontend_dAst.t_Expr) (b : Frontend_dAst.t_Expr) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("->", ref)), (B_dData_dList.C_List__x58__x58_ (a, (B_dData_dList.C_List__x58__x58_ (b, B_dData_dList.C_List_Nil)))), ref)))

# 1573 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_compactCtorTy = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> (((v_compactArrow mc0) dtb__192) (((v_compactCtorTy mc0) dtb__193) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1675 "Vuna/Compiler/Frontend/Parser.vuna"
let v_atIdentName = (fun (st : Frontend_dParser_dSupport.t_PState) (name : string) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__194; Frontend_dLexer.f_PTok_ptokPos = dtb__195 } -> (match dtb__194 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__196) -> (dtb__196 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 502 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseImports = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atKw st) "import") then ((Base_dCommon.v_step (v_parseImportSpec st)) (fun (imp : Frontend_dAst.t_Import) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__197; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (imp, dtb__197)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dSupport.v_atKw (Frontend_dParser_dSupport.v_advance st)) "import") else false) then ((Base_dCommon.v_step (v_parseExportImport st)) (fun (p : (Frontend_dAst.t_Import, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 } -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__201)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__200) dtb__202) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dSupport.v_atKw (Frontend_dParser_dSupport.v_advance st)) "module") else false) then ((Base_dCommon.v_step (v_parseExportNamespace st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (item, dtb__204)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))))

# 267 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderRun = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone) in ((Base_dCommon.v_step (v_parseModDecl st0)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_SourceHeader_shModDecl = hdr; f_SourceHeader_shImports = (B_dData_dTuple_dOps.v_firstOf imp); f_SourceHeader_shReexports = (B_dData_dTuple_dOps.v_secondOf imp) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 259 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderTokens = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match (((v_parseHeaderRun file) source) toks) with
  | Base_dDiag.C_Check_ErrC (dtb__205) -> (Base_dDiag.C_Check_ErrC (dtb__205))
  | Base_dDiag.C_Check_OkC (dtb__206) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__206)))
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerAttempt = (fun (budget : int) (file : string) (source : string) -> (let nd_uscrut3 = (((Frontend_dLexer.v_lexCharsUpTo budget) (Frontend_dLexer.v_sourceFuel source)) { Frontend_dLexer.f_Chars_charsSource = source; Frontend_dLexer.f_Chars_charsOffset = 0; Frontend_dLexer.f_Chars_charsLine = 1; Frontend_dLexer.f_Chars_charsCol = 1 }) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> (match (((v_parseHeaderRun file) source) dtb__208) with
  | Base_dDiag.C_Check_ErrC (dtb__210) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_ErrC (dtb__210)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 }
  | Base_dDiag.C_Check_OkC (dtb__211) -> (let st = (B_dData_dTuple_dOps.v_secondOf dtb__211) in (if (if dtb__209 then ((st).Frontend_dParser_dSupport.f_PState_toksLeft < 2) else false) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__211))); B_dData_dTuple.f_Tuple2_t2_u1 = true } else { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__211))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__212) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_ErrC (dtb__212)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
)))

# 291 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_headerAttempts = (fun (budget : int) (remaining : int) (file : string) (source : string) -> (match (((v_headerAttempt budget) file) source) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (if (if (if dtb__214 then (budget < (String.length source)) else false) then (remaining > 0) else false) then ((((v_headerAttempts (budget * 2)) (remaining - 1)) file) source) else dtb__213)
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSourceWith = (fun (budget0 : int) (file : string) (source : string) -> ((((v_headerAttempts (if (budget0 <= 0) then 1 else budget0)) 64) file) source))

# 280 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSource = (v_parseHeaderSourceWith v_headerBudget)

# 1699 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDerivingNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseDerivingNames (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1693 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDerivingParens = (fun (via : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step ((v_parseDerivingNames (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = names; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1683 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeriving = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "deriving") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "deriving")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((v_atIdentName st1) "via") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st2)) (fun (fld : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (if (fld = "field") then ((v_parseDerivingParens true) st3) else (((v_ps1 st2) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("field"))) "field")))))) else ((v_parseDerivingParens false) st1)))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1805 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_innermostPiCod = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__215, dtb__216, dtb__217, dtb__218, dtb__219, dtb__220) -> (v_innermostPiCod dtb__219)
  | _ -> mc0
))

# 1809 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_replacePiCod = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225, dtb__226) -> (Frontend_dAst.C_Expr_EPi (dtb__221, dtb__222, dtb__223, dtb__224, ((v_replacePiCod dtb__225) mc1), dtb__226))
  | _ -> mc1
))

# 1800 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ctxThenSplit = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((v_innermostPiCod (Frontend_dAst.C_Expr_EPi (dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232))), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_replacePiCod (Frontend_dAst.C_Expr_EPi (dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232))) mc1) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 1866 "Vuna/Compiler/Frontend/Parser.vuna"
let v_instanceMethodStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__233; Frontend_dLexer.f_PTok_ptokPos = dtb__234 } -> (match dtb__233 with
  | Frontend_dLexer.C_Tok_TSym (dtb__235) -> (if (dtb__235 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (match dtb__236 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__237; Frontend_dLexer.f_PTok_ptokPos = dtb__238 } -> (match dtb__237 with
  | Frontend_dLexer.C_Tok_TSym (dtb__239) -> (let nd_uscrut11 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (match dtb__240 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__241; Frontend_dLexer.f_PTok_ptokPos = dtb__242 } -> (match dtb__241 with
  | Frontend_dLexer.C_Tok_TSym (dtb__243) -> (if (dtb__243 = ")") then (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isReservedValueName dtb__239)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)) else (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isReservedValueName dtb__235)))
  | Frontend_dLexer.C_Tok_TIdent (dtb__244) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1880 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__245; Frontend_dLexer.f_PTok_ptokPos = dtb__246 } -> (match dtb__245 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__247) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (fuel - 1)) st1)) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2031 "Vuna/Compiler/Frontend/Parser.vuna"
let v_spanFromExpr = (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (let sp = (Frontend_dAst.v_exprSpan e) in (let p1 = (Frontend_dParser_dSupport.v_lastPos st2) in { Base_dSource.f_Span_spanFile = (sp).Base_dSource.f_Span_spanFile; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_spanStartLine sp); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_spanStartCol sp); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (Frontend_dParser_dSupport.v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_spanStartOffset sp); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) })))

# 2097 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_dottedNameTextRest = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__248, dtb__249) -> (if (Frontend_dLexer.v_isIdentChar dtb__248) then (v_dottedNameTextRest dtb__249) else (if (dtb__248 = 46) then (v_dottedNameTextDot dtb__249) else false))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 2105 "Vuna/Compiler/Frontend/Parser.vuna"
and v_dottedNameTextDot = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (if (Frontend_dLexer.v_isIdentStart dtb__250) then (v_dottedNameTextRest dtb__251) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2090 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dottedNameText = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> (if (Frontend_dLexer.v_isIdentStart dtb__252) then (v_dottedNameTextRest dtb__253) else false)
  | _ -> failwith "DT: impossible branch"
))

# 2068 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldSuffix = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) ".") then (match base with
  | Frontend_dAst.C_Expr_EVar (dtb__254, dtb__255) -> (if (v_dottedNameText dtb__254) then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseFieldSuffix (fuel - 1)) st2) blockCol) (Frontend_dAst.C_Expr_EVar ((String.concat "" [dtb__254; "."; fname]), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2))))))))) else ((((v_parsePostfixField fuel) st) blockCol) base))
  | _ -> ((((v_parsePostfixField fuel) st) blockCol) base)
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2080 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePostfixField = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseFieldSuffix (fuel - 1)) st2) blockCol) (Frontend_dAst.C_Expr_EField (base, fname, (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2)))))))))))

# 2112 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroBangAt = (fun (st : Frontend_dParser_dSupport.t_PState) (start : Base_dSource.t_Pos) (name : string) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__256; Frontend_dLexer.f_PTok_ptokPos = dtb__257 } -> (match dtb__256 with
  | Frontend_dLexer.C_Tok_TSym (dtb__258) -> (if (dtb__258 = "!") then (if ((Base_dSource.v_posLine dtb__257) = (Base_dSource.v_posLine start)) then ((Base_dSource.v_posCol dtb__257) = ((Base_dSource.v_posCol start) + (String.length name))) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2119 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroAtom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Base_dSource.t_Span) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3)))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3))), mc1, (Frontend_dAst.v_detachedNodeRef mc2)))
))

# 2225 "Vuna/Compiler/Frontend/Parser.vuna"
let v_holeSpan = (fun (mc0 : string) (mc1 : Base_dSource.t_Pos) -> (match mc1 with
  | { Base_dSource.f_Pos_posLine = dtb__259; Base_dSource.f_Pos_posCol = dtb__260; Base_dSource.f_Pos_posOffset = dtb__261; Base_dSource.f_Pos_posEndOffset = dtb__262 } -> { Base_dSource.f_Span_spanFile = mc0; Base_dSource.f_Span_spanStartLine = dtb__259; Base_dSource.f_Span_spanStartCol = dtb__260; Base_dSource.f_Span_spanEndLine = dtb__259; Base_dSource.f_Span_spanEndCol = dtb__260; Base_dSource.f_Span_spanStartOffset = dtb__261; Base_dSource.f_Span_spanEndOffset = dtb__261 }
  | _ -> failwith "DT: impossible branch"
))

# 2229 "Vuna/Compiler/Frontend/Parser.vuna"
let v_toksFuel = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (Frontend_dParser_dSupport.v_stateFuelFor (B_dData_dList.v_length toks)))

# 2233 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_textPartsOf = (fun (mc0 : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> (match dtb__263 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__265) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_TmplPart_TPText (dtb__266) -> (match (v_textPartsOf dtb__264) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__266 ^ dtb__267)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (""))
  | _ -> failwith "DT: impossible branch"
))

# 2269 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTupleExprs = (fun (mc0 : Base_dSource.t_Span) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (match dtb__269 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__268))
  | _ -> (match (Base_dTuple.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__270))), (Frontend_dAst.v_detachedNodeRef mc0))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dFrontend.v_psErr1At mc0) (Base_dDiagnostics_dFrontend.C_PsDiag_TupleTooManyElements ((string_of_int Base_dTuple.v_maxTupleArity)))) (string_of_int Base_dTuple.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 2310 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionLeftExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2317 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionRightExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2348 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePiNamesRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__271; Frontend_dLexer.f_PTok_ptokPos = dtb__272 } -> (match dtb__271 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__273) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, acc)))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2339 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsePiNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)))))))

# 2358 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPiNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool) (mc2 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__274, dtb__275) -> (Frontend_dAst.C_Expr_EPi (dtb__274, mc1, mc2, mc3, ((((((v_foldPiNames dtb__275) mc1) mc2) mc3) mc4) mc5), mc5))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 2363 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyDottedName = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__276, dtb__277) -> (if (Base_dSource.v_containsDot dtb__276) then true else (v_anyDottedName dtb__277))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2368 "Vuna/Compiler/Frontend/Parser.vuna"
let v_consumeQty = (fun (mc0 : Frontend_dParser_dSupport.t_PState) (mc1 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok mc0) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__279; Frontend_dLexer.f_PTok_ptokPos = dtb__280 } -> (match dtb__279 with
  | Frontend_dLexer.C_Tok_TInt (dtb__281) -> (if (dtb__281 = 0) then (Base_dDiag.C_Check_OkC ((Frontend_dParser_dSupport.v_advance mc0))) else (if (dtb__281 = 1) then (Base_dDiag.C_Check_OkC ((Frontend_dParser_dSupport.v_advance mc0))) else ((v_ps0 mc0) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)))
  | _ -> ((v_ps0 mc0) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2429 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldCons = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), mc0)), (B_dData_dList.C_List__x58__x58_ (dtb__282, (B_dData_dList.C_List__x58__x58_ (((v_foldCons mc0) dtb__283), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2443 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLambdaParam = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = ((Frontend_dParser_dSupport.v_spanOf st) st1) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))

# 2449 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseLambdaParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) ",") then ((Base_dCommon.v_step (v_parseLambdaParam (Frontend_dParser_dSupport.v_advance st))) (fun (p : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseLambdaParams (fuel - 1)) st1) ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (p, B_dData_dList.C_List_Nil)))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 2540 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rowAtNameExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__284, dtb__285) -> (Frontend_dAst.C_Expr_EStr (dtb__284, dtb__285))
  | _ -> mc0
))

# 2629 "Vuna/Compiler/Frontend/Parser.vuna"
let v_isReturnClauseHead = (fun (stat : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok stat) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__286; Frontend_dLexer.f_PTok_ptokPos = dtb__287 } -> (match dtb__286 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__288) -> (dtb__288 = "return")
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2727 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpKName = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__289, dtb__290, dtb__291, dtb__292, dtb__293, dtb__294) -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 2731 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstOtherKName = (fun (mc0 : t_HandleOp B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (let k2 = (v_handleOpKName dtb__295) in (if (k2 = mc1) then ((v_firstOtherKName dtb__296) mc1) else (B_dData_dMaybe.C_Maybe_Just (k2))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2739 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleAlt = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__297, dtb__298, dtb__299, dtb__300, dtb__301, dtb__302) -> { Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__297, dtb__298, dtb__299)); Frontend_dAst.f_Alt_altBody = dtb__302; Frontend_dAst.f_Alt_altRef = dtb__300 }
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleOp = (fun (op : t_HandleOp) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemAlt ((v_handleAlt op))))))

# 2743 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleRetExpr = (fun (mc0 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> (match dtb__303 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__304; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__305; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__306 } -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__304; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__306) }, B_dData_dList.C_List_Nil)), dtb__305, dtb__306))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandleNoRet), mc1))
  | _ -> failwith "DT: impossible branch"
))

# 2748 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpLam = (fun (ops : t_HandleOp B_dData_dList.t_List) (kname : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpIndexBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = kname; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)))))), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleOpBinderName, sp)), ((B_dData_dList.v_map v_handleAlt) ops), sp)), sp)))

# 2756 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleExpr = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : t_HandleBlock) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | C_HandleBlock_HandleBlock (dtb__307, dtb__308) -> (match dtb__308 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (match ((v_firstOtherKName dtb__310) (v_handleOpKName dtb__309)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandle), mc2)), (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (((v_handleRetExpr dtb__307) mc2), (B_dData_dList.C_List__x58__x58_ ((((v_handleOpLam (B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310))) (v_handleOpKName dtb__309)) mc2), B_dData_dList.C_List_Nil)))))), mc2))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (((Base_dDiagnostics_dFrontend.v_psErrAt (Frontend_dAst.v_nodeRefSpan mc2)) (Base_dDiagnostics_dFrontend.C_PsDiag_HandleContinuationNameMismatch ((v_handleOpKName dtb__309), dtb__311))) (B_dData_dVec.C_Vec__x58__x58_ ((v_handleOpKName dtb__309), (B_dData_dVec.C_Vec__x58__x58_ (dtb__311, B_dData_dVec.C_Vec_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan mc2)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleNeedsOpClause)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2830 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindArrowTok = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__312; Frontend_dLexer.f_PTok_ptokPos = dtb__313 } -> (match dtb__312 with
  | Frontend_dLexer.C_Tok_TSym (dtb__314) -> (if (dtb__314 = "<-") then (B_dData_dMaybe.C_Maybe_Just (true)) else (if (dtb__314 = "@") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__314 = "::") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__314 = ",") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (false))))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__315, dtb__316, dtb__317) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TStr (dtb__318) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TFloat (dtb__319) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TInt (dtb__320) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TIdent (dtb__321) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))

# 2844 "Vuna/Compiler/Frontend/Parser.vuna"
let v_doStmtBindsAhead = (fun (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) -> (((Frontend_dParser_dSupport.v_scanDoStmtLevel st) stmtCol) v_bindArrowTok))

# 2896 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_patBinderBindings = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__322, dtb__323) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__324, dtb__325) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PWild (dtb__326) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__327, dtb__328, dtb__329) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinderBindings (B_dData_dTuple_dOps.v_secondOf (Obj.magic f))))) dtb__328)
  | Frontend_dAst.C_Pat_PCon (dtb__330, dtb__331, dtb__332) -> ((B_dData_dList.v_concatMap v_patBinderBindings) dtb__331)
  | Frontend_dAst.C_Pat_PAs (dtb__333, dtb__334, dtb__335) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__333; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__335) }, (v_patBinderBindings dtb__334)))
  | Frontend_dAst.C_Pat_PVar (dtb__336, dtb__337) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__336; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__337) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2910 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstRepeatedBindingGo = (fun (mc0 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__338, dtb__339) -> (match dtb__338 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 } -> (if ((B_dData_dList.v_memName dtb__340) mc1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 })) else ((v_firstRepeatedBindingGo dtb__339) (B_dData_dList.C_List__x58__x58_ (dtb__340, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2906 "Vuna/Compiler/Frontend/Parser.vuna"
let v_firstRepeatedBinding = (fun (binds : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_firstRepeatedBindingGo binds) B_dData_dList.C_List_Nil))

# 2925 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkNoRepeatedBinders = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut1 = (v_firstRepeatedBinding ((B_dData_dList.v_concatMap v_patBinderBindings) pats)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> (match dtb__342 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__343; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__344 } -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__344)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_appendMessage (String.concat "" [" (repeated name: `"; dtb__343; "`)"])) ((Base_dDiagnostics_dFrontend.v_psMsg Base_dDiagnostics_dFrontend.C_PsDiag_RepeatedPatternBinder) B_dData_dVec.C_Vec_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (pats))
  | _ -> failwith "DT: impossible branch"
)))

# 2919 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkBindersAt = (fun (st : Frontend_dParser_dSupport.t_PState) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (Frontend_dParser_dSupport.v_pmodeOf st) with
  | Frontend_dParser_dSupport.C_ParseMode_PmTool -> (Base_dDiag.C_Check_OkC (pats))
  | Frontend_dParser_dSupport.C_ParseMode_PmStrict -> (v_checkNoRepeatedBinders pats)
  | _ -> failwith "DT: impossible branch"
))

# 3038 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAsName = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__345; Frontend_dLexer.f_PTok_ptokPos = dtb__346 } -> (match dtb__345 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__347) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (name = "_") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))

# 3095 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPCon = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), (B_dData_dList.C_List__x58__x58_ (dtb__348, (B_dData_dList.C_List__x58__x58_ (((v_foldPCon mc0) dtb__349), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 3110 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTuplePats = (fun (mc0 : Base_dSource.t_Span) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__350, dtb__351) -> (match dtb__351 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__350))
  | _ -> (match (Base_dTuple.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__352))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dFrontend.v_psErr1At mc0) (Base_dDiagnostics_dFrontend.C_PsDiag_TupleTooManyElements ((string_of_int Base_dTuple.v_maxTupleArity)))) (string_of_int Base_dTuple.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 2934 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePatternSingle = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstPatKind) v_semPat) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parsePatternSingleBody fuel) st0) blockCol)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withPatId (st0).Frontend_dParser_dSupport.f_PState_openNodeId) p); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2942 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternSingleBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (((v_parsePatternCons (fuel - 1)) st) blockCol)))
# 2947 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternCons = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parsePatternHead (fuel - 1)) st) blockCol)) (fun (lhs : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (if ((Frontend_dParser_dSupport.v_atSym st1) "::") then ((Frontend_dParser_dSupport.v_canContinue st1) blockCol) else false) then ((Base_dCommon.v_step (((v_parsePatternCons (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("::", (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2956 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternHead = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__353; Frontend_dLexer.f_PTok_ptokPos = dtb__354 } -> (match dtb__353 with
  | Frontend_dLexer.C_Tok_TSym (dtb__355) -> (if (dtb__355 = "(") then (let nd_uscrut7 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__356) -> (match dtb__356 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__357; Frontend_dLexer.f_PTok_ptokPos = dtb__358 } -> (match dtb__357 with
  | Frontend_dLexer.C_Tok_TSym (dtb__359) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__359) then (((v_parsePatternAtom (fuel - 1)) st) blockCol) else (let nd_uscrut13 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (match dtb__360 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__361; Frontend_dLexer.f_PTok_ptokPos = dtb__362 } -> (match dtb__361 with
  | Frontend_dLexer.C_Tok_TSym (dtb__363) -> (if (dtb__363 = ")") then ((Base_dCommon.v_step (((v_parsePatternAtoms (fuel - 1)) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)))) blockCol)) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (dtb__359, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_parsePatternAtom (fuel - 1)) st) blockCol))
  | _ -> (((v_parsePatternAtom (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_parsePatternAtom (fuel - 1)) st) blockCol)
)))
  | _ -> (((v_parsePatternAtom (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_parsePatternAtom (fuel - 1)) st) blockCol)
)) else (((v_parsePatternAtom (fuel - 1)) st) blockCol))
  | Frontend_dLexer.C_Tok_TIdent (dtb__364) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then ((Frontend_dParser_dSupport.v_atSym st1) "{") else false) then ((Base_dCommon.v_step (((v_parseRecordPatternFields (fuel - 1)) st1) blockCol)) (fun (fields : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then ((Base_dCommon.v_step (((v_parsePatternAtoms (fuel - 1)) st1) blockCol)) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (name = "_") then (((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1))))) st1) blockCol) else (((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1))))) st1) blockCol))))))
  | _ -> (((v_parsePatternAtom (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2976 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternFields = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseRecordPatternList (fuel - 1)) st1) blockCol)))))
# 2985 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step (((v_parseRecordPatternField (fuel - 1)) st) blockCol)) (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parseRecordPatternList (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (rest : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "}")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 2996 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternField = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__365; Frontend_dLexer.f_PTok_ptokPos = dtb__366 } -> (match dtb__365 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__367) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "=") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parsePatternSingle (fuel - 1)) st2) blockCol)) (fun (pat : Frontend_dAst.t_Pat) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = pat }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Pat_PVar (fname, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokSpan st)))) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedRecordFieldPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3005 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtoms = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then ((Frontend_dParser_dSupport.v_canContinue st) blockCol) else false) then ((Base_dCommon.v_step (((v_parsePatternAtom (fuel - 1)) st) blockCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parsePatternAtoms (fuel - 1)) st1) blockCol)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 3016 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parsePatternAtomBase (fuel - 1)) st) blockCol)) (fun (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_finishAsPattern (fuel - 1)) st) base) st1) blockCol)))))
# 3026 "Vuna/Compiler/Frontend/Parser.vuna"
and v_finishAsPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if ((Frontend_dParser_dSupport.v_atSym st1) "@") then ((Frontend_dParser_dSupport.v_canContinue st1) blockCol) else false) then (let nd_uscrut5 = base in (match nd_uscrut5 with
  | Frontend_dAst.C_Pat_PVar (dtb__368, dtb__369) -> (if (dtb__368 = "_") then ((Base_dCommon.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, (Frontend_dAst.C_Pat_PWild (dtb__369)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step (((v_parsePatternAtom (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__368, rhs, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCommon.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, base, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
# 3047 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtomBase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__370; Frontend_dLexer.f_PTok_ptokPos = dtb__371 } -> (match dtb__370 with
  | Frontend_dLexer.C_Tok_TSym (dtb__372) -> (if (dtb__372 = "(") then (if ((Frontend_dParser_dSupport.v_atSym (Frontend_dParser_dSupport.v_advance st)) ")") then (let st2 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCommon.v_step (((v_parsePatternSingle (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) blockCol)) (fun (first : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_foldTuplePats ((Frontend_dParser_dSupport.v_spanOf st) st2)) pats)) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = p; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))) else (if (dtb__372 = "[") then (((v_parseListPattern (fuel - 1)) st) blockCol) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__373, dtb__374, dtb__375) -> (match (v_textPartsOf dtb__374) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> (let advanced = (Frontend_dParser_dSupport.v_advance st) in (let st2 = ((Frontend_dParser_dSupport.v_withLastPos dtb__375) advanced) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__376, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_TemplateInPattern)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dLexer.C_Tok_TStr (dtb__377) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__377, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__378) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (dtb__378, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__379) -> (if (dtb__379 = "_") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (name = "_") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3076 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step (((v_parseListPatternElems (fuel - 1)) st1) blockCol)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldPCon (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))) pats); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 3085 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPatternElems = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parsePatternSingle (fuel - 1)) st) blockCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parseListPatternElems (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedCommaOrBracket)))))))
# 3100 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternTupleRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (acc : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parsePatternSingle (fuel - 1)) st) blockCol)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol) (B_dData_dList.C_List__x58__x58_ (p, acc))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (p, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1484 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClausePatterns = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then ((Frontend_dParser_dSupport.v_canContinue st) blockCol) else false) then ((Base_dCommon.v_step (((v_parsePatternAtom (Frontend_dParser_dSupport.v_stateFuel st)) st) blockCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseClausePatterns (fuel - 1)) st1) blockCol)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1346 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseBindingItemsAt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Frontend_dParser_dSupport.v_atKw st) "in") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__380; Base_dSource.f_Pos_posCol = dtb__381; Base_dSource.f_Pos_posOffset = dtb__382; Base_dSource.f_Pos_posEndOffset = dtb__383 } -> (if (dtb__381 = bindCol) then ((Base_dCommon.v_step (((v_parseBindingItem (fuel - 1)) st) bindCol)) (fun (item : t_BindingItem) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseBindingItemsAt (fuel - 1)) st1) bindCol)) (fun (rest : t_BindingItem B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__381 > bindCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInBinding) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1358 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItem = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstBindingKind) v_semBindingItem) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseBindingItemBody fuel) st0) bindCol)))))
# 1365 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItemBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__384; Frontend_dLexer.f_PTok_ptokPos = dtb__385 } -> (match dtb__384 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__386) -> (if (dtb__386 = "_") then (((v_parseBindingPattern fuel) st) bindCol) else (if ((Frontend_dParser_dSupport.v_dottedNameFollowedBy st) ":") then ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) bindCol)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BISig (name, ty, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st4) })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))) else (((v_parseBindingPattern fuel) st) bindCol)))
  | _ -> (((v_parseBindingPattern fuel) st) bindCol)
)
  | _ -> failwith "DT: impossible branch"
))))
# 1378 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) -> ((Base_dCommon.v_step (((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st) bindCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseBindingDef (fuel - 1)) st) st1) bindCol) pat))))
# 1385 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingDef = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__387, dtb__388) -> (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then ((Frontend_dParser_dSupport.v_canContinue st) bindCol) else false) then ((Base_dCommon.v_step (((v_parseClausePatterns (Frontend_dParser_dSupport.v_stateFuel st)) st) bindCol)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "=")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st3) bindCol)) (fun (value : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__387, (Frontend_dAst.v_patRef pat))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = pats; Frontend_dAst.f_LocalClause_lcBody = value; Frontend_dAst.f_LocalClause_lcRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st4) }; Frontend_dAst.f_LocalClause_lcHead = (Frontend_dAst.v_patRef pat) }, B_dData_dList.C_List_Nil)))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))) else ((Base_dCommon.v_step ((((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dSupport.f_PState_openNodeId) pat) bindCol)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCommon.v_step ((((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dSupport.f_PState_openNodeId) pat) bindCol)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)))
# 1394 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingValue = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (nid : int) (pat : Frontend_dAst.t_Pat) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) blockCol)) (fun (value : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = pat; Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (value)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 1919 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((v_parseExprBody fuel) (st0).Frontend_dParser_dSupport.f_PState_openNodeId) st0) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExprId (st0).Frontend_dParser_dSupport.f_PState_openNodeId) e); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_rekeyInfix (Frontend_dAst.v_nodeRefId (Frontend_dAst.v_exprRef e))) (st0).Frontend_dParser_dSupport.f_PState_openNodeId) st1) })))))))
# 1927 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprBody = (fun (fuel : int) (nid : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedEndOfInput) else (if ((Frontend_dParser_dSupport.v_canContinue st) blockCol) then ((Base_dCommon.v_step (((v_parseLhs (fuel - 1)) st) blockCol)) (fun (lhs : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseInfix (fuel - 1)) nid) st1) blockCol) lhs))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExprNotIndented)))))
# 1943 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseInfix = (fun (fuel : int) (nid : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (lhs : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut5 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__389; Frontend_dLexer.f_PTok_ptokPos = dtb__390 } -> (match dtb__389 with
  | Frontend_dLexer.C_Tok_TSym (dtb__391) -> (if (dtb__391 = "`") then (if ((Frontend_dParser_dSupport.v_canContinue st) blockCol) then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectValueName (Frontend_dParser_dSupport.v_advance st))) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "`")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) blockCol)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseInfix (fuel - 1)) nid) ((Frontend_dParser_dSupport.v_addBacktickShape nid) st3)) blockCol) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokenSpan (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3))))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (if (if ((Frontend_dParser_dSupport.v_canContinue st) blockCol) then (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isSyntaxSym dtb__391)) else false) then (if (Frontend_dParser_dSupport.v_closeParenNext st) then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (let sp = ((Frontend_dParser_dSupport.v_spanOf st0) (Frontend_dParser_dSupport.v_advance st0)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionRightExpr dtb__391) lhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionRight (dtb__391))) (Frontend_dParser_dSupport.v_advance st0)) }))))) else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) blockCol)) (fun (rhs : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseInfix (fuel - 1)) nid) st2) blockCol) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__391, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokenSpan st)))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))
# 1970 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLhs = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__392; Frontend_dLexer.f_PTok_ptokPos = dtb__393 } -> (match dtb__392 with
  | Frontend_dLexer.C_Tok_TSym (dtb__394) -> (if (dtb__394 = "\\") then (((v_parseLambda (fuel - 1)) st) blockCol) else (if (dtb__394 = "-") then (((v_parseNegation (fuel - 1)) st) blockCol) else (((v_parseApplication (fuel - 1)) st) blockCol)))
  | Frontend_dLexer.C_Tok_TKw (dtb__395) -> (if (dtb__395 = "let") then (((v_parseLet (fuel - 1)) st) blockCol) else (if (dtb__395 = "case") then (((v_parseCase (fuel - 1)) st) blockCol) else (if (dtb__395 = "if") then (((v_parseIf (fuel - 1)) st) blockCol) else (if (dtb__395 = "do") then (((v_parseDo (fuel - 1)) st) blockCol) else (if (dtb__395 = "perform") then (((v_parsePerform (fuel - 1)) st) blockCol) else (if (dtb__395 = "handle") then (((v_parseHandle (fuel - 1)) st) blockCol) else (((v_parseApplication (fuel - 1)) st) blockCol)))))))
  | _ -> (((v_parseApplication (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
))))
# 1988 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseNegation = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> (match dtb__396 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__397; Frontend_dLexer.f_PTok_ptokPos = dtb__398 } -> (match dtb__397 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__399) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (("-" ^ dtb__399), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__400) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt ((0 - dtb__400), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | _ -> ((Base_dCommon.v_step (((v_parseApplication (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCommon.v_step (((v_parseApplication (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
))))
# 1998 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseApplication = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseAtom (fuel - 1)) st) blockCol)) (fun (first : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "@") then ((Base_dCommon.v_step (((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (payload : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseArgs (fuel - 1)) st2) blockCol)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAppAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (payload, args)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCommon.v_step (((v_parseArgs (fuel - 1)) st1) blockCol)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (let app = (Frontend_dAst.C_Expr_EApp (first, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))) in (if ((Frontend_dParser_dSupport.v_atSym st2) "@") then ((Base_dCommon.v_step (((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2)) blockCol)) (fun (payload : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (app, (B_dData_dList.C_List__x58__x58_ (payload, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = app; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
))))))))
# 2022 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtPayload = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseAtom (fuel - 1)) st) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Frontend_dParser_dSupport.v_atSym st) "(") then e else (v_rowAtNameExpr e)); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
# 2045 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseArgs = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsAtom st) then ((Frontend_dParser_dSupport.v_canContinue st) blockCol) else false) then ((Base_dCommon.v_step (((v_parseAtom (fuel - 1)) st) blockCol)) (fun (arg : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseArgs (fuel - 1)) st1) blockCol)) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (arg, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2056 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseAtomBase (fuel - 1)) st) blockCol)) (fun (base : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseFieldSuffix (Frontend_dParser_dSupport.v_stateFuel st1)) st1) blockCol) base)))))
# 2126 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseMacroAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (name : string) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstMacroKind) v_semMacroAtom) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym (Frontend_dParser_dSupport.v_advance st0)) "!")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseArgs fuel) st1) blockCol)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_macroAtom name) args) ((Frontend_dParser_dSupport.v_spanOf st) st2)) ((Frontend_dParser_dSupport.v_spanOf st) st1)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2134 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtomBase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__401; Frontend_dLexer.f_PTok_ptokPos = dtb__402 } -> (match dtb__401 with
  | Frontend_dLexer.C_Tok_TSym (dtb__403) -> (if (dtb__403 = "(") then (match (Frontend_dParser_dSupport.v_binderHead (Frontend_dParser_dSupport.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> (if (Frontend_dParser_dSupport.v_piArrowAhead (Frontend_dParser_dSupport.v_advance st)) then ((((((((v_parsePiBinder (fuel - 1)) st) blockCol) (B_dData_dTuple_dOps.v_firstOf dtb__404)) (B_dData_dTuple_dOps.v_secondOf dtb__404)) false) "(") ")") else (((v_parseParenAtom (fuel - 1)) st) blockCol))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Frontend_dParser_dSupport.v_sectionOpAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__405) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseSectionAtom (fuel - 1)) st0) blockCol) dtb__405)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_parseParenAtom (fuel - 1)) st) blockCol)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__403 = "[") then (((v_parseListExpr (fuel - 1)) st) blockCol) else (if (dtb__403 = "?") then (match (Frontend_dParser_dSupport.v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((B_dData_dTuple_dOps.v_firstOf dtb__406), (Frontend_dAst.v_detachedNodeRef (B_dData_dTuple_dOps.v_secondOf dtb__406)))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__403 = "{") then (match (Frontend_dParser_dSupport.v_binderHead (Frontend_dParser_dSupport.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__407) -> ((((((((v_parsePiBinder (fuel - 1)) st) blockCol) (B_dData_dTuple_dOps.v_firstOf dtb__407)) (B_dData_dTuple_dOps.v_secondOf dtb__407)) true) "{") "}")
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) blockCol)) (fun (base : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "|")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseRecordAssignments (fuel - 1)) st3) blockCol)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecUpdate (base, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))
  | _ -> failwith "DT: impossible branch"
) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)))))
  | Frontend_dLexer.C_Tok_TKw (dtb__408) -> (if (dtb__408 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__409, dtb__410, dtb__411) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseTemplateAtom (fuel - 1)) st0) dtb__409) dtb__410) dtb__411)))
  | Frontend_dLexer.C_Tok_TStr (dtb__412) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EStr (dtb__412, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TFloat (dtb__413) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (dtb__413, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__414) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt (dtb__414, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__415) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "{") then (if (Frontend_dParser_dSupport.v_recordUpdateAhead st1) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "{")) (fun (st1b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseRecordAssignments (fuel - 1)) st1b) blockCol)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (((v_macroBangAt st1) (Frontend_dParser_dSupport.v_peekPos st)) name) then ((((v_parseMacroAtom (fuel - 1)) st) blockCol) name) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2172 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (multi : bool) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) (endP : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) (Frontend_dParser_dSupport.v_tokSpan st)) parts)) (fun (parsed : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let ps = (B_dData_dTuple_dOps.v_firstOf parsed) in (let holes = (B_dData_dTuple_dOps.v_secondOf parsed) in (let advanced = (Frontend_dParser_dSupport.v_advance st) in (let st2 = (((Frontend_dParser_dSupport.v_addInterpMulti (Base_dSource.v_posOffset (Frontend_dParser_dSupport.v_peekPos st))) multi) (((Frontend_dParser_dSupport.v_addTemplateHoles (st).Frontend_dParser_dSupport.f_PState_openNodeId) holes) ((Frontend_dParser_dSupport.v_withLastPos endP) advanced))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInterp (ps, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st2) })); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 2188 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateParts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fallback : Base_dSource.t_Span) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut4 = parts in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (match dtb__416 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__418) -> ((Base_dCommon.v_bind ((((v_parseTemplateHole (v_toksFuel dtb__418)) st) fallback) dtb__418)) (fun (hole : (Frontend_dAst.t_Expr, Frontend_dCst.t_CstNode) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__417)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((B_dData_dTuple_dOps.v_firstOf hole))), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf hole), (B_dData_dTuple_dOps.v_secondOf tail))) }))))))
  | Frontend_dLexer.C_TmplPart_TPText (dtb__419) -> ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__417)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__419)), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tail) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))))
# 2201 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateHole = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fallback : Base_dSource.t_Span) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match toks with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dFrontend.v_psErr0At fallback) Base_dDiagnostics_dFrontend.C_PsDiag_TemplateHoleEmpty)
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (let pos = (dtb__420).Frontend_dLexer.f_PTok_ptokPos in (let file = (Frontend_dParser_dSupport.v_fileOf st) in (let subState = (((((((Frontend_dParser_dSupport.v_mkStateAt file) (st).Frontend_dParser_dSupport.f_PState_sourceOf) toks) pos) (B_dData_dList.v_length toks)) (Frontend_dParser_dSupport.v_pmodeOf st)) (Frontend_dParser_dSupport.v_eventMode st)) in (let nd_uscrut10 = (((v_parseExpr (fuel - 1)) subState) 0) in (match nd_uscrut10 with
  | Base_dDiag.C_Check_OkC (dtb__422) -> (match dtb__422 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__424 } -> (if (Frontend_dParser_dSupport.v_isEof dtb__424) then (let events = (Frontend_dParser_dSupport.v_eventsOf dtb__424) in (let tree = (((((((Frontend_dCst.v_nestToTreeWithSurface (((Frontend_dCst.v_lexTokensOfFrom (st).Frontend_dParser_dSupport.f_PState_sourceOf) pos) toks)) events) ((Frontend_dCst.v_parenEntriesOf toks) events)) (dtb__424).Frontend_dParser_dSupport.f_PState_backtickShapes) (dtb__424).Frontend_dParser_dSupport.f_PState_sectionShapes) (dtb__424).Frontend_dParser_dSupport.f_PState_interpMultis) (dtb__424).Frontend_dParser_dSupport.f_PState_templateHoles) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__423; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dCst.v_holeRootOf tree) })))) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (((v_holeSpan file) pos))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfExpr) B_dData_dVec.C_Vec_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__425) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan ((v_holeSpan file) pos)) dtb__425)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 2242 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (let st2 = (Frontend_dParser_dSupport.v_advance st1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) blockCol)) (fun (first : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) ",") then ((Base_dCommon.v_step ((((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2)) blockCol) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_foldTupleExprs ((Frontend_dParser_dSupport.v_spanOf st) st3)) elems)) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (if ((Frontend_dParser_dSupport.v_atSym st2) ":") then ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2)) blockCol)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (ty, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))))
# 2258 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenTupleRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol) (B_dData_dList.C_List__x58__x58_ (e, acc))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2282 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseSectionAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (op : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) op)) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) ")") then (let sp = ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st2)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (op, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp })); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionOp (op))) (Frontend_dParser_dSupport.v_advance st2)) }))) else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) blockCol)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (let sp = ((Frontend_dParser_dSupport.v_spanOf st) st4) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionLeftExpr op) rhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionLeft (op))) st4) }))))))))))))))
# 2327 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePiBinder = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (names : string B_dData_dList.t_List) (implicit : bool) (openSym : string) (closeSym : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (v_anyDottedName names) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_PiBinderNameNotSimple) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) openSym)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_consumeQty st1) qty)) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePiNames (fuel - 1)) st2)) (fun (names2 : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st4) blockCol)) (fun (dom : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st5) closeSym)) (fun (st6 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st6) "->")) (fun (st7 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st7) blockCol)) (fun (cod : Frontend_dAst.t_Expr) (st8 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_foldPiNames names2) implicit) qty) dom) cod) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st8))); B_dData_dTuple.f_Tuple2_t2_u1 = st8 })))))))))))))))))))))
# 2377 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignments = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step (((v_parseRecordAssignList (fuel - 1)) st) blockCol)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2388 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) blockCol)) (fun (value : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st3) ",") then ((Base_dCommon.v_step (((v_parseRecordAssignList (fuel - 1)) (Frontend_dParser_dSupport.v_advance st3)) blockCol)) (fun (rest : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) "}")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))
# 2397 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step (((v_parseListExprElems (fuel - 1)) st1) blockCol)) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldCons (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))) elems); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2406 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExprElems = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st) blockCol)) (fun (e0 : Frontend_dAst.t_Expr) (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseListElemAt (fuel - 1)) e0) st0)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parseListExprElems (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedCommaOrBracket)))))))))
# 2417 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListElemAt = (fun (fuel : int) (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "@") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "@")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseAtom (fuel - 1)) st1) 0)) (fun (nm : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))), (B_dData_dList.C_List__x58__x58_ (e, (B_dData_dList.C_List__x58__x58_ ((v_rowAtNameExpr nm), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2433 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLambda = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "\\")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseLambdaParam st1)) (fun (first : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseLambdaParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (params : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) "=>")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st4) blockCol)) (fun (body : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELam (params, body, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st5)))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))
# 2460 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLet = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "let")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseLetBindings (fuel - 1)) st1) blockCol)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "in")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st3) blockCol)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELet (binds, body, false, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2471 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLetBindings = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedLetBinding) else (if ((Frontend_dParser_dSupport.v_atKw st) "in") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedLetBinding) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__426; Base_dSource.f_Pos_posCol = dtb__427; Base_dSource.f_Pos_posOffset = dtb__428; Base_dSource.f_Pos_posEndOffset = dtb__429 } -> (if (dtb__427 <= blockCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_LetBindingNotIndented) else ((Base_dCommon.v_step (((v_parseBindingItemsAt (fuel - 1)) st) dtb__427)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2483 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "case")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) blockCol)) (fun (scrut : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "of")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCaseAlts (fuel - 1)) st3) blockCol)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ECase (scrut, alts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2492 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCaseAlts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_CaseNeedsAlternative) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__430; Base_dSource.f_Pos_posCol = dtb__431; Base_dSource.f_Pos_posOffset = dtb__432; Base_dSource.f_Pos_posEndOffset = dtb__433 } -> (if (dtb__431 <= blockCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_CaseAltNotIndented) else ((Base_dCommon.v_step (((v_parseAltList (fuel - 1)) st) dtb__431)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_badCaseIndent st2) dtb__431) then ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentAfterCaseAlt) else (match alts with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_CaseNeedsAlternative))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 2514 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (altCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__434; Base_dSource.f_Pos_posCol = dtb__435; Base_dSource.f_Pos_posOffset = dtb__436; Base_dSource.f_Pos_posEndOffset = dtb__437 } -> (if (dtb__435 = altCol) then ((Base_dCommon.v_step (((v_parseAlt (fuel - 1)) st) altCol)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseAltList (fuel - 1)) st1) altCol)) (fun (rest : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (alt, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
))))
# 2525 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAlt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (altCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semAlt) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseAltBody fuel) st0) altCol)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = (alt).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = (alt).Frontend_dAst.f_Alt_altBody; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2533 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (altCol : int) -> ((Base_dCommon.v_step (((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st) altCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) altCol)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))
# 2546 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePerform = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "perform")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseApplication (fuel - 1)) st1) blockCol)) (fun (operand : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsPerform), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2575 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandle = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "handle")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseHandleComp (fuel - 1)) st1) blockCol)) (fun (comp : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "{")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseHandleBody (fuel - 1)) st3) blockCol)) (fun (blk : t_HandleBlock) (st4 : Frontend_dParser_dSupport.t_PState) -> (match (((v_handleExpr comp) blk) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4))) with
  | Base_dDiag.C_Check_ErrC (dtb__438) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__438)))
  | Base_dDiag.C_Check_OkC (dtb__439) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__439; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 2597 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleComp = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__440; Frontend_dLexer.f_PTok_ptokPos = dtb__441 } -> (match dtb__440 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__442) -> (let nd_uscrut7 = (Frontend_dParser_dSupport.v_skipDottedName (st).Frontend_dParser_dSupport.f_PState_toksOf) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__443 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__445; Frontend_dLexer.f_PTok_ptokPos = dtb__446 } -> (match dtb__445 with
  | Frontend_dLexer.C_Tok_TSym (dtb__447) -> (if (dtb__447 = "{") then ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (((v_parseExpr (fuel - 1)) st) blockCol))
  | _ -> (((v_parseExpr (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_parseExpr (fuel - 1)) st) blockCol)
))
  | _ -> (((v_parseExpr (fuel - 1)) st) blockCol)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2610 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (handleCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleNeedsOpClause) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__448; Base_dSource.f_Pos_posCol = dtb__449; Base_dSource.f_Pos_posOffset = dtb__450; Base_dSource.f_Pos_posEndOffset = dtb__451 } -> (if (dtb__449 <= handleCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNotIndented) else ((Base_dCommon.v_step (((((v_parseHandleClauses (fuel - 1)) st) dtb__449) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dList.C_List_Nil)) (fun (p : ((string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe, t_HandleOp B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__452; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__453 } -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "}")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleBlock_HandleBlock (dtb__452, dtb__453)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 2636 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleClauses = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) (retOpt : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (acc : t_HandleOp B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedEndOfInput) else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__454; Base_dSource.f_Pos_posCol = dtb__455; Base_dSource.f_Pos_posOffset = dtb__456; Base_dSource.f_Pos_posEndOffset = dtb__457 } -> (if (dtb__455 = clauseCol) then (if (v_isReturnClauseHead st) then (match retOpt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleReturnMisplaced)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match acc with
  | B_dData_dList.C_List__x58__x58_ (dtb__459, dtb__460) -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleReturnMisplaced)
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_step (((v_parseHandleRetClause (fuel - 1)) st) clauseCol)) (fun (p : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) (st2 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__461; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__462; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__463 } -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__461; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__462; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__463 }))) acc)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCommon.v_step (((v_parseHandleOpClause (fuel - 1)) st) clauseCol)) (fun (op : t_HandleOp) (st2 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) retOpt) (B_dData_dList.C_List__x58__x58_ (op, acc)))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))))
# 2666 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleRetClause = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleRet) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st0)) (fun (_ukw : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (x : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "->")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st3) clauseCol)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = x; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st0) st4) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))
# 2678 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClause = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleOp) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseHandleOpClauseBody fuel) st0) clauseCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId)))))
# 2690 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClauseBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st) clauseCol)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match pat with
  | Frontend_dAst.C_Pat_PCon (dtb__464, dtb__465, dtb__466) -> (match (B_dData_dList.v_reverse dtb__465) with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor))
  | B_dData_dList.C_List__x58__x58_ (dtb__467, dtb__468) -> (match dtb__467 with
  | Frontend_dAst.C_Pat_PVar (dtb__469, dtb__470) -> (((((((((v_handleOpTail (fuel - 1)) st) st1) clauseCol) dtb__464) (B_dData_dList.v_reverse dtb__468)) dtb__466) nid) dtb__469)
  | Frontend_dAst.C_Pat_PWild (dtb__471) -> (((((((((v_handleOpTail (fuel - 1)) st) st1) clauseCol) dtb__464) (B_dData_dList.v_reverse dtb__468)) dtb__466) nid) "_")
  | Frontend_dAst.C_Pat_PAs (dtb__472, dtb__473, dtb__474) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PCon (dtb__475, dtb__476, dtb__477) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PInt (dtb__478, dtb__479) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PStr (dtb__480, dtb__481) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PRecord (dtb__482, dtb__483, dtb__484) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__466)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
)))))))
# 2717 "Vuna/Compiler/Frontend/Parser.vuna"
and v_handleOpTail = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) (cname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Frontend_dAst.t_NodeRef) (nid : int) (kname : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "->")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) clauseCol)) (fun (body : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleOp_HandleOp (cname, pats, psp, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st2) }, kname, body)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2769 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseIf = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "if")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) blockCol)) (fun (cond : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "then")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st3) blockCol)) (fun (yes : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st4) "else")) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st5) blockCol)) (fun (no : Frontend_dAst.t_Expr) (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EIf (cond, yes, no, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st6)))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))))
# 2780 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDo = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "do")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st1) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockNeedsStatement) else (match (Frontend_dParser_dSupport.v_peekPos st1) with
  | { Base_dSource.f_Pos_posLine = dtb__485; Base_dSource.f_Pos_posCol = dtb__486; Base_dSource.f_Pos_posOffset = dtb__487; Base_dSource.f_Pos_posEndOffset = dtb__488 } -> (if (dtb__486 <= blockCol) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_DoStatementNotIndented) else ((Base_dCommon.v_step ((((v_parseDoStmts (fuel - 1)) st1) dtb__486) B_dData_dList.C_List_Nil)) (fun (stmts : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut10 = (B_dData_dList.v_reverse stmts) in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__489, dtb__490) -> (match dtb__489 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__491, dtb__492) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EDo (stmts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockMustEndWithExpr)
)
  | _ -> ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockMustEndWithExpr)
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 2803 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (acc : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__493; Base_dSource.f_Pos_posCol = dtb__494; Base_dSource.f_Pos_posOffset = dtb__495; Base_dSource.f_Pos_posEndOffset = dtb__496 } -> (if (dtb__494 < stmtCol) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if (dtb__494 > stmtCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInDo) else ((Base_dCommon.v_step (((v_parseDoStmt (fuel - 1)) st) stmtCol)) (fun (stmt : Frontend_dAst.t_DoStmt) (st1 : Frontend_dParser_dSupport.t_PState) -> (match (Frontend_dParser_dSupport.v_peekPos st1) with
  | { Base_dSource.f_Pos_posLine = dtb__497; Base_dSource.f_Pos_posCol = dtb__498; Base_dSource.f_Pos_posOffset = dtb__499; Base_dSource.f_Pos_posEndOffset = dtb__500 } -> (if (Frontend_dParser_dSupport.v_isEof st1) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__498 < stmtCol) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__498 > stmtCol) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInDo) else ((((v_parseDoStmts (fuel - 1)) st1) stmtCol) (B_dData_dList.C_List__x58__x58_ (stmt, acc))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 2824 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDoStmtKind) v_semDoStmt) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseDoStmtBody fuel) st0) stmtCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))
# 2847 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmtBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atKw st) "let") then ((((v_doLetOrExpr fuel) st) stmtCol) nid) else (let nd_uscrut4 = (((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st) stmtCol) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_ErrC (dtb__501) -> (if ((v_doStmtBindsAhead st) stmtCol) then (Base_dDiag.C_Check_ErrC (dtb__501)) else ((((v_parseDoExprStmt (fuel - 1)) st) stmtCol) nid))
  | Base_dDiag.C_Check_OkC (dtb__502) -> (match dtb__502 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__503; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__504 } -> (if ((Frontend_dParser_dSupport.v_atSym dtb__504) "<-") then ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (dtb__503, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym dtb__504) "<-")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) stmtCol)) (fun (e : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DBind (dtb__503, e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))) else ((((v_parseDoExprStmt (fuel - 1)) st) stmtCol) nid))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 2865 "Vuna/Compiler/Frontend/Parser.vuna"
and v_doLetOrExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match ((Frontend_dParser_dSupport.v_expectKw st) "let") with
  | Base_dDiag.C_Check_ErrC (dtb__505) -> (Base_dDiag.C_Check_ErrC (dtb__505))
  | Base_dDiag.C_Check_OkC (dtb__506) -> (let nd_uscrut6 = (((v_parseLetBindings (fuel - 1)) dtb__506) stmtCol) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__507) -> (match dtb__507 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__508; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__509 } -> (if ((Frontend_dParser_dSupport.v_atKw dtb__509) "in") then ((((v_parseDoExprStmt (fuel - 1)) st) stmtCol) nid) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DLet (dtb__508, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) dtb__509) })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__509 })))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__510) -> (Base_dDiag.C_Check_ErrC (dtb__510))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2877 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoExprStmt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_sameLineState st)) stmtCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DExpr (e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st1) })); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 145 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExpressionSource = (fun (source : string) -> ((Base_dCommon.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel (((((Frontend_dParser_dSupport.v_mkState "<expr>") source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone))) (((((Frontend_dParser_dSupport.v_mkState "<expr>") source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone)) 0)) (fun (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC (e)) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfExpr)))))))

# 1107 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassSupersRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ",")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st1) 0)) (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st2) (B_dData_dList.C_List__x58__x58_ (e, acc))))))))))

# 1098 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassSupers = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseExpr fuel) st) 0)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil)))))))

# 1245 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiom = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "axiom")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st3)) st3) blockCol)) (fun (ty : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st4)) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DAxiom (name, ty, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))))))))))

# 917 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiomExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((Base_dCommon.v_step (((v_parseAxiom st) blockCol) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DAxiom (dtb__511, dtb__512, dtb__513) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__511, (Frontend_dAst.v_nodeRefSpan dtb__513))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiag.v_icInternal "parseAxiomExport: not an axiom")
)))))

# 1253 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExtern = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "extern")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut6 = (Frontend_dParser_dSupport.v_peekTok st2) in (match nd_uscrut6 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__514; Frontend_dLexer.f_PTok_ptokPos = dtb__515 } -> (match dtb__514 with
  | Frontend_dLexer.C_Tok_TStr (dtb__516) -> ((Base_dCommon.v_step (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__516; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st2) }))) (fun (cName2 : string) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st4)) st4) blockCol)) (fun (ty : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st5)) (fun (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DExtern (name, cName2, ty, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))
  | _ -> (((v_ps1 st2) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("string"))) "string")
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 929 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExternExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((Base_dCommon.v_step (((v_parseExtern st) blockCol) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DExtern (dtb__517, dtb__518, dtb__519, dtb__520) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__517, (Frontend_dAst.v_nodeRefSpan dtb__520))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiag.v_icInternal "parseExternExport: not an extern")
)))))

# 1333 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhereBindings = (fun (st : Frontend_dParser_dSupport.t_PState) (whereCol : int) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__521; Base_dSource.f_Pos_posCol = dtb__522; Base_dSource.f_Pos_posOffset = dtb__523; Base_dSource.f_Pos_posEndOffset = dtb__524 } -> (if (dtb__522 > whereCol) then ((Base_dCommon.v_step (((v_parseBindingItemsAt (Frontend_dParser_dSupport.v_stateFuel st)) st) dtb__522)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1321 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhere = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__525; Frontend_dLexer.f_PTok_ptokPos = dtb__526 } -> (match dtb__525 with
  | Frontend_dLexer.C_Tok_TKw (dtb__527) -> (if (dtb__527 = "where") then (if ((Base_dSource.v_posCol dtb__526) > blockCol) then ((Base_dCommon.v_step (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))) (fun (_u : int) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseWhereBindings st1) blockCol)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1287 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClause = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (name : string) (ds : t_DeclStart) -> ((Base_dCommon.v_step (((v_parseClausePatterns (Frontend_dParser_dSupport.v_stateFuel st)) st) blockCol)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2) blockCol)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseWhere st3) blockCol)) (fun (wheres : Frontend_dAst.t_Binding B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (let body2 = (match wheres with
  | B_dData_dList.C_List_Nil -> body
  | B_dData_dList.C_List__x58__x58_ (dtb__528, dtb__529) -> (Frontend_dAst.C_Expr_ELet (wheres, body, true, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4))))
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DFun (name, pats, body2, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))

# 1577 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorArgs = (fun (fuel : int) (startLine : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (v_compactAtomStarts st) then ((Base_dSource.v_posLine (Frontend_dParser_dSupport.v_peekPos st)) = startLine) else false) then ((Base_dCommon.v_step (((v_parseAtomBase (fuel - 1)) st) 0)) (fun (a : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseCompactCtorArgs (fuel - 1)) startLine) st1) (B_dData_dList.C_List__x58__x58_ (a, acc))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1588 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtor = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) -> (let startLine = (Base_dSource.v_posLine (Frontend_dParser_dSupport.v_peekPos st)) in ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((v_parseCompactCtorArgs (Frontend_dParser_dSupport.v_stateFuel st1)) startLine) st1) B_dData_dList.C_List_Nil)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (let ref = (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)) in (let ty = (((v_compactCtorTy ref) args) (((v_compactFamilyTy family) params) ref)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dSupport.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = ref }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))

# 1609 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorsRest = (fun (fuel : int) (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "|") then ((Base_dCommon.v_step (((v_parseCompactCtor family) params) (Frontend_dParser_dSupport.v_advance st))) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseCompactCtorsRest (fuel - 1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, acc))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1603 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtors = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCompactCtor family) params) st)) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseCompactCtorsRest (Frontend_dParser_dSupport.v_stateFuel st1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))))))

# 1667 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFieldBody = (fun (st : Frontend_dParser_dSupport.t_PState) (fieldCol : int) (nid : int) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2) fieldCol)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Field_fieldName = name; Frontend_dAst.f_Field_fieldType = ty; Frontend_dAst.f_Field_fieldRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1663 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseField = (fun (st : Frontend_dParser_dSupport.t_PState) (fieldCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstFieldKind) v_semField) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseFieldBody st0) fieldCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1652 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fieldCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__530; Base_dSource.f_Pos_posCol = dtb__531; Base_dSource.f_Pos_posOffset = dtb__532; Base_dSource.f_Pos_posEndOffset = dtb__533 } -> (if (dtb__531 = fieldCol) then ((Base_dCommon.v_step ((v_parseField st) fieldCol)) (fun (fld : Frontend_dAst.t_Field) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseFieldList (fuel - 1)) st1) fieldCol)) (fun (rest : Frontend_dAst.t_Field B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (fld, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__531 > fieldCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInRecord) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1644 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFields = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__534; Base_dSource.f_Pos_posCol = dtb__535; Base_dSource.f_Pos_posOffset = dtb__536; Base_dSource.f_Pos_posEndOffset = dtb__537 } -> (if (dtb__535 > blockCol) then (((v_parseFieldList (Frontend_dParser_dSupport.v_stateFuel st)) st) dtb__535) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1008 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecordExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3b) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseFields st4) blockCol)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__538; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__539 } -> (let decl = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__538, dtb__539, lin, (((v_declRefAt st) ds) st6))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st6 })))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1621 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecord = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseFields st4) blockCol)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__540; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__541 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__540, dtb__541, lin, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 1729 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__542; Frontend_dLexer.f_PTok_ptokPos = dtb__543 } -> (match dtb__542 with
  | Frontend_dLexer.C_Tok_TSym (dtb__544) -> (if (dtb__544 = "(") then (if (v_parenIsMemberList st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePiNames (fuel - 1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st3)) st3) 0)) (fun (kind : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st4) ")")) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (fuel - 1)) st5)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_ClassParam_classParamName = n; Frontend_dAst.f_ClassParam_classParamKind = (B_dData_dMaybe.C_Maybe_Just (kind)) })) names)) rest); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__545) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_ClassParam_classParamName = name; Frontend_dAst.f_ClassParam_classParamKind = B_dData_dMaybe.C_Maybe_Nothing }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1065 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassHead = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (v_classSupersFollow st) then ((Base_dCommon.v_bind ((v_parseClassSupers (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (p : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dParser_dSupport.t_PState) B_dData_dTuple.t_Tuple2) -> (let supers = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = supers }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))) else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1762 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigBody = (fun (st : Frontend_dParser_dSupport.t_PState) (methodCol : int) (nid : int) -> ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2) methodCol)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassMethod_classMethodName = name; Frontend_dAst.f_ClassMethod_classMethodType = ty; Frontend_dAst.f_ClassMethod_classMethodRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1758 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSig = (fun (st : Frontend_dParser_dSupport.t_PState) (methodCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstMethodKind) v_semMethod) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseMethodSigBody st0) methodCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1747 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMethodSigList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (methodCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__546; Base_dSource.f_Pos_posCol = dtb__547; Base_dSource.f_Pos_posOffset = dtb__548; Base_dSource.f_Pos_posEndOffset = dtb__549 } -> (if (dtb__547 = methodCol) then ((Base_dCommon.v_step ((v_parseMethodSig st) methodCol)) (fun (m : Frontend_dAst.t_ClassMethod) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseMethodSigList (fuel - 1)) st1) methodCol)) (fun (rest : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (m, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__547 > methodCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInClass) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1739 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigs = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__550; Base_dSource.f_Pos_posCol = dtb__551; Base_dSource.f_Pos_posOffset = dtb__552; Base_dSource.f_Pos_posEndOffset = dtb__553 } -> (if (dtb__551 > blockCol) then (((v_parseMethodSigList (Frontend_dParser_dSupport.v_stateFuel st)) st) dtb__551) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1037 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExport = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassExportMembers st2)) (fun (members : Frontend_dAst.t_ExportMembers) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseMethodSigs st4) blockCol)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st5))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType ((h).f_ClassHead_classHeadName, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))

# 1710 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClass = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseMethodSigs st3) blockCol)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st4))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))

# 1814 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCtxRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) blockCol)) (fun (hd : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCommon.v_step (((v_parseExpr fuel) st) blockCol)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e, acc))) blockCol) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) st2) blockCol)) (fun (hd : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))))

# 1788 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtxThenExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (((v_parseExpr fuel) st) blockCol)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "=>") then ((Base_dCommon.v_step (((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) blockCol)) (fun (hd : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_ctxThenSplit e1) hd); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil))) blockCol) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = e1 }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))

# 1273 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSignature = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (allowCtx : bool) (name : string) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCtxThenExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1) blockCol)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__554; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__555 } -> (match dtb__554 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, B_dData_dList.C_List_Nil, dtb__555, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (if allowCtx then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, dtb__554, dtb__555, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ConstraintUnsupportedHere))
)
  | _ -> failwith "DT: impossible branch"
))))))

# 896 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedValue = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__556; Frontend_dLexer.f_PTok_ptokPos = dtb__557 } -> (match dtb__556 with
  | Frontend_dLexer.C_Tok_TSym (dtb__558) -> (if (dtb__558 = "(") then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step (((((v_parseSignature st1) blockCol) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step ((((v_parseClause st1) blockCol) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__558) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step (((((v_parseSignature st1) blockCol) true) dtb__558) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__558, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__558) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step ((((v_parseClause st1) blockCol) dtb__558) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__558, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__558) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__559) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step (((((v_parseSignature st1) blockCol) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step ((((v_parseClause st1) blockCol) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name")
)
  | _ -> failwith "DT: impossible branch"
)))

# 979 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityValue = (fun (kind : Frontend_dAst.t_Opacity) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__560; Frontend_dLexer.f_PTok_ptokPos = dtb__561 } -> (match dtb__560 with
  | Frontend_dLexer.C_Tok_TSym (dtb__562) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__562) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step (((((v_parseSignature st1) blockCol) true) dtb__562) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = dtb__562; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature"))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__563) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step (((((v_parseSignature st1) blockCol) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = name; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature"))))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature")
)
  | _ -> failwith "DT: impossible branch"
)))

# 962 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__564; Frontend_dLexer.f_PTok_ptokPos = dtb__565 } -> (match dtb__564 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__566) -> (if (dtb__566 = "abstract") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityAbstract) st1) blockCol) ds))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl))
  | Frontend_dLexer.C_Tok_TKw (dtb__567) -> (if (dtb__567 = "opaque") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "opaque")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityOpaque) st1) blockCol) ds))) else (if (dtb__567 = "transparent") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "transparent")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityTransparent) st1) blockCol) ds))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 954 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseOpacityDeclBody st0) blockCol) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 1856 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (if (v_instanceMethodStart st) then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then (((((v_parseSignature st1) blockCol) false) name) ds) else ((((v_parseClause st1) blockCol) name) ds)))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedInstanceMethod)))

# 1845 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (v_instanceMethodStart st) then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseInstanceDeclBody st0) blockCol) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedInstanceMethod)))

# 1835 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseInstanceDeclList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (declCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__568; Base_dSource.f_Pos_posCol = dtb__569; Base_dSource.f_Pos_posOffset = dtb__570; Base_dSource.f_Pos_posEndOffset = dtb__571 } -> (if (dtb__569 = declCol) then ((Base_dCommon.v_step ((v_parseInstanceDecl st) declCol)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseInstanceDeclList (fuel - 1)) st1) declCol)) (fun (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (decl, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__569 > declCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInInstance) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1827 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceBody = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__572; Base_dSource.f_Pos_posCol = dtb__573; Base_dSource.f_Pos_posOffset = dtb__574; Base_dSource.f_Pos_posEndOffset = dtb__575 } -> (if (dtb__573 > blockCol) then (((v_parseInstanceDeclList (Frontend_dParser_dSupport.v_stateFuel st)) st) dtb__573) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1782 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceTail = (fun (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) (head : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseInstanceBody st3) blockCol)) (fun (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DInstance (ctxE, head, methods, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))

# 1771 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstance = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "instance")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCtxThenExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1) blockCol)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__576; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__577 } -> ((((((v_parseInstanceTail dtb__576) dtb__577) st) blockCol) ds) st2)
  | _ -> failwith "DT: impossible branch"
))))))

# 1912 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtorBody = (fun (st : Frontend_dParser_dSupport.t_PState) (ctorCol : int) (nid : int) -> ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2) ctorCol)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dSupport.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1908 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtor = (fun (st : Frontend_dParser_dSupport.t_PState) (ctorCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstCtorKind) v_semCtor) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseCtorBody st0) ctorCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1897 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCtorList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (ctorCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__578; Base_dSource.f_Pos_posCol = dtb__579; Base_dSource.f_Pos_posOffset = dtb__580; Base_dSource.f_Pos_posEndOffset = dtb__581 } -> (if (dtb__579 = ctorCol) then ((Base_dCommon.v_step ((v_parseCtor st) ctorCol)) (fun (ctor : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCtorList (fuel - 1)) st1) ctorCol)) (fun (rest : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (ctor, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__579 > ctorCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInData) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1889 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtors = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__582; Base_dSource.f_Pos_posCol = dtb__583; Base_dSource.f_Pos_posOffset = dtb__584; Base_dSource.f_Pos_posEndOffset = dtb__585 } -> (if (dtb__583 > blockCol) then (((v_parseCtorList (Frontend_dParser_dSupport.v_stateFuel st)) st) dtb__583) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1520 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataDeclAfterHead = (fun (kind : Frontend_dAst.t_DataKind) (lin : bool) (name : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (if ((Frontend_dParser_dSupport.v_atSym st) "=") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCompactCtors name) params) st1)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st2)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st3 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__586; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__587 } -> (let ty = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))) in (let decl = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__586, dtb__587, kind, Frontend_dAst.C_DataStyle_DataCompact, lin, (((v_declRefAt st) ds) st3))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1) blockCol)) (fun (ty : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseCtors st3) blockCol)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st4)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st5 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__588; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__589 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__588, dtb__589, kind, Frontend_dAst.C_DataStyle_DataFull, lin, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))))

# 1002 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExportLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((((((v_parseDataDeclAfterHead kind) lin) name) params) st3b) blockCol) ds)) (fun (decl : Frontend_dAst.t_Decl) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))

# 996 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((((((v_parseDataExportLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) blockCol) ds))

# 999 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtypeExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((((((v_parseDataExportLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) blockCol) ds))

# 942 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearExport = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st1) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__590; Frontend_dLexer.f_PTok_ptokPos = dtb__591 } -> (match dtb__590 with
  | Frontend_dLexer.C_Tok_TKw (dtb__592) -> (if (dtb__592 = "data") then ((((v_parseDataExport true) st1) blockCol) ds) else (if (dtb__592 = "newtype") then ((((v_parseNewtypeExport true) st1) blockCol) ds) else (if (dtb__592 = "record") then ((((v_parseRecordExport true) st1) blockCol) ds) else (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 851 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedPlain = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__593; Frontend_dLexer.f_PTok_ptokPos = dtb__594 } -> (match dtb__593 with
  | Frontend_dLexer.C_Tok_TSym (dtb__595) -> ((((v_parseExportedValue op) st) blockCol) ds)
  | Frontend_dLexer.C_Tok_TIdent (dtb__596) -> ((((v_parseExportedValue op) st) blockCol) ds)
  | Frontend_dLexer.C_Tok_TKw (dtb__597) -> (if (dtb__597 = "data") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((((v_parseDataExport false) st) blockCol) ds)) else (if (dtb__597 = "newtype") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((((v_parseNewtypeExport false) st) blockCol) ds)) else (if (dtb__597 = "linear") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (((v_parseLinearExport st) blockCol) ds)) else (if (dtb__597 = "record") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((((v_parseRecordExport false) st) blockCol) ds)) else (if (dtb__597 = "class") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (((v_parseClassExport st) blockCol) ds)) else (if (dtb__597 = "axiom") then ((((v_parseAxiomExport op) st) blockCol) ds) else (if (dtb__597 = "extern") then ((((v_parseExternExport op) st) blockCol) ds) else (if (dtb__597 = "transparent") then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (if (dtb__597 = "opaque") then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl))))))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 845 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "opaque") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "opaque")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityOpaque))) st2) blockCol) ds))) else (if ((Frontend_dParser_dSupport.v_atKw st1) "transparent") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "transparent")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityTransparent))) st2) blockCol) ds))) else (if ((v_atIdentName st1) "abstract") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityAbstract))) st2) blockCol) ds))) else ((((v_parseExportedPlain B_dData_dMaybe.C_Maybe_Nothing) st1) blockCol) ds)))))))

# 837 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseExportDeclBody st0) blockCol) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 1514 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> (((((((v_parseDataDeclAfterHead kind) lin) name) params) st3) blockCol) ds))))))))

# 1507 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseData = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((((((v_parseDataLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) blockCol) ds))

# 1510 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtype = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((((((v_parseDataLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) blockCol) ds))

# 1496 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st1) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__598; Frontend_dLexer.f_PTok_ptokPos = dtb__599 } -> (match dtb__598 with
  | Frontend_dLexer.C_Tok_TKw (dtb__600) -> (if (dtb__600 = "data") then ((((v_parseData true) st1) blockCol) ds) else (if (dtb__600 = "newtype") then ((((v_parseNewtype true) st1) blockCol) ds) else (if (dtb__600 = "record") then ((((v_parseRecord true) st1) blockCol) ds) else (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1209 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__601; Frontend_dLexer.f_PTok_ptokPos = dtb__602 } -> (match dtb__601 with
  | Frontend_dLexer.C_Tok_TSym (dtb__603) -> (if (dtb__603 = "(") then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then (((((v_parseSignature st1) blockCol) true) name) ds) else ((((v_parseClause st1) blockCol) name) ds)))) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__603) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl) else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then (((((v_parseSignature st1) blockCol) true) dtb__603) ds) else ((((v_parseClause st1) blockCol) dtb__603) ds)))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__604) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then (((((v_parseSignature st1) blockCol) true) name) ds) else ((((v_parseClause st1) blockCol) name) ds))))
  | Frontend_dLexer.C_Tok_TKw (dtb__605) -> (if (dtb__605 = "data") then ((((v_parseData false) st) blockCol) ds) else (if (dtb__605 = "newtype") then ((((v_parseNewtype false) st) blockCol) ds) else (if (dtb__605 = "linear") then (((v_parseLinearDecl st) blockCol) ds) else (if (dtb__605 = "axiom") then (((v_parseAxiom st) blockCol) ds) else (if (dtb__605 = "extern") then (((v_parseExtern st) blockCol) ds) else (if (dtb__605 = "record") then ((((v_parseRecord false) st) blockCol) ds) else (if (dtb__605 = "class") then (((v_parseClass st) blockCol) ds) else (if (dtb__605 = "instance") then (((v_parseInstance st) blockCol) ds) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1201 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseDeclBody st0) blockCol) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 776 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityOrDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__606; Frontend_dLexer.f_PTok_ptokPos = dtb__607 } -> (match dtb__606 with
  | Frontend_dLexer.C_Tok_TKw (dtb__608) -> (if (dtb__608 = "infixl") then ((Base_dCommon.v_step ((((v_parseFixityDecl st) blockCol) 1) dtb__607)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__608 = "infixr") then ((Base_dCommon.v_step ((((v_parseFixityDecl st) blockCol) 2) dtb__607)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__608 = "infix") then ((Base_dCommon.v_step ((((v_parseFixityDecl st) blockCol) 0) dtb__607)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (v_exportStart st) then ((v_parseExportDecl st) blockCol) else (if (v_opacityStart st) then ((v_parseOpacityDecl st) blockCol) else ((Base_dCommon.v_step ((v_parseDecl st) blockCol)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))))
  | _ -> (if (v_exportStart st) then ((v_parseExportDecl st) blockCol) else (if (v_opacityStart st) then ((v_parseOpacityDecl st) blockCol) else ((Base_dCommon.v_step ((v_parseDecl st) blockCol)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
)
  | _ -> failwith "DT: impossible branch"
)))

# 650 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDecls = (fun (recover : bool) (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (acc : t_DeclAcc) (blocks : t_DeclBlock) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_reverseDeclAcc acc); B_dData_dTuple.f_Tuple3_t3_u1 = st; B_dData_dTuple.f_Tuple3_t3_u2 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__609; Base_dSource.f_Pos_posCol = dtb__610; Base_dSource.f_Pos_posOffset = dtb__611; Base_dSource.f_Pos_posEndOffset = dtb__612 } -> (if (dtb__610 = blockCol) then (match ((v_parseFixityOrDecl st) blockCol) with
  | Base_dDiag.C_Check_ErrC (dtb__613) -> (if recover then (let st2 = ((v_recoverDecl st) blockCol) in ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) st2) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__614; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__615; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__616 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__614; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__615; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__613, dtb__616)) }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiag.C_Check_ErrC (dtb__613)))
  | Base_dDiag.C_Check_OkC (dtb__617) -> (let pd = (B_dData_dTuple_dOps.v_firstOf dtb__617) in (let st1 = (B_dData_dTuple_dOps.v_secondOf dtb__617) in (let acc2 = ((v_addParsedDecl pd) acc) in (let verdict = ((v_blockStep blocks) pd) in (match (B_dData_dTuple_dOps.v_firstOf verdict) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (if recover then ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__619; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__620; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__621 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__619; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__620; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__618, dtb__621)) }))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_ErrC (dtb__618)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_parseDecls recover) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) else (if recover then ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) ((v_recoverDecl st) blockCol)) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__622; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__623; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__624 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__622; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__623; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (((v_declColumnDiag st) blockCol), dtb__624)) }))
  | _ -> failwith "DT: impossible branch"
))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedDeclAtColumn ((string_of_int blockCol)))) (string_of_int blockCol))))
  | _ -> failwith "DT: impossible branch"
))))

# 318 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceFile = (fun (recover : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseModDecl st)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match imp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__625; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__626 } -> (if (Frontend_dParser_dSupport.v_isEof st2) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__625; Frontend_dAst.f_SourceFile_sourceFileFixities = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileDecls = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__626; Frontend_dAst.f_SourceFile_sourceFileOpacity = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dSupport.v_peekPos st2) with
  | { Base_dSource.f_Pos_posLine = dtb__627; Base_dSource.f_Pos_posCol = dtb__628; Base_dSource.f_Pos_posOffset = dtb__629; Base_dSource.f_Pos_posEndOffset = dtb__630 } -> ((Base_dCommon.v_bind ((((((v_parseDecls recover) (Frontend_dParser_dSupport.v_stateFuel st2)) st2) dtb__628) v_emptyDeclAcc) v_emptyDeclBlock)) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__631; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__632; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__633 } -> (match dtb__631 with
  | { f_DeclAcc_declAccFixities = dtb__634; f_DeclAcc_declAccDecls = dtb__635; f_DeclAcc_declAccExports = dtb__636; f_DeclAcc_declAccOpacity = dtb__637 } -> (let sf = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__625; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__634; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__635; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__636; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__626; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__637 } in (if (Frontend_dParser_dSupport.v_isEof dtb__632) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__632 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__633 })) else (if recover then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__632 }; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__633) (B_dData_dList.C_List__x58__x58_ ((v_endOfInputDiag dtb__632), B_dData_dList.C_List_Nil))) })) else ((v_ps0 dtb__632) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfInput))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 91 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceCore = (fun (events : Frontend_dParser_dSupport.t_EventMode) (file : string) (source : string) -> (let nd_uscrut3 = (Frontend_dLexer.v_lexSourceWithComments source) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__638) -> (match dtb__638 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__639; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__640 } -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) dtb__639) Frontend_dParser_dSupport.C_ParseMode_PmTool) events) in (match ((v_parseSourceFile false) st0) with
  | Base_dDiag.C_Check_ErrC (dtb__641) -> (Base_dDiag.C_Check_ErrC (dtb__641))
  | Base_dDiag.C_Check_OkC (dtb__642) -> (Base_dDiag.C_Check_OkC ({ f_ParsedCore_pcSource = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__642)); f_ParsedCore_pcComments = dtb__640; f_ParsedCore_pcToks = dtb__639; f_ParsedCore_pcFin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__642)) }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__643) -> (Base_dDiag.C_Check_ErrC (dtb__643))
  | _ -> failwith "DT: impossible branch"
)))

# 108 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceDetailed = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dSupport.C_EventMode_EvFull) file) source) with
  | Base_dDiag.C_Check_ErrC (dtb__644) -> (Base_dDiag.C_Check_ErrC (dtb__644))
  | Base_dDiag.C_Check_OkC (dtb__645) -> (let events = (Frontend_dParser_dSupport.v_eventsOf (dtb__645).f_ParsedCore_pcFin) in (let toks = (((Frontend_dCst.v_lexTokensOf source) (dtb__645).f_ParsedCore_pcToks) (dtb__645).f_ParsedCore_pcComments) in (let cst = (((((((Frontend_dCst.v_nestToTreeWithSurface toks) events) ((Frontend_dCst.v_parenEntriesOf (dtb__645).f_ParsedCore_pcToks) events)) ((dtb__645).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_backtickShapes) ((dtb__645).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_sectionShapes) ((dtb__645).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_interpMultis) ((dtb__645).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_templateHoles) in (Base_dDiag.C_Check_OkC ({ f_ParsedSource_parsedFile = (Frontend_dAstView.v_ofTree cst); f_ParsedSource_parsedComments = (dtb__645).f_ParsedCore_pcComments; f_ParsedSource_parsedRawToks = (dtb__645).f_ParsedCore_pcToks; f_ParsedSource_parsedCst = cst; f_ParsedSource_parsedToks = toks })))))
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceWithComments = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dSupport.C_EventMode_EvNone) file) source) with
  | Base_dDiag.C_Check_ErrC (dtb__646) -> (Base_dDiag.C_Check_ErrC (dtb__646))
  | Base_dDiag.C_Check_OkC (dtb__647) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__647).f_ParsedCore_pcSource; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__647).f_ParsedCore_pcComments }))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSource = (fun (file : string) (source : string) -> (let nd_uscrut2 = ((v_parseSourceWithComments file) source) in (match nd_uscrut2 with
  | Base_dDiag.C_Check_OkC (dtb__648) -> (match dtb__648 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__649; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__650 } -> (Base_dDiag.C_Check_OkC (dtb__649))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__651) -> (Base_dDiag.C_Check_ErrC (dtb__651))
  | _ -> failwith "DT: impossible branch"
)))

# 3134 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecoveringTokens = (fun (file : string) (source : string) (mode : Frontend_dParser_dSupport.t_ParseMode) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) toks) mode) Frontend_dParser_dSupport.C_EventMode_EvLayout) in ((Base_dCommon.v_bind ((v_parseSourceFile true) st0)) (fun (p : ((Frontend_dAst.t_SourceFile, Frontend_dParser_dSupport.t_PState) B_dData_dTuple.t_Tuple2, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let fin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf p)) in (let events = (Frontend_dParser_dSupport.v_eventsOf fin) in (let parens = ((Frontend_dCst.v_parenEntriesOf toks) events) in (let holes = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) (fin).Frontend_dParser_dSupport.f_PState_templateHoles) in (let facts = ((((Frontend_dCst.v_fixityFactsOfParts parens) (fin).Frontend_dParser_dSupport.f_PState_backtickShapes) (fin).Frontend_dParser_dSupport.f_PState_sectionShapes) holes) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = facts }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))))))

# 3122 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecovering = (fun (file : string) (source : string) -> ((Base_dCommon.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((((v_parseSourceRecoveringTokens file) source) Frontend_dParser_dSupport.C_ParseMode_PmStrict) toks))))

# 65 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFile = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__652; f_ParsedSource_parsedComments = dtb__653; f_ParsedSource_parsedRawToks = dtb__654; f_ParsedSource_parsedCst = dtb__655; f_ParsedSource_parsedToks = dtb__656 } -> dtb__652
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedComments = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__657; f_ParsedSource_parsedComments = dtb__658; f_ParsedSource_parsedRawToks = dtb__659; f_ParsedSource_parsedCst = dtb__660; f_ParsedSource_parsedToks = dtb__661 } -> dtb__658
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedRawToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__662; f_ParsedSource_parsedComments = dtb__663; f_ParsedSource_parsedRawToks = dtb__664; f_ParsedSource_parsedCst = dtb__665; f_ParsedSource_parsedToks = dtb__666 } -> dtb__664
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedCst = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__667; f_ParsedSource_parsedComments = dtb__668; f_ParsedSource_parsedRawToks = dtb__669; f_ParsedSource_parsedCst = dtb__670; f_ParsedSource_parsedToks = dtb__671 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__672; f_ParsedSource_parsedComments = dtb__673; f_ParsedSource_parsedRawToks = dtb__674; f_ParsedSource_parsedCst = dtb__675; f_ParsedSource_parsedToks = dtb__676 } -> dtb__676
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcSource = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__677; f_ParsedCore_pcComments = dtb__678; f_ParsedCore_pcToks = dtb__679; f_ParsedCore_pcFin = dtb__680 } -> dtb__677
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcComments = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__681; f_ParsedCore_pcComments = dtb__682; f_ParsedCore_pcToks = dtb__683; f_ParsedCore_pcFin = dtb__684 } -> dtb__682
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcToks = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__685; f_ParsedCore_pcComments = dtb__686; f_ParsedCore_pcToks = dtb__687; f_ParsedCore_pcFin = dtb__688 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcFin = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__689; f_ParsedCore_pcComments = dtb__690; f_ParsedCore_pcToks = dtb__691; f_ParsedCore_pcFin = dtb__692 } -> dtb__692
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccFixities = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__693; f_DeclAcc_declAccDecls = dtb__694; f_DeclAcc_declAccExports = dtb__695; f_DeclAcc_declAccOpacity = dtb__696 } -> dtb__693
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccDecls = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__697; f_DeclAcc_declAccDecls = dtb__698; f_DeclAcc_declAccExports = dtb__699; f_DeclAcc_declAccOpacity = dtb__700 } -> dtb__698
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccExports = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__701; f_DeclAcc_declAccDecls = dtb__702; f_DeclAcc_declAccExports = dtb__703; f_DeclAcc_declAccOpacity = dtb__704 } -> dtb__703
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccOpacity = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__705; f_DeclAcc_declAccDecls = dtb__706; f_DeclAcc_declAccExports = dtb__707; f_DeclAcc_declAccOpacity = dtb__708 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFixity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__709; f_ParsedDecl_parsedDecl = dtb__710; f_ParsedDecl_parsedExport = dtb__711; f_ParsedDecl_parsedOpacity = dtb__712 } -> dtb__709
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedDecl = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__713; f_ParsedDecl_parsedDecl = dtb__714; f_ParsedDecl_parsedExport = dtb__715; f_ParsedDecl_parsedOpacity = dtb__716 } -> dtb__714
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedExport = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__717; f_ParsedDecl_parsedDecl = dtb__718; f_ParsedDecl_parsedExport = dtb__719; f_ParsedDecl_parsedOpacity = dtb__720 } -> dtb__719
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedOpacity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__721; f_ParsedDecl_parsedDecl = dtb__722; f_ParsedDecl_parsedExport = dtb__723; f_ParsedDecl_parsedOpacity = dtb__724 } -> dtb__724
  | _ -> failwith "DT: impossible branch"
))

# 168 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartId = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__725; f_DeclStart_declStartPos = dtb__726 } -> dtb__725
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartPos = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__727; f_DeclStart_declStartPos = dtb__728 } -> dtb__728
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shModDecl = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__729; f_SourceHeader_shImports = dtb__730; f_SourceHeader_shReexports = dtb__731 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shImports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__732; f_SourceHeader_shImports = dtb__733; f_SourceHeader_shReexports = dtb__734 } -> dtb__733
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shReexports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__735; f_SourceHeader_shImports = dtb__736; f_SourceHeader_shReexports = dtb__737 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpen = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__738; f_DeclBlock_dbClauses = dtb__739; f_DeclBlock_dbFirst = dtb__740; f_DeclBlock_dbResume = dtb__741 } -> dtb__738
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClauses = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__742; f_DeclBlock_dbClauses = dtb__743; f_DeclBlock_dbFirst = dtb__744; f_DeclBlock_dbResume = dtb__745 } -> dtb__743
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbFirst = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__746; f_DeclBlock_dbClauses = dtb__747; f_DeclBlock_dbFirst = dtb__748; f_DeclBlock_dbResume = dtb__749 } -> dtb__748
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbResume = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__750; f_DeclBlock_dbClauses = dtb__751; f_DeclBlock_dbFirst = dtb__752; f_DeclBlock_dbResume = dtb__753 } -> dtb__753
  | _ -> failwith "DT: impossible branch"
))

# 1060 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadName = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__754; f_ClassHead_classHeadParams = dtb__755; f_ClassHead_classHeadSupers = dtb__756 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 1061 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadParams = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__757; f_ClassHead_classHeadParams = dtb__758; f_ClassHead_classHeadSupers = dtb__759 } -> dtb__758
  | _ -> failwith "DT: impossible branch"
))

# 1062 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadSupers = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__760; f_ClassHead_classHeadParams = dtb__761; f_ClassHead_classHeadSupers = dtb__762 } -> dtb__762
  | _ -> failwith "DT: impossible branch"
))
