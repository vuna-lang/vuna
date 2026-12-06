open Vuna_runtime
type t_ParsedSource = { f_ParsedSource_parsedFile : Frontend_dAst.t_SourceFile; f_ParsedSource_parsedComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedSource_parsedRawToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedSource_parsedCst : Frontend_dCst.t_CstNode; f_ParsedSource_parsedToks : Frontend_dCst.t_CstToken B_dData_dList.t_List }
and t_ParsedCore = { f_ParsedCore_pcSource : Frontend_dAst.t_SourceFile; f_ParsedCore_pcComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedCore_pcToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedCore_pcFin : Frontend_dParser_dState.t_PState }
and t_DeclAcc = { f_DeclAcc_declAccFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_DeclAcc_declAccDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DeclAcc_declAccExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List; f_DeclAcc_declAccOpacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List; f_DeclAcc_declAccMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List }
and t_ParsedDecl = { f_ParsedDecl_parsedFixity : Frontend_dAst.t_FixityDecl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedDecl : Frontend_dAst.t_Decl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedExport : Frontend_dAst.t_ExportSpec B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedOpacity : Frontend_dAst.t_OpacitySpec B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedMacro : Frontend_dAst.t_MacroDecl B_dData_dMaybe.t_Maybe }
and t_DeclStart = { f_DeclStart_declStartId : int; f_DeclStart_declStartPos : Base_dLoc.t_Pos }
and t_SourceHeader = { f_SourceHeader_shModDecl : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe; f_SourceHeader_shImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_SourceHeader_shReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List }
and t_DeclBlock = { f_DeclBlock_dbOpen : string B_dData_dMaybe.t_Maybe; f_DeclBlock_dbClauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DeclBlock_dbFirst : (string, Base_dLoc.t_Span) B_dContainer_dHashMap.t_HashMap; f_DeclBlock_dbResume : bool }
and t_ClassHead = { f_ClassHead_classHeadName : string; f_ClassHead_classHeadParams : Frontend_dAst.t_ClassParam B_dData_dList.t_List; f_ClassHead_classHeadSupers : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_BindingItem = C_BindingItem_BISig of (string) * (Frontend_dAst.t_Expr B_dData_dList.t_List) * (Frontend_dAst.t_Expr) * (Frontend_dAst.t_NodeRef) | C_BindingItem_BIBind of (Frontend_dAst.t_Binding)
and t_HandleOp = C_HandleOp_HandleOp of (string) * (Frontend_dAst.t_Pat B_dData_dList.t_List) * (Frontend_dAst.t_NodeRef) * (Frontend_dAst.t_NodeRef) * (string) * (Frontend_dAst.t_Expr)
and t_HandleBlock = C_HandleBlock_HandleBlock of ((string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (t_HandleOp B_dData_dList.t_List)

# 22 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ps0 = (fun (st : Frontend_dParser_dState.t_PState) (e : Base_dErrorCatalog_dLexParse.t_PsError) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dParser_dState.v_tokSpan st)) e))

# 25 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ps1 = (fun (st : Frontend_dParser_dState.t_PState) (e : Base_dErrorCatalog_dLexParse.t_PsError) (a0 : string) -> (((Base_dErrorCatalog_dLexParse.v_psErr1At (Frontend_dParser_dState.v_tokSpan st)) e) a0))

# 30 "Vuna/Compiler/Frontend/Parser.vuna"
let v_psDiagAt = (fun (st : Frontend_dParser_dState.t_PState) (e : Base_dErrorCatalog_dLexParse.t_PsError) (args : string B_dData_dVec.t_Vec) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dParser_dState.v_tokSpan st))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg e) args)))

# 35 "Vuna/Compiler/Frontend/Parser.vuna"
let v_endOfInputDiag = (fun (st : Frontend_dParser_dState.t_PState) -> (((v_psDiagAt st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedEndOfInput) [||]))

# 48 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_dottedIdentRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : string) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) ".") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (seg : string) (st2 : Frontend_dParser_dState.t_PState) -> (((v_dottedIdentRest (fuel - 1)) st2) (String.concat "" [acc; "."; seg])))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 41 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectDottedIdent = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__0; Frontend_dLexer.f_PTok_ptokPos = dtb__1 } -> (match dtb__0 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__2) -> (((v_dottedIdentRest (Frontend_dParser_dState.v_stateFuel st)) (Frontend_dParser_dState.v_advance st)) dtb__2)
  | _ -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dParser_dState.v_tokSpan st)) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 159 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclAcc = { f_DeclAcc_declAccFixities = B_dData_dList.C_List_Nil; f_DeclAcc_declAccDecls = B_dData_dList.C_List_Nil; f_DeclAcc_declAccExports = B_dData_dList.C_List_Nil; f_DeclAcc_declAccOpacity = B_dData_dList.C_List_Nil; f_DeclAcc_declAccMacros = B_dData_dList.C_List_Nil }

# 175 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declRefAt = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) (end_ : Frontend_dParser_dState.t_PState) -> { Frontend_dAst.f_NodeRef_nodeRefId = (ds).f_DeclStart_declStartId; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) end_) })

# 182 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semModHead = (fun (mc0 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemModHead (dtb__3))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semImport = (fun (i : Frontend_dAst.t_Import) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemImport (i)))))

# 189 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semReexportImport = (fun (p : (Frontend_dAst.t_Import, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemReexportImport ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_secondOf p))))))

# 192 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExportNamespace = (fun (item : Frontend_dAst.t_ExportItem) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExportNamespace (item)))))

# 195 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExportItem = (fun (item : Frontend_dAst.t_ExportItem) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExportItem (item)))))

# 198 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semFixity = (fun (f : Frontend_dAst.t_FixityDecl) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemFixity (f)))))

# 201 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroDecl = (fun (m : Frontend_dAst.t_MacroDecl) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMacroDecl (m)))))

# 204 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semDecl = (fun (d : Frontend_dAst.t_Decl) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDecl (d, B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing)))))

# 207 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semParsedDecl = (fun (mc0 : t_ParsedDecl) -> (match mc0 with
  | { f_ParsedDecl_parsedFixity = dtb__4; f_ParsedDecl_parsedDecl = dtb__5; f_ParsedDecl_parsedExport = dtb__6; f_ParsedDecl_parsedOpacity = dtb__7; f_ParsedDecl_parsedMacro = dtb__8 } -> (match dtb__5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDecl (dtb__9, dtb__6, dtb__7))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semCtor = (fun (c : Frontend_dAst.t_Ctor) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemCtor (c)))))

# 214 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semField = (fun (f : Frontend_dAst.t_Field) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemField (f)))))

# 217 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMethod = (fun (m : Frontend_dAst.t_ClassMethod) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMethod (m)))))

# 220 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semBindingItem = (fun (mc0 : t_BindingItem) -> (match mc0 with
  | C_BindingItem_BIBind (dtb__10) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemBinding (dtb__10))))
  | C_BindingItem_BISig (dtb__11, dtb__12, dtb__13, dtb__14) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemBindingSig (dtb__11, dtb__12, dtb__13, dtb__14))))
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semAlt = (fun (a : Frontend_dAst.t_Alt) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemAlt (a)))))

# 227 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semExpr = (fun (e : Frontend_dAst.t_Expr) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemExpr (e)))))

# 230 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semPat = (fun (p : Frontend_dAst.t_Pat) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemPat (p)))))

# 233 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semDoStmt = (fun (s : Frontend_dAst.t_DoStmt) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemDoStmt (s)))))

# 242 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroNamed = (fun (arity : int) (n : string) -> (match (Frontend_dReserved.v_macroNameOf n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMacro (dtb__15, arity))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroAtom = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__16, dtb__17, dtb__18) -> (match dtb__16 with
  | Frontend_dAst.C_Expr_EVar (dtb__19, dtb__20) -> ((v_semMacroNamed (B_dData_dList.v_length dtb__17)) dtb__19)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__21, dtb__22) -> ((v_semMacroNamed 0) dtb__21)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 249 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleRet = (fun (_u : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) -> B_dData_dMaybe.C_Maybe_Nothing)

# 281 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerBudget = 4096

# 430 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportItemOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportMembers) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__23) -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, dtb__23, mc2))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, B_dData_dList.C_List_Nil, mc2))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (mc0, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespaceBody = (fun (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st1) "module")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st2)) (fun (name : string) (st3 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st3) "as") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st3) "as")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st4)) (fun (alias : string) (st5 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, (B_dData_dMaybe.C_Maybe_Just (alias)), { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st5) })); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, B_dData_dMaybe.C_Maybe_Nothing, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))

# 449 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespace = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semExportNamespace) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (v_parseExportNamespaceBody st0))))

# 480 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reexportPrefix = (fun (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> dtb__24
  | B_dData_dMaybe.C_Maybe_Nothing -> (imp).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Frontend/Parser.vuna"
let v_qualifyExportItem = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__25, dtb__26, dtb__27) -> (Frontend_dAst.C_ExportItem_XNamespace (dtb__25, dtb__26, dtb__27))
  | Frontend_dAst.C_ExportItem_XModule (dtb__28, dtb__29) -> (Frontend_dAst.C_ExportItem_XModule (dtb__28, dtb__29))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__30, dtb__31, dtb__32) -> (Frontend_dAst.C_ExportItem_XTypeSome ((String.concat "" [mc0; "."; dtb__30]), dtb__31, dtb__32))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__33, dtb__34) -> (Frontend_dAst.C_ExportItem_XTypeAll ((String.concat "" [mc0; "."; dtb__33]), dtb__34))
  | Frontend_dAst.C_ExportItem_XBare (dtb__35, dtb__36) -> (Frontend_dAst.C_ExportItem_XBare ((String.concat "" [mc0; "."; dtb__35]), dtb__36))
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAlias = (fun (start : Base_dLoc.t_Pos) (nid : int) (st : Frontend_dParser_dState.t_PState) (isQualified : bool) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st1) "as") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st1) "as")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st2)) (fun (alias : string) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = (B_dData_dMaybe.C_Maybe_Just (alias)); Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) start) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) start) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 461 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAfterKeyword = (fun (start : Base_dLoc.t_Pos) (nid : int) (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st) "qualified") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "qualified")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((((v_parseImportAlias start) nid) st1) true))) else ((((v_parseImportAlias start) nid) st) false)))

# 496 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpecBody = (fun (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "import")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseImportAfterKeyword (Frontend_dParser_dState.v_peekPos st)) (st).Frontend_dParser_dState.f_PState_openNodeId) st1))))

# 493 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpec = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semImport) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (v_parseImportSpecBody st0))))

# 558 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclBlock = { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_DeclBlock_dbResume = false }

# 562 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbMarkResume = (fun (b : t_DeclBlock) -> { b with f_DeclBlock_dbResume = true })

# 565 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClose = (fun (b : t_DeclBlock) -> { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 569 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpenAt = (fun (n : string) (sp : Base_dLoc.t_Span) (b : t_DeclBlock) -> (let first2 = (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) then (b).f_DeclBlock_dbFirst else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) sp) (b).f_DeclBlock_dbFirst)) in { f_DeclBlock_dbOpen = (B_dData_dMaybe.C_Maybe_Just (n)); f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = first2; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume }))

# 575 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbAddClause = (fun (b : t_DeclBlock) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> { f_DeclBlock_dbOpen = (b).f_DeclBlock_dbOpen; f_DeclBlock_dbClauses = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = pats; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (b).f_DeclBlock_dbClauses)); f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 578 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyNullary = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (match dtb__39 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_anyNullary dtb__38)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_findShadow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (if ((Frontend_dAst.v_clauseSubsumedBy dtb__43) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__44)) else ((v_findShadow dtb__42) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shadowDiag = (fun (n : string) (sp : Base_dLoc.t_Span) (firstSp : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiagnostic.f_Label_labelText = "an earlier clause already matches these values"; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelSecondary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_ClauseShadowed (n))) (((dtp_arrayInsertAt [||]) 0) n)))))

# 589 "Vuna/Compiler/Frontend/Parser.vuna"
let v_clauseVerdict = (fun (mc0 : t_DeclBlock) (mc1 : string) (mc2 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (if (v_anyNullary (mc0).f_DeclBlock_dbClauses) then (B_dData_dMaybe.C_Maybe_Just (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (mc3)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_DefinitionDuplicate (mc1))) (((dtp_arrayInsertAt [||]) 0) mc1))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (match ((v_findShadow (mc0).f_DeclBlock_dbClauses) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (B_dData_dMaybe.C_Maybe_Just ((((v_shadowDiag mc1) mc3) dtb__45)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
))

# 612 "Vuna/Compiler/Frontend/Parser.vuna"
let v_notAdjacentDiag = (fun (n : string) (sp : Base_dLoc.t_Span) (firstSp : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiagnostic.f_Label_labelText = "the definition starts here"; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelSecondary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_ClauseNotAdjacent (n))) (((dtp_arrayInsertAt [||]) 0) n)))))

# 606 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reopenDiag = (fun (b : t_DeclBlock) (n : string) (sp : Base_dLoc.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (B_dData_dMaybe.C_Maybe_Just ((((v_notAdjacentDiag n) sp) dtb__46)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockFun = (fun (b : t_DeclBlock) (n : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (if (dtb__47 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_clauseVerdict b) n) pats) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbAddClause b) pats) sp) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) }
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockSig = (fun (b : t_DeclBlock) (n : string) (sp : Base_dLoc.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (if (dtb__48 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = b } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) b) }
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStepRaw = (fun (mc0 : t_DeclBlock) (mc1 : t_ParsedDecl) -> (match mc1 with
  | { f_ParsedDecl_parsedFixity = dtb__49; f_ParsedDecl_parsedDecl = dtb__50; f_ParsedDecl_parsedExport = dtb__51; f_ParsedDecl_parsedOpacity = dtb__52; f_ParsedDecl_parsedMacro = dtb__53 } -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__53 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (match dtb__57 with
  | Frontend_dAst.C_Decl_DSig (dtb__58, dtb__59, dtb__60, dtb__61) -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_blockSig mc0) dtb__58) (Frontend_dAst.v_nodeRefSpan dtb__61))
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DFun (dtb__64, dtb__65, dtb__66, dtb__67) -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_blockFun mc0) dtb__64) dtb__65) (Frontend_dAst.v_nodeRefSpan dtb__67))
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStep = (fun (b : t_DeclBlock) (pd : t_ParsedDecl) -> (match ((v_blockStepRaw b) pd) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__73; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__74 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (b).f_DeclBlock_dbResume then B_dData_dMaybe.C_Maybe_Nothing else dtb__73); B_dData_dTuple.f_Tuple2_t2_u1 = { dtb__74 with f_DeclBlock_dbResume = false } }
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declColumnDiag = (fun (st : Frontend_dParser_dState.t_PState) (blockCol : int) -> (let col = (string_of_int blockCol) in (((v_psDiagAt st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedDeclAtColumn (col))) (((dtp_arrayInsertAt [||]) 0) col))))

# 715 "Vuna/Compiler/Frontend/Parser.vuna"
let v_addParsedDecl = (fun (mc0 : t_ParsedDecl) (mc1 : t_DeclAcc) -> (match mc0 with
  | { f_ParsedDecl_parsedFixity = dtb__75; f_ParsedDecl_parsedDecl = dtb__76; f_ParsedDecl_parsedExport = dtb__77; f_ParsedDecl_parsedOpacity = dtb__78; f_ParsedDecl_parsedMacro = dtb__79 } -> (match mc1 with
  | { f_DeclAcc_declAccFixities = dtb__80; f_DeclAcc_declAccDecls = dtb__81; f_DeclAcc_declAccExports = dtb__82; f_DeclAcc_declAccOpacity = dtb__83; f_DeclAcc_declAccMacros = dtb__84 } -> (let fixities2 = (match dtb__75 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__80))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__80
  | _ -> failwith "DT: impossible branch"
) in (let decls2 = (match dtb__76 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__81))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__81
  | _ -> failwith "DT: impossible branch"
) in (let exports2 = (match dtb__77 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__82))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__82
  | _ -> failwith "DT: impossible branch"
) in (let opacity2 = (match dtb__78 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__83))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__83
  | _ -> failwith "DT: impossible branch"
) in (let macros2 = (match dtb__79 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__84))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__84
  | _ -> failwith "DT: impossible branch"
) in { f_DeclAcc_declAccFixities = fixities2; f_DeclAcc_declAccDecls = decls2; f_DeclAcc_declAccExports = exports2; f_DeclAcc_declAccOpacity = opacity2; f_DeclAcc_declAccMacros = macros2 })))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reverseDeclAcc = (fun (mc0 : t_DeclAcc) -> (match mc0 with
  | { f_DeclAcc_declAccFixities = dtb__90; f_DeclAcc_declAccDecls = dtb__91; f_DeclAcc_declAccExports = dtb__92; f_DeclAcc_declAccOpacity = dtb__93; f_DeclAcc_declAccMacros = dtb__94 } -> { f_DeclAcc_declAccFixities = (B_dData_dList.v_reverse dtb__90); f_DeclAcc_declAccDecls = (B_dData_dList.v_reverse dtb__91); f_DeclAcc_declAccExports = (B_dData_dList.v_reverse dtb__92); f_DeclAcc_declAccOpacity = (B_dData_dList.v_reverse dtb__93); f_DeclAcc_declAccMacros = (B_dData_dList.v_reverse dtb__94) }
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Frontend/Parser.vuna"
let v_closesBracket = (fun (mc0 : Frontend_dLexer.t_Tok) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__95) -> (if (dtb__95 = ")") then true else (if (dtb__95 = "]") then true else (if (dtb__95 = "}") then true else false)))
  | _ -> false
))

# 770 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartsAt = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) (mc2 : int) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__96; Frontend_dLexer.f_PTok_ptokPos = dtb__97 } -> (if (if (mc0 = 0) then ((Base_dLoc.v_posCol dtb__97) = mc2) else false) then (B_dData_dBool.v_not (v_closesBracket dtb__96)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declDepthAfter = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__98; Frontend_dLexer.f_PTok_ptokPos = dtb__99 } -> (match ((Frontend_dParser_dState.v_tokBracketStep dtb__98) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> dtb__100
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_skipToDeclLine = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (if (((v_declStartsAt mc2) dtb__101) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102)) else (((v_skipToDeclLine dtb__102) mc1) ((v_declDepthAfter mc2) dtb__101)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Frontend/Parser.vuna"
let v_skipPastDeclStart = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (((v_skipToDeclLine dtb__104) mc1) 0)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Frontend/Parser.vuna"
let v_recoverDecl = (fun (st : Frontend_dParser_dState.t_PState) (blockCol : int) -> (let rest = ((v_skipPastDeclStart (st).Frontend_dParser_dState.f_PState_toksOf) blockCol) in (let skipped = (bi_natSub (B_dData_dList.v_length (st).Frontend_dParser_dState.f_PState_toksOf) (B_dData_dList.v_length rest)) in { st with Frontend_dParser_dState.f_PState_toksOf = rest; Frontend_dParser_dState.f_PState_toksLeft = (B_dData_dList.v_length rest); Frontend_dParser_dState.f_PState_tokIndex = ((st).Frontend_dParser_dState.f_PState_tokIndex + skipped) })))

# 824 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportMarkerFollows = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__105; Frontend_dLexer.f_PTok_ptokPos = dtb__106 } -> (match dtb__105 with
  | Frontend_dLexer.C_Tok_TKw (dtb__107) -> (if (dtb__107 = "data") then true else (if (dtb__107 = "newtype") then true else (if (dtb__107 = "record") then true else (if (dtb__107 = "class") then true else (if (dtb__107 = "axiom") then true else (if (dtb__107 = "extern") then true else (if (dtb__107 = "linear") then true else (if (dtb__107 = "opaque") then true else (if (dtb__107 = "transparent") then true else (if (dtb__107 = "import") then true else false))))))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__108) -> (if (dtb__108 = ":") then false else true)
  | Frontend_dLexer.C_Tok_TIdent (dtb__109) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 818 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportStart = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__110; Frontend_dLexer.f_PTok_ptokPos = dtb__111 } -> (match dtb__110 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__112) -> (if (dtb__112 = "export") then (v_exportMarkerFollows (Frontend_dParser_dState.v_advance st)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 843 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityStart = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__113; Frontend_dLexer.f_PTok_ptokPos = dtb__114 } -> (match dtb__113 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__115) -> (if (dtb__115 = "abstract") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__116) -> (if (dtb__116 = "opaque") then true else (if (dtb__116 = "transparent") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 903 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityGiven = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 907 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacitySpecOf = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (mc1 : string) (mc2 : Base_dLoc.t_Span) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = mc1; Frontend_dAst.f_OpacitySpec_opacityKind = dtb__118; Frontend_dAst.f_OpacitySpec_opacitySpan = mc2 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_classSupersFollowGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__121; Frontend_dLexer.f_PTok_ptokPos = dtb__122 } -> (let nd_uscrut7 = dtb__121 in (match nd_uscrut7 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__123) -> ((v_classSupersFollowGo mc0) dtb__120)
  | Frontend_dLexer.C_Tok_TEof -> ((v_classSupersFollowGo mc0) dtb__120)
  | Frontend_dLexer.C_Tok_TSym (dtb__124) -> (if (dtb__124 = "=>") then (mc0 = 0) else (if (dtb__124 = "(") then ((v_classSupersFollowGo (mc0 + 1)) dtb__120) else (if (dtb__124 = ")") then ((v_classSupersFollowGo (if (mc0 > 0) then (mc0 - 1) else 0)) dtb__120) else ((v_classSupersFollowGo mc0) dtb__120))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__125, dtb__126, dtb__127) -> ((v_classSupersFollowGo mc0) dtb__120)
  | Frontend_dLexer.C_Tok_TStr (dtb__128) -> ((v_classSupersFollowGo mc0) dtb__120)
  | Frontend_dLexer.C_Tok_TInt (dtb__129) -> ((v_classSupersFollowGo mc0) dtb__120)
  | Frontend_dLexer.C_Tok_TKw (dtb__130) -> (if (dtb__130 = "where") then false else ((v_classSupersFollowGo mc0) dtb__120))
  | Frontend_dLexer.C_Tok_TIdent (dtb__131) -> ((v_classSupersFollowGo mc0) dtb__120)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1094 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classSupersFollow = (fun (st : Frontend_dParser_dState.t_PState) -> ((v_classSupersFollowGo 0) (st).Frontend_dParser_dState.f_PState_toksOf))

# 1141 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parenIsMemberList = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok (Frontend_dParser_dState.v_advance st)) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__132; Frontend_dLexer.f_PTok_ptokPos = dtb__133 } -> (match dtb__132 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__134) -> (let nd_uscrut5 = (Frontend_dParser_dState.v_peekTok (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st))) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__135; Frontend_dLexer.f_PTok_ptokPos = dtb__136 } -> (match dtb__135 with
  | Frontend_dLexer.C_Tok_TSym (dtb__137) -> (if (dtb__137 = ",") then true else (if (dtb__137 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dLexer.C_Tok_TSym (dtb__138) -> (if (dtb__138 = "..") then true else (if (dtb__138 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1180 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMacroParams = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__139; Frontend_dLexer.f_PTok_ptokPos = dtb__140 } -> (match dtb__139 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__141) -> (((v_parseMacroParams (fuel - 1)) (Frontend_dParser_dState.v_advance st)) (B_dData_dList.C_List__x58__x58_ (dtb__141, acc)))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1191 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectDeclName = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__142; Frontend_dLexer.f_PTok_ptokPos = dtb__143 } -> (match dtb__142 with
  | Frontend_dLexer.C_Tok_TSym (dtb__144) -> (if (dtb__144 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dState.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> (match dtb__145 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__146; Frontend_dLexer.f_PTok_ptokPos = dtb__147 } -> (match dtb__146 with
  | Frontend_dLexer.C_Tok_TSym (dtb__148) -> (if (Frontend_dParser_dState.v_isReservedValueName dtb__148) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator") else (let nd_uscrut11 = ((Frontend_dParser_dState.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (match dtb__149 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__150; Frontend_dLexer.f_PTok_ptokPos = dtb__151 } -> (match dtb__150 with
  | Frontend_dLexer.C_Tok_TSym (dtb__152) -> (if (dtb__152 = ")") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st))) })) else (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator"))
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator")
)))
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator")
)) else (if (Frontend_dParser_dState.v_isReservedValueName dtb__144) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__144; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__153) -> (v_expectDottedIdent st)
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 421 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMemberNames = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step ((v_parseMemberNames (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 415 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportMembers = (fun (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ")") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else (if ((Frontend_dParser_dState.v_atSym st1) "..") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "..")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMAll; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCheck.v_step ((v_parseMemberNames (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportMembers_EMOnly (names)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 395 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItem = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__154; Frontend_dLexer.f_PTok_ptokPos = dtb__155 } -> (match dtb__154 with
  | Frontend_dLexer.C_Tok_TSym (dtb__156) -> (if (Frontend_dParser_dState.v_isReservedValueName dtb__156) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExportItem) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (dtb__156, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__157) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "(") then ((Base_dCheck.v_step (v_parseExportMembers st1)) (fun (members : Frontend_dAst.t_ExportMembers) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_exportItemOf name) members) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TKw (dtb__158) -> (if (dtb__158 = "module") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XModule (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExportItem))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExportItem)
)
  | _ -> failwith "DT: impossible branch"
)))

# 386 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItemAt = (fun (mc0 : bool) (mc1 : Frontend_dParser_dState.t_PState) -> (if mc0 then ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstExportItemKind) v_semExportItem) mc1) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseExportItem st0)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExportItemRef { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf mc1) st1) }) item); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))) else (v_parseExportItem mc1)))

# 377 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseExportItemsFrom = (fun (anchored : bool) (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseExportItemAt anchored) st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step (((v_parseExportItemsFrom anchored) (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 371 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItems = (fun (anchored : bool) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ")") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else (((v_parseExportItemsFrom anchored) (Frontend_dParser_dState.v_stateFuel st1)) st1)))))

# 360 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDeclBody = (fun (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st) "module") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st2) "(") then ((Base_dCheck.v_step ((v_parseExportItems true) st2)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = true; Frontend_dAst.f_ModDecl_modDeclExportItems = items; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = false; Frontend_dAst.f_ModDecl_modDeclExportItems = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 353 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDecl = (fun (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st) "module") then ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstModHeadKind) v_semModHead) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (v_parseModDeclBody st0))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 470 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseReexportTail = (fun (imp : Frontend_dAst.t_Import) (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st) "(") then ((Base_dCheck.v_step ((v_parseExportItems false) st)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map (v_qualifyExportItem (v_reexportPrefix imp))) items) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 441 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImportBody = (fun (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st1) "import") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st1) "import")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseImportAfterKeyword (Frontend_dParser_dState.v_peekPos st)) (st).Frontend_dParser_dState.f_PState_openNodeId) st2)) (fun (imp : Frontend_dAst.t_Import) (st3 : Frontend_dParser_dState.t_PState) -> ((v_parseReexportTail imp) st3))))) else ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)))))

# 437 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImport = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semReexportImport) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (v_parseExportImportBody st0))))

# 1153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOptionalMembers = (fun (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st) "(") then (v_parseExportMembers st) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1136 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExportMembers = (fun (st : Frontend_dParser_dState.t_PState) -> (v_parseOptionalMembers st))

# 1212 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectFixityLevel = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__159; Frontend_dLexer.f_PTok_ptokPos = dtb__160 } -> (match dtb__159 with
  | Frontend_dLexer.C_Tok_TInt (dtb__161) -> (if (if (dtb__161 >= 0) then (dtb__161 <= 9) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_FixityLevelRange))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedFixityLevel)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1220 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectOpName = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__162; Frontend_dLexer.f_PTok_ptokPos = dtb__163 } -> (match dtb__162 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__164) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isReservedValueName name) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TSym (dtb__165) -> (if (Frontend_dParser_dState.v_isReservedValueName dtb__165) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })))
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)))

# 1162 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (assoc : int) (kwPos : Base_dLoc.t_Pos) (nid : int) -> ((Base_dCheck.v_step (v_expectFixityLevel (Frontend_dParser_dState.v_advance st))) (fun (level : int) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectOpName st1)) (fun (op : string) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_FixityDecl_fixityOp = op; Frontend_dAst.f_FixityDecl_fixityLevel = level; Frontend_dAst.f_FixityDecl_fixityAssoc = assoc; Frontend_dAst.f_FixityDecl_fixityRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) kwPos) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 1158 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDecl = (fun (st : Frontend_dParser_dState.t_PState) (assoc : int) (kwPos : Base_dLoc.t_Pos) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstFixityKind) v_semFixity) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((((v_parseFixityDeclBody st0) assoc) kwPos) (st0).Frontend_dParser_dState.f_PState_openNodeId))))

# 1302 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rejectCtxSuffix = (fun (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st) "=>") then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ConstraintUnsupportedHere) else (Base_dDiagnostic.C_Check_OkC (st))))

# 1497 "Vuna/Compiler/Frontend/Parser.vuna"
let v_localFunMerge = (fun (mc0 : string) (mc1 : Frontend_dAst.t_BindingValue) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match (dtb__166).Frontend_dAst.f_Binding_bindPat with
  | Frontend_dAst.C_Pat_PVar (dtb__168, dtb__169) -> (if (dtb__168 = mc0) then (match (dtb__166).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__170) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__171) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__168, dtb__169)); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_append dtb__170) dtb__171))); Frontend_dAst.f_Binding_bindSig = (dtb__166).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__166).Frontend_dAst.f_Binding_bindRef }, dtb__167))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1514 "Vuna/Compiler/Frontend/Parser.vuna"
let v_patBoundName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PVar (dtb__172, dtb__173) -> dtb__172
  | _ -> ""
))

# 1518 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingSigOf = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__176; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__177; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__178; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__179 } -> (if (dtb__176 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__178; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__179 })) else ((v_bindingSigOf mc0) dtb__175))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1523 "Vuna/Compiler/Frontend/Parser.vuna"
let v_hasBindingSig = (fun (name : string) (sigs : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match ((v_bindingSigOf name) sigs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1529 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstDanglingSig = (fun (mc0 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__181 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__183; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__184; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__185; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__186 } -> (if ((B_dData_dList.v_memName dtb__183) mc1) then ((v_firstDanglingSig dtb__182) mc1) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__186 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1458 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingBindsGo = (fun (mc0 : t_BindingItem B_dData_dList.t_List) (mc1 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (match dtb__187 with
  | C_BindingItem_BISig (dtb__189, dtb__190, dtb__191, dtb__192) -> (if ((B_dData_dList.v_memName dtb__189) mc2) then (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__192))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_WhereSigBeforeClause (dtb__189))) (((dtp_arrayInsertAt [||]) 0) dtb__189))))) else (if ((v_hasBindingSig dtb__189) mc1) then (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__192))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_WhereSigDuplicate (dtb__189))) (((dtp_arrayInsertAt [||]) 0) dtb__189))))) else ((((v_bindingBindsGo dtb__188) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__189; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__190; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__191; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__192 }, mc1))) mc2) mc3)))
  | C_BindingItem_BIBind (dtb__193) -> (match (((v_localFunMerge (v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat)) (dtb__193).Frontend_dAst.f_Binding_bindValue) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> ((((v_bindingBindsGo dtb__188) mc1) mc2) dtb__194)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = ((v_bindingSigOf (v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat)) mc1) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_bindingBindsGo dtb__188) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__193, mc3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match dtb__195 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__196; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__197; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__198 } -> (if ((B_dData_dList.v_memName (v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat)) mc2) then (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__198))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_WhereSigMultiClause ((v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat)))) (((dtp_arrayInsertAt [||]) 0) (v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat)))))) else ((((v_bindingBindsGo dtb__188) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__193).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__193).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = (dtb__193).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = dtb__196; Frontend_dAst.f_BindingSig_sigType = dtb__197; Frontend_dAst.f_BindingSig_sigRef = dtb__198 })); Frontend_dAst.f_Binding_bindRef = (dtb__193).Frontend_dAst.f_Binding_bindRef }, mc3))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let nd_uscrut5 = ((v_firstDanglingSig (B_dData_dList.v_reverse mc1)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__201))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg (Base_dErrorCatalog_dLexParse.C_PsError_WhereSigNoDef (dtb__200))) (((dtp_arrayInsertAt [||]) 0) dtb__200)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1455 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindingItemsToBinds = (fun (items : t_BindingItem B_dData_dList.t_List) -> ((((v_bindingBindsGo items) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1609 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactAtomStarts = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__202; Frontend_dLexer.f_PTok_ptokPos = dtb__203 } -> (match dtb__202 with
  | Frontend_dLexer.C_Tok_TSym (dtb__204) -> (if (dtb__204 = "(") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__205) -> (if (dtb__205 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TIdent (dtb__206) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1617 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactFamilyTy = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (mc0, mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc2)), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, mc2)))) mc1), mc2))
))

# 1621 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactArrow = (fun (ref : Frontend_dAst.t_NodeRef) (a : Frontend_dAst.t_Expr) (b : Frontend_dAst.t_Expr) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("->", ref)), (B_dData_dList.C_List__x58__x58_ (a, (B_dData_dList.C_List__x58__x58_ (b, B_dData_dList.C_List_Nil)))), ref)))

# 1624 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_compactCtorTy = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (((v_compactArrow mc0) dtb__207) (((v_compactCtorTy mc0) dtb__208) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1725 "Vuna/Compiler/Frontend/Parser.vuna"
let v_atIdentName = (fun (st : Frontend_dParser_dState.t_PState) (name : string) -> (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__209; Frontend_dLexer.f_PTok_ptokPos = dtb__210 } -> (match dtb__209 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__211) -> (dtb__211 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 509 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseImports = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atKw st) "import") then ((Base_dCheck.v_step (v_parseImportSpec st)) (fun (imp : Frontend_dAst.t_Import) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (imp, dtb__212)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dState.v_atKw (Frontend_dParser_dState.v_advance st)) "import") else false) then ((Base_dCheck.v_step (v_parseExportImport st)) (fun (p : (Frontend_dAst.t_Import, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dState.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> ((Base_dCheck.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__217 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__216)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__215) dtb__217) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dState.v_atKw (Frontend_dParser_dState.v_advance st)) "module") else false) then ((Base_dCheck.v_step (v_parseExportNamespace st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (item, dtb__219)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))))

# 272 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderRun = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dState.v_mkState file) source) toks) Frontend_dParser_dState.C_ParseMode_PmStrict) Frontend_dParser_dState.C_EventMode_EvNone) in ((Base_dCheck.v_step (v_parseModDecl st0)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseImports (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_SourceHeader_shModDecl = hdr; f_SourceHeader_shImports = (B_dData_dTuple_dOps.v_firstOf imp); f_SourceHeader_shReexports = (B_dData_dTuple_dOps.v_secondOf imp) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 264 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderTokens = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match (((v_parseHeaderRun file) source) toks) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__220) -> (Base_dDiagnostic.C_Check_ErrC (dtb__220))
  | Base_dDiagnostic.C_Check_OkC (dtb__221) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__221)))
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerAttempt = (fun (budget : int) (file : string) (source : string) -> (let nd_uscrut3 = (((Frontend_dLexer.v_lexCharsUpTo budget) (Frontend_dLexer.v_sourceFuel source)) (Frontend_dLexer.v_charsStart source)) in (match nd_uscrut3 with
  | Base_dDiagnostic.C_Check_OkC (dtb__222) -> (match dtb__222 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__224 } -> (match (((v_parseHeaderRun file) source) dtb__223) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__225) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_Check_ErrC (dtb__225)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__224 }
  | Base_dDiagnostic.C_Check_OkC (dtb__226) -> (let st = (B_dData_dTuple_dOps.v_secondOf dtb__226) in (if (if dtb__224 then ((st).Frontend_dParser_dState.f_PState_toksLeft < 2) else false) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__226))); B_dData_dTuple.f_Tuple2_t2_u1 = true } else { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__226))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__227) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_Check_ErrC (dtb__227)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
)))

# 296 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_headerAttempts = (fun (budget : int) (remaining : int) (file : string) (source : string) -> (match (((v_headerAttempt budget) file) source) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__228; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__229 } -> (if (if (if dtb__229 then (budget < (String.length source)) else false) then (remaining > 0) else false) then ((((v_headerAttempts (budget * 2)) (remaining - 1)) file) source) else dtb__228)
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSourceWith = (fun (budget0 : int) (file : string) (source : string) -> ((((v_headerAttempts (if (budget0 <= 0) then 1 else budget0)) 64) file) source))

# 285 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSource = (v_parseHeaderSourceWith v_headerBudget)

# 1749 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDerivingNames = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step ((v_parseDerivingNames (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1743 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDerivingParens = (fun (via : bool) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ")") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else ((Base_dCheck.v_step ((v_parseDerivingNames (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = names; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1733 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeriving = (fun (st : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st) "deriving") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "deriving")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((v_atIdentName st1) "via") then ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st2)) (fun (fld : string) (st3 : Frontend_dParser_dState.t_PState) -> (if (fld = "field") then ((v_parseDerivingParens true) st3) else (((v_ps1 st2) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("field"))) "field")))))) else ((v_parseDerivingParens false) st1)))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1863 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_innermostPiCod = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__230, dtb__231, dtb__232, dtb__233, dtb__234, dtb__235) -> (v_innermostPiCod dtb__234)
  | _ -> mc0
))

# 1867 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_replacePiCod = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__236, dtb__237, dtb__238, dtb__239, dtb__240, dtb__241) -> (Frontend_dAst.C_Expr_EPi (dtb__236, dtb__237, dtb__238, dtb__239, ((v_replacePiCod dtb__240) mc1), dtb__241))
  | _ -> mc1
))

# 1858 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ctxThenSplit = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__242, dtb__243, dtb__244, dtb__245, dtb__246, dtb__247) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((v_innermostPiCod (Frontend_dAst.C_Expr_EPi (dtb__242, dtb__243, dtb__244, dtb__245, dtb__246, dtb__247))), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_replacePiCod (Frontend_dAst.C_Expr_EPi (dtb__242, dtb__243, dtb__244, dtb__245, dtb__246, dtb__247))) mc1) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 1924 "Vuna/Compiler/Frontend/Parser.vuna"
let v_instanceMethodStart = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__248; Frontend_dLexer.f_PTok_ptokPos = dtb__249 } -> (match dtb__248 with
  | Frontend_dLexer.C_Tok_TSym (dtb__250) -> (if (dtb__250 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dState.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (match dtb__251 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__252; Frontend_dLexer.f_PTok_ptokPos = dtb__253 } -> (match dtb__252 with
  | Frontend_dLexer.C_Tok_TSym (dtb__254) -> (let nd_uscrut11 = ((Frontend_dParser_dState.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (match dtb__255 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__256; Frontend_dLexer.f_PTok_ptokPos = dtb__257 } -> (match dtb__256 with
  | Frontend_dLexer.C_Tok_TSym (dtb__258) -> (if (dtb__258 = ")") then (B_dData_dBool.v_not (Frontend_dParser_dState.v_isReservedValueName dtb__254)) else false)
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
)) else (B_dData_dBool.v_not (Frontend_dParser_dState.v_isReservedValueName dtb__250)))
  | Frontend_dLexer.C_Tok_TIdent (dtb__259) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1938 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseParams = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__260; Frontend_dLexer.f_PTok_ptokPos = dtb__261 } -> (match dtb__260 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__262) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseParams (fuel - 1)) st1)) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2097 "Vuna/Compiler/Frontend/Parser.vuna"
let v_spanFromExpr = (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (let sp = (Frontend_dAst.v_exprSpan e) in (let p1 = (Frontend_dParser_dState.v_lastPos st2) in { Base_dLoc.f_Span_spanFile = (sp).Base_dLoc.f_Span_spanFile; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_spanStartLine sp); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_spanStartCol sp); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine p1); Base_dLoc.f_Span_spanEndCol = (Frontend_dParser_dState.v_lastEndCol p1); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_spanStartOffset sp); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posEndOffset p1) })))

# 2163 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_dottedNameTextRest = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> (if (Frontend_dLexer.v_isIdentChar dtb__263) then (v_dottedNameTextRest dtb__264) else (if (dtb__263 = 46) then (v_dottedNameTextDot dtb__264) else false))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 2171 "Vuna/Compiler/Frontend/Parser.vuna"
and v_dottedNameTextDot = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (if (Frontend_dLexer.v_isIdentStart dtb__265) then (v_dottedNameTextRest dtb__266) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2156 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dottedNameText = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__267, dtb__268) -> (if (Frontend_dLexer.v_isIdentStart dtb__267) then (v_dottedNameTextRest dtb__268) else false)
  | _ -> failwith "DT: impossible branch"
))

# 2134 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldSuffix = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) ".") then (match base with
  | Frontend_dAst.C_Expr_EVar (dtb__269, dtb__270) -> (if (v_dottedNameText dtb__269) then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseFieldSuffix (fuel - 1)) st2) (Frontend_dAst.C_Expr_EVar ((String.concat "" [dtb__269; "."; fname]), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2))))))))) else (((v_parsePostfixField fuel) st) base))
  | _ -> (((v_parsePostfixField fuel) st) base)
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2146 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePostfixField = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseFieldSuffix (fuel - 1)) st2) (Frontend_dAst.C_Expr_EField (base, fname, (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2)))))))))))

# 2178 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroBangAt = (fun (st : Frontend_dParser_dState.t_PState) (start : Base_dLoc.t_Pos) (name : string) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__271; Frontend_dLexer.f_PTok_ptokPos = dtb__272 } -> (match dtb__271 with
  | Frontend_dLexer.C_Tok_TSym (dtb__273) -> (if (dtb__273 = "!") then (if ((Base_dLoc.v_posLine dtb__272) = (Base_dLoc.v_posLine start)) then ((Base_dLoc.v_posCol dtb__272) = ((Base_dLoc.v_posCol start) + (String.length name))) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2185 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroAtom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Base_dLoc.t_Span) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3)))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3))), mc1, (Frontend_dAst.v_detachedNodeRef mc2)))
))

# 2291 "Vuna/Compiler/Frontend/Parser.vuna"
let v_holeSpan = (fun (mc0 : string) (mc1 : Base_dLoc.t_Pos) -> (match mc1 with
  | { Base_dLoc.f_Pos_posLine = dtb__274; Base_dLoc.f_Pos_posCol = dtb__275; Base_dLoc.f_Pos_posOffset = dtb__276; Base_dLoc.f_Pos_posEndOffset = dtb__277 } -> { Base_dLoc.f_Span_spanFile = mc0; Base_dLoc.f_Span_spanStartLine = dtb__274; Base_dLoc.f_Span_spanStartCol = dtb__275; Base_dLoc.f_Span_spanEndLine = dtb__274; Base_dLoc.f_Span_spanEndCol = dtb__275; Base_dLoc.f_Span_spanStartOffset = dtb__276; Base_dLoc.f_Span_spanEndOffset = dtb__276 }
  | _ -> failwith "DT: impossible branch"
))

# 2295 "Vuna/Compiler/Frontend/Parser.vuna"
let v_toksFuel = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (Frontend_dParser_dState.v_stateFuelFor (B_dData_dList.v_length toks)))

# 2299 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_textPartsOf = (fun (mc0 : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match dtb__278 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__280) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_TmplPart_TPText (dtb__281) -> (match (v_textPartsOf dtb__279) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__281 ^ dtb__282)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (""))
  | _ -> failwith "DT: impossible branch"
))

# 2335 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTupleExprs = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (match dtb__284 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__283))
  | _ -> (match (Base_dTupleArity.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__285))), (Frontend_dAst.v_detachedNodeRef mc0))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dLexParse.v_psErr1At mc0) (Base_dErrorCatalog_dLexParse.C_PsError_TupleTooManyElements ((string_of_int Base_dTupleArity.v_maxTupleArity)))) (string_of_int Base_dTupleArity.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 2376 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionLeftExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2383 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionRightExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2414 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePiNamesRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__286; Frontend_dLexer.f_PTok_ptokPos = dtb__287 } -> (match dtb__286 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__288) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, acc)))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2405 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsePiNames = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)))))))

# 2424 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPiNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool) (mc2 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (Frontend_dAst.C_Expr_EPi (dtb__289, mc1, mc2, mc3, ((((((v_foldPiNames dtb__290) mc1) mc2) mc3) mc4) mc5), mc5))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 2429 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyDottedName = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (if (Base_dLoc.v_containsDot dtb__291) then true else (v_anyDottedName dtb__292))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2434 "Vuna/Compiler/Frontend/Parser.vuna"
let v_consumeQty = (fun (mc0 : Frontend_dParser_dState.t_PState) (mc1 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (let nd_uscrut4 = (Frontend_dParser_dState.v_peekTok mc0) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__294; Frontend_dLexer.f_PTok_ptokPos = dtb__295 } -> (match dtb__294 with
  | Frontend_dLexer.C_Tok_TInt (dtb__296) -> (if (dtb__296 = 0) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dParser_dState.v_advance mc0))) else (if (dtb__296 = 1) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dParser_dState.v_advance mc0))) else ((v_ps0 mc0) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)))
  | _ -> ((v_ps0 mc0) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2493 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldCons = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), mc0)), (B_dData_dList.C_List__x58__x58_ (dtb__297, (B_dData_dList.C_List__x58__x58_ (((v_foldCons mc0) dtb__298), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2507 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLambdaParam = (fun (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = ((Frontend_dParser_dState.v_spanOf st) st1) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))

# 2513 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseLambdaParams = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) ",") then ((Base_dCheck.v_step (v_parseLambdaParam (Frontend_dParser_dState.v_advance st))) (fun (p : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseLambdaParams (fuel - 1)) st1) ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (p, B_dData_dList.C_List_Nil)))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 2607 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rowAtNameExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__299, dtb__300) -> (Frontend_dAst.C_Expr_EStr (dtb__299, dtb__300))
  | _ -> mc0
))

# 2699 "Vuna/Compiler/Frontend/Parser.vuna"
let v_isReturnClauseHead = (fun (stat : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok stat) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__301; Frontend_dLexer.f_PTok_ptokPos = dtb__302 } -> (match dtb__301 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__303) -> (dtb__303 = "return")
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2793 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpKName = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__304, dtb__305, dtb__306, dtb__307, dtb__308, dtb__309) -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 2797 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstOtherKName = (fun (mc0 : t_HandleOp B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (let k2 = (v_handleOpKName dtb__310) in (if (k2 = mc1) then ((v_firstOtherKName dtb__311) mc1) else (B_dData_dMaybe.C_Maybe_Just (k2))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2805 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleAlt = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__312, dtb__313, dtb__314, dtb__315, dtb__316, dtb__317) -> { Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__312, dtb__313, dtb__314)); Frontend_dAst.f_Alt_altBody = dtb__317; Frontend_dAst.f_Alt_altRef = dtb__315 }
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleOp = (fun (op : t_HandleOp) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemAlt ((v_handleAlt op))))))

# 2809 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleRetExpr = (fun (mc0 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> (match dtb__318 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__319; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__320; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__321 } -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__319; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__321) }, B_dData_dList.C_List_Nil)), dtb__320, dtb__321))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandleNoRet), mc1))
  | _ -> failwith "DT: impossible branch"
))

# 2814 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpLam = (fun (ops : t_HandleOp B_dData_dList.t_List) (kname : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpIndexBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = kname; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)))))), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleOpBinderName, sp)), ((B_dData_dList.v_map v_handleAlt) ops), sp)), sp)))

# 2822 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleExpr = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : t_HandleBlock) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | C_HandleBlock_HandleBlock (dtb__322, dtb__323) -> (match dtb__323 with
  | B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325) -> (match ((v_firstOtherKName dtb__325) (v_handleOpKName dtb__324)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandle), mc2)), (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (((v_handleRetExpr dtb__322) mc2), (B_dData_dList.C_List__x58__x58_ ((((v_handleOpLam (B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325))) (v_handleOpKName dtb__324)) mc2), B_dData_dList.C_List_Nil)))))), mc2))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (((Base_dErrorCatalog_dLexParse.v_psErrAt (Frontend_dAst.v_nodeRefSpan mc2)) (Base_dErrorCatalog_dLexParse.C_PsError_HandleContinuationNameMismatch ((v_handleOpKName dtb__324), dtb__326))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb__326)) 0) (v_handleOpKName dtb__324)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan mc2)) Base_dErrorCatalog_dLexParse.C_PsError_HandleNeedsOpClause)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2899 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindArrowTok = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__327; Frontend_dLexer.f_PTok_ptokPos = dtb__328 } -> (match dtb__327 with
  | Frontend_dLexer.C_Tok_TSym (dtb__329) -> (if (dtb__329 = "<-") then (B_dData_dMaybe.C_Maybe_Just (true)) else (if (dtb__329 = "@") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__329 = "::") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__329 = ",") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (false))))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__330, dtb__331, dtb__332) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TStr (dtb__333) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TFloat (dtb__334) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TInt (dtb__335) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TIdent (dtb__336) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))

# 2913 "Vuna/Compiler/Frontend/Parser.vuna"
let v_doStmtBindsAhead = (fun (st : Frontend_dParser_dState.t_PState) (stmtCol : int) -> (((Frontend_dParser_dState.v_scanDoStmtLevel st) stmtCol) v_bindArrowTok))

# 2965 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_patBinderBindings = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__337, dtb__338) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__339, dtb__340) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PWild (dtb__341) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__342, dtb__343, dtb__344) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinderBindings (B_dData_dTuple_dOps.v_secondOf (Obj.magic f))))) dtb__343)
  | Frontend_dAst.C_Pat_PCon (dtb__345, dtb__346, dtb__347) -> ((B_dData_dList.v_concatMap v_patBinderBindings) dtb__346)
  | Frontend_dAst.C_Pat_PAs (dtb__348, dtb__349, dtb__350) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__348; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__350) }, (v_patBinderBindings dtb__349)))
  | Frontend_dAst.C_Pat_PVar (dtb__351, dtb__352) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__351; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__352) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2979 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstRepeatedBindingGo = (fun (mc0 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__353 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__355; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__356 } -> (if ((B_dData_dList.v_memName dtb__355) mc1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__355; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__356 })) else ((v_firstRepeatedBindingGo dtb__354) (B_dData_dList.C_List__x58__x58_ (dtb__355, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2975 "Vuna/Compiler/Frontend/Parser.vuna"
let v_firstRepeatedBinding = (fun (binds : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_firstRepeatedBindingGo binds) B_dData_dList.C_List_Nil))

# 2994 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkNoRepeatedBinders = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut1 = (v_firstRepeatedBinding ((B_dData_dList.v_concatMap v_patBinderBindings) pats)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (match dtb__357 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__358; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__359 } -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__359)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostic.v_appendMessage (String.concat "" [" (repeated name: `"; dtb__358; "`)"])) ((Base_dErrorCatalog_dLexParse.v_psMsg Base_dErrorCatalog_dLexParse.C_PsError_RepeatedPatternBinder) [||])))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (pats))
  | _ -> failwith "DT: impossible branch"
)))

# 2988 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkBindersAt = (fun (st : Frontend_dParser_dState.t_PState) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (Frontend_dParser_dState.v_pmodeOf st) with
  | Frontend_dParser_dState.C_ParseMode_PmTool -> (Base_dDiagnostic.C_Check_OkC (pats))
  | Frontend_dParser_dState.C_ParseMode_PmStrict -> (v_checkNoRepeatedBinders pats)
  | _ -> failwith "DT: impossible branch"
))

# 3105 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAsName = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__360; Frontend_dLexer.f_PTok_ptokPos = dtb__361 } -> (match dtb__360 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__362) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if (name = "_") then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedPattern) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))

# 3162 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPCon = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__363, dtb__364) -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), (B_dData_dList.C_List__x58__x58_ (dtb__363, (B_dData_dList.C_List__x58__x58_ (((v_foldPCon mc0) dtb__364), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 3177 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTuplePats = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__365, dtb__366) -> (match dtb__366 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__365))
  | _ -> (match (Base_dTupleArity.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__367))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dLexParse.v_psErr1At mc0) (Base_dErrorCatalog_dLexParse.C_PsError_TupleTooManyElements ((string_of_int Base_dTupleArity.v_maxTupleArity)))) (string_of_int Base_dTupleArity.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 3003 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePatternSingle = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstPatKind) v_semPat) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePatternSingleBody fuel) st0)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withPatId (st0).Frontend_dParser_dState.f_PState_openNodeId) p); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 3011 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternSingleBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((v_parsePatternCons (fuel - 1)) st)))
# 3016 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternCons = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parsePatternHead (fuel - 1)) st)) (fun (lhs : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (if (if ((Frontend_dParser_dState.v_atSym st1) "::") then (Frontend_dParser_dState.v_canContinue st1) else false) then ((Base_dCheck.v_step ((v_parsePatternCons (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("::", (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 3025 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternHead = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__368; Frontend_dLexer.f_PTok_ptokPos = dtb__369 } -> (match dtb__368 with
  | Frontend_dLexer.C_Tok_TSym (dtb__370) -> (if (dtb__370 = "(") then (let nd_uscrut6 = ((Frontend_dParser_dState.v_peekTokAt st) 1) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__371) -> (match dtb__371 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__372; Frontend_dLexer.f_PTok_ptokPos = dtb__373 } -> (match dtb__372 with
  | Frontend_dLexer.C_Tok_TSym (dtb__374) -> (if (Frontend_dParser_dState.v_isReservedValueName dtb__374) then ((v_parsePatternAtom (fuel - 1)) st) else (let nd_uscrut12 = ((Frontend_dParser_dState.v_peekTokAt st) 2) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__375) -> (match dtb__375 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__376; Frontend_dLexer.f_PTok_ptokPos = dtb__377 } -> (match dtb__376 with
  | Frontend_dLexer.C_Tok_TSym (dtb__378) -> (if (dtb__378 = ")") then ((Base_dCheck.v_step ((v_parsePatternAtoms (fuel - 1)) (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st))))) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (dtb__374, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((v_parsePatternAtom (fuel - 1)) st))
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)))
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)) else ((v_parsePatternAtom (fuel - 1)) st))
  | Frontend_dLexer.C_Tok_TIdent (dtb__379) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if (if (Frontend_dParser_dState.v_ctorPatternStart name) then ((Frontend_dParser_dState.v_atSym st1) "{") else false) then ((Base_dCheck.v_step ((v_parseRecordPatternFields (fuel - 1)) st1)) (fun (fields : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (Frontend_dParser_dState.v_ctorPatternStart name) then ((Base_dCheck.v_step ((v_parsePatternAtoms (fuel - 1)) st1)) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (name = "_") then ((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1))))) st1) else ((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1))))) st1))))))
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3045 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternFields = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((v_parseRecordPatternList (fuel - 1)) st1)))))
# 3052 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "}") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((Base_dCheck.v_step ((v_parseRecordPatternField (fuel - 1)) st)) (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step ((v_parseRecordPatternList (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "}")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 3063 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternField = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__380; Frontend_dLexer.f_PTok_ptokPos = dtb__381 } -> (match dtb__380 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__382) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "=") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePatternSingle (fuel - 1)) st2)) (fun (pat : Frontend_dAst.t_Pat) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = pat }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Pat_PVar (fname, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dState.v_tokSpan st)))) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedRecordFieldPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3072 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtoms = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (if (Frontend_dParser_dState.v_startsPatternAtom st) then (Frontend_dParser_dState.v_canContinue st) else false) then ((Base_dCheck.v_step ((v_parsePatternAtom (fuel - 1)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePatternAtoms (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 3083 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parsePatternAtomBase (fuel - 1)) st)) (fun (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((((v_finishAsPattern (fuel - 1)) st) base) st1)))))
# 3093 "Vuna/Compiler/Frontend/Parser.vuna"
and v_finishAsPattern = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (if ((Frontend_dParser_dState.v_atSym st1) "@") then (Frontend_dParser_dState.v_canContinue st1) else false) then (let nd_uscrut4 = base in (match nd_uscrut4 with
  | Frontend_dAst.C_Pat_PVar (dtb__383, dtb__384) -> (if (dtb__383 = "_") then ((Base_dCheck.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, (Frontend_dAst.C_Pat_PWild (dtb__384)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_step ((v_parsePatternAtom (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__383, rhs, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCheck.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, base, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
# 3114 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtomBase = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__385; Frontend_dLexer.f_PTok_ptokPos = dtb__386 } -> (match dtb__385 with
  | Frontend_dLexer.C_Tok_TSym (dtb__387) -> (if (dtb__387 = "(") then (if ((Frontend_dParser_dState.v_atSym (Frontend_dParser_dState.v_advance st)) ")") then (let st2 = (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCheck.v_step ((v_parsePatternSingle (fuel - 1)) (Frontend_dParser_dState.v_advance st))) (fun (first : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step (((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dState.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_foldTuplePats ((Frontend_dParser_dState.v_spanOf st) st2)) pats)) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = p; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))) else (if (dtb__387 = "[") then ((v_parseListPattern (fuel - 1)) st) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedPattern)))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__388, dtb__389, dtb__390) -> (match (v_textPartsOf dtb__389) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (let advanced = (Frontend_dParser_dState.v_advance st) in (let st2 = ((Frontend_dParser_dState.v_withLastPos dtb__390) advanced) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__391, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_TemplateInPattern)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dLexer.C_Tok_TStr (dtb__392) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__392, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__393) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (dtb__393, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__394) -> (if (dtb__394 = "_") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if (name = "_") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (Frontend_dParser_dState.v_ctorPatternStart name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3143 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPattern = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "]") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else ((Base_dCheck.v_step ((v_parseListPatternElems (fuel - 1)) st1)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldPCon (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2))) pats); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 3152 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPatternElems = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parsePatternSingle (fuel - 1)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step ((v_parseListPatternElems (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dState.v_atSym st1) "]") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedCommaOrBracket)))))))
# 3167 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternTupleRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parsePatternSingle (fuel - 1)) st)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then (((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dState.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (p, acc))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (p, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1535 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClausePatterns = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (if (Frontend_dParser_dState.v_startsPatternAtom st) then (Frontend_dParser_dState.v_canContinue st) else false) then ((Base_dCheck.v_step ((v_parsePatternAtom (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseClausePatterns (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1380 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseBindingItemsAt = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (bindCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Frontend_dParser_dState.v_atKw st) "in") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__395; Base_dLoc.f_Pos_posCol = dtb__396; Base_dLoc.f_Pos_posOffset = dtb__397; Base_dLoc.f_Pos_posEndOffset = dtb__398 } -> (if (dtb__396 = bindCol) then ((Base_dCheck.v_step ((v_parseBindingItem (fuel - 1)) st)) (fun (item : t_BindingItem) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseBindingItemsAt (fuel - 1)) st1) bindCol)) (fun (rest : t_BindingItem B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__396 > bindCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInBinding) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1392 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItem = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstBindingKind) v_semBindingItem) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseBindingItemBody fuel) st0)))))
# 1399 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItemBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__399; Frontend_dLexer.f_PTok_ptokPos = dtb__400 } -> (match dtb__399 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__401) -> (if (dtb__401 = "_") then ((v_parseBindingPattern fuel) st) else (if ((Frontend_dParser_dState.v_dottedNameFollowedBy st) ":") then ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseCtxThenExpr (fuel - 1)) st2)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st3 : Frontend_dParser_dState.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__402; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__403 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BISig (name, dtb__402, dtb__403, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((v_parseBindingPattern fuel) st)))
  | _ -> ((v_parseBindingPattern fuel) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 1428 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingPattern = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePatternSingle (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((((v_parseBindingDef (fuel - 1)) st) st1) pat))))
# 1435 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingDef = (fun (fuel : int) (stStart : Frontend_dParser_dState.t_PState) (st : Frontend_dParser_dState.t_PState) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__404, dtb__405) -> (if (if (Frontend_dParser_dState.v_startsPatternAtom st) then (Frontend_dParser_dState.v_canContinue st) else false) then ((Base_dCheck.v_step ((v_parseClausePatterns (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) "=")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (value : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__404, (Frontend_dAst.v_patRef pat))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = pats; Frontend_dAst.f_LocalClause_lcBody = value; Frontend_dAst.f_LocalClause_lcRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf stStart) st4) }; Frontend_dAst.f_LocalClause_lcHead = (Frontend_dAst.v_patRef pat) }, B_dData_dList.C_List_Nil)))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf stStart) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))) else ((Base_dCheck.v_step (((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dState.f_PState_openNodeId) pat)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCheck.v_step (((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dState.f_PState_openNodeId) pat)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)))
# 1444 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingValue = (fun (fuel : int) (stStart : Frontend_dParser_dState.t_PState) (st : Frontend_dParser_dState.t_PState) (nid : int) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (value : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = pat; Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (value)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf stStart) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 1846 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCtxThenExpr = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseExpr fuel) st)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "=>") then ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (hd : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_ctxThenSplit e1) hd); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dState.v_atSym st1) ",") then (((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dState.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = e1 }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))
# 1872 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCtxRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "=>") then ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dState.v_advance st))) (fun (hd : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCheck.v_step ((v_parseExpr fuel) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then (((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dState.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e, acc))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (hd : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))))
# 1976 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExpr = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (((v_parseExprWith false) fuel) st))
# 1981 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprAtBlockItem = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (((v_parseExprWith true) fuel) st))
# 1985 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprWith = (fun (allowStart : bool) (fuel : int) (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((((v_parseExprBody allowStart) fuel) (st0).Frontend_dParser_dState.f_PState_openNodeId) st0)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExprId (st0).Frontend_dParser_dState.f_PState_openNodeId) e); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dState.v_rekeyInfix (Frontend_dAst.v_nodeRefId (Frontend_dAst.v_exprRef e))) (st0).Frontend_dParser_dState.f_PState_openNodeId) st1) })))))))
# 1993 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprBody = (fun (allowStart : bool) (fuel : int) (nid : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedEndOfInput) else (if (if allowStart then true else (Frontend_dParser_dState.v_canContinue st)) then ((Base_dCheck.v_step ((v_parseLhs (fuel - 1)) st)) (fun (lhs : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) st1) lhs))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExprNotIndented)))))
# 2009 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseInfix = (fun (fuel : int) (nid : int) (st : Frontend_dParser_dState.t_PState) (lhs : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut4 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__406; Frontend_dLexer.f_PTok_ptokPos = dtb__407 } -> (match dtb__406 with
  | Frontend_dLexer.C_Tok_TSym (dtb__408) -> (if (dtb__408 = "`") then (if (Frontend_dParser_dState.v_canContinue st) then ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectValueName (Frontend_dParser_dState.v_advance st))) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "`")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) ((Frontend_dParser_dState.v_addBacktickShape nid) st3)) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dState.v_tokenSpan (Frontend_dParser_dState.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st3))))))))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (if (if (Frontend_dParser_dState.v_canContinue st) then (B_dData_dBool.v_not (Frontend_dParser_dState.v_isSyntaxSym dtb__408)) else false) then (if (Frontend_dParser_dState.v_closeParenNext st) then ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (let sp = ((Frontend_dParser_dState.v_spanOf st0) (Frontend_dParser_dState.v_advance st0)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionRightExpr dtb__408) lhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dState.v_addSectionShape (Base_dLoc.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionRight (dtb__408))) (Frontend_dParser_dState.v_advance st0)) }))))) else ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dState.v_advance st))) (fun (rhs : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) st2) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__408, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dState.v_tokenSpan st)))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))
# 2036 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLhs = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__409; Frontend_dLexer.f_PTok_ptokPos = dtb__410 } -> (match dtb__409 with
  | Frontend_dLexer.C_Tok_TSym (dtb__411) -> (if (dtb__411 = "\\") then ((v_parseLambda (fuel - 1)) st) else (if (dtb__411 = "-") then ((v_parseNegation (fuel - 1)) st) else ((v_parseApplication (fuel - 1)) st)))
  | Frontend_dLexer.C_Tok_TKw (dtb__412) -> (if (dtb__412 = "let") then ((v_parseLet (fuel - 1)) st) else (if (dtb__412 = "case") then ((v_parseCase (fuel - 1)) st) else (if (dtb__412 = "if") then ((v_parseIf (fuel - 1)) st) else (if (dtb__412 = "do") then ((v_parseDo (fuel - 1)) st) else (if (dtb__412 = "perform") then ((v_parsePerform (fuel - 1)) st) else (if (dtb__412 = "handle") then ((v_parseHandle (fuel - 1)) st) else ((v_parseApplication (fuel - 1)) st)))))))
  | _ -> ((v_parseApplication (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2054 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseNegation = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = ((Frontend_dParser_dState.v_peekTokAt st) 1) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> (match dtb__413 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__414; Frontend_dLexer.f_PTok_ptokPos = dtb__415 } -> (match dtb__414 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__416) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (("-" ^ dtb__416), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__417) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt ((0 - dtb__417), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)) }))
  | _ -> ((Base_dCheck.v_step ((v_parseApplication (fuel - 1)) (Frontend_dParser_dState.v_advance st))) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_step ((v_parseApplication (fuel - 1)) (Frontend_dParser_dState.v_advance st))) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
))))
# 2064 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseApplication = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseAtom (fuel - 1)) st)) (fun (first : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "@") then ((Base_dCheck.v_step ((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (payload : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseArgs (fuel - 1)) st2)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAppAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (payload, args)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCheck.v_step ((v_parseArgs (fuel - 1)) st1)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (let app = (Frontend_dAst.C_Expr_EApp (first, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))) in (if ((Frontend_dParser_dState.v_atSym st2) "@") then ((Base_dCheck.v_step ((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dState.v_advance st2))) (fun (payload : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (app, (B_dData_dList.C_List__x58__x58_ (payload, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = app; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
))))))))
# 2088 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtPayload = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseAtom (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Frontend_dParser_dState.v_atSym st) "(") then e else (v_rowAtNameExpr e)); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
# 2111 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseArgs = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (if (Frontend_dParser_dState.v_startsAtom st) then (Frontend_dParser_dState.v_canContinue st) else false) then ((Base_dCheck.v_step ((v_parseAtom (fuel - 1)) st)) (fun (arg : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseArgs (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (arg, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2122 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseAtomBase (fuel - 1)) st)) (fun (base : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseFieldSuffix (Frontend_dParser_dState.v_stateFuel st1)) st1) base)))))
# 2192 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseMacroAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (name : string) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstMacroKind) v_semMacroAtom) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym (Frontend_dParser_dState.v_advance st0)) "!")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseArgs fuel) st1)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_macroAtom name) args) ((Frontend_dParser_dState.v_spanOf st) st2)) ((Frontend_dParser_dState.v_spanOf st) st1)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2200 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtomBase = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__418; Frontend_dLexer.f_PTok_ptokPos = dtb__419 } -> (match dtb__418 with
  | Frontend_dLexer.C_Tok_TSym (dtb__420) -> (if (dtb__420 = "(") then (match (Frontend_dParser_dState.v_binderHead (Frontend_dParser_dState.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> (if (Frontend_dParser_dState.v_piArrowAhead (Frontend_dParser_dState.v_advance st)) then (((((((v_parsePiBinder (fuel - 1)) st) (B_dData_dTuple_dOps.v_firstOf dtb__421)) (B_dData_dTuple_dOps.v_secondOf dtb__421)) false) "(") ")") else ((v_parseParenAtom (fuel - 1)) st))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Frontend_dParser_dState.v_sectionOpAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__422) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (((v_parseSectionAtom (fuel - 1)) st0) dtb__422)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_parseParenAtom (fuel - 1)) st)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__420 = "[") then ((v_parseListExpr (fuel - 1)) st) else (if (dtb__420 = "?") then (match (Frontend_dParser_dState.v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((B_dData_dTuple_dOps.v_firstOf dtb__423), (Frontend_dAst.v_detachedNodeRef (B_dData_dTuple_dOps.v_secondOf dtb__423)))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance (Frontend_dParser_dState.v_advance st)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExpression)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__420 = "{") then (match (Frontend_dParser_dState.v_binderHead (Frontend_dParser_dState.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__424) -> (((((((v_parsePiBinder (fuel - 1)) st) (B_dData_dTuple_dOps.v_firstOf dtb__424)) (B_dData_dTuple_dOps.v_secondOf dtb__424)) true) "{") "}")
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (base : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) "|")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseRecordAssignments (fuel - 1)) st3)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecUpdate (base, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))
  | _ -> failwith "DT: impossible branch"
) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExpression)))))
  | Frontend_dLexer.C_Tok_TKw (dtb__425) -> (if (dtb__425 = "Type") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExpression))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__426, dtb__427, dtb__428) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (((((v_parseTemplateAtom (fuel - 1)) st0) dtb__426) dtb__427) dtb__428)))
  | Frontend_dLexer.C_Tok_TStr (dtb__429) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EStr (dtb__429, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))
  | Frontend_dLexer.C_Tok_TFloat (dtb__430) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (dtb__430, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__431) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt (dtb__431, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__432) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "{") then (if (Frontend_dParser_dState.v_recordUpdateAhead st1) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "{")) (fun (st1b : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseRecordAssignments (fuel - 1)) st1b)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (((v_macroBangAt st1) (Frontend_dParser_dState.v_peekPos st)) name) then (((v_parseMacroAtom (fuel - 1)) st) name) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedExpression)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2238 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (multi : bool) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) (endP : Base_dLoc.t_Pos) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((((v_parseTemplateParts (fuel - 1)) st) (Frontend_dParser_dState.v_tokSpan st)) parts)) (fun (parsed : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let ps = (B_dData_dTuple_dOps.v_firstOf parsed) in (let holes = (B_dData_dTuple_dOps.v_secondOf parsed) in (let advanced = (Frontend_dParser_dState.v_advance st) in (let st2 = (((Frontend_dParser_dState.v_addInterpMulti (Base_dLoc.v_posOffset (Frontend_dParser_dState.v_peekPos st))) multi) (((Frontend_dParser_dState.v_addTemplateHoles (st).Frontend_dParser_dState.f_PState_openNodeId) holes) ((Frontend_dParser_dState.v_withLastPos endP) advanced))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInterp (ps, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st2) })); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 2254 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateParts = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (fallback : Base_dLoc.t_Span) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut4 = parts in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__433, dtb__434) -> (match dtb__433 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__435) -> ((Base_dCheck.v_bind ((((v_parseTemplateHole (v_toksFuel dtb__435)) st) fallback) dtb__435)) (fun (hole : (Frontend_dAst.t_Expr, Frontend_dCst.t_CstNode) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__434)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((B_dData_dTuple_dOps.v_firstOf hole))), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf hole), (B_dData_dTuple_dOps.v_secondOf tail))) }))))))
  | Frontend_dLexer.C_TmplPart_TPText (dtb__436) -> ((Base_dCheck.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__434)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__436)), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tail) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))))
# 2267 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateHole = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (fallback : Base_dLoc.t_Span) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (match toks with
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At fallback) Base_dErrorCatalog_dLexParse.C_PsError_TemplateHoleEmpty)
  | B_dData_dList.C_List__x58__x58_ (dtb__437, dtb__438) -> (let pos = (dtb__437).Frontend_dLexer.f_PTok_ptokPos in (let file = (Frontend_dParser_dState.v_fileOf st) in (let subState = (((((((Frontend_dParser_dState.v_mkStateAt file) (st).Frontend_dParser_dState.f_PState_sourceOf) toks) pos) (B_dData_dList.v_length toks)) (Frontend_dParser_dState.v_pmodeOf st)) (Frontend_dParser_dState.v_eventMode st)) in (let nd_uscrut10 = ((v_parseExpr (fuel - 1)) subState) in (match nd_uscrut10 with
  | Base_dDiagnostic.C_Check_OkC (dtb__439) -> (match dtb__439 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__440; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 } -> (if (Frontend_dParser_dState.v_isEof dtb__441) then (let events = (Frontend_dParser_dState.v_eventsOf dtb__441) in (let tree = (((((((Frontend_dCst.v_nestToTreeWithSurface (((Frontend_dCst.v_lexTokensOfFrom (st).Frontend_dParser_dState.f_PState_sourceOf) pos) toks)) events) ((Frontend_dCst.v_parenEntriesOf toks) events)) (dtb__441).Frontend_dParser_dState.f_PState_backtickShapes) (dtb__441).Frontend_dParser_dState.f_PState_sectionShapes) (dtb__441).Frontend_dParser_dState.f_PState_interpMultis) (dtb__441).Frontend_dParser_dState.f_PState_templateHoles) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__440; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dCst.v_holeRootOf tree) })))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (((v_holeSpan file) pos))); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dErrorCatalog_dLexParse.v_psMsg Base_dErrorCatalog_dLexParse.C_PsError_ExpectedEndOfExpr) [||])))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__442) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan ((v_holeSpan file) pos)) dtb__442)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 2308 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ")") then (let st2 = (Frontend_dParser_dState.v_advance st1) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (first : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st2) ",") then ((Base_dCheck.v_step (((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dState.v_advance st2)) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_foldTupleExprs ((Frontend_dParser_dState.v_spanOf st) st3)) elems)) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (if ((Frontend_dParser_dState.v_atSym st2) ":") then ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dState.v_advance st2))) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (ty, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))))
# 2324 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenTupleRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then (((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dState.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e, acc))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2348 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseSectionAtom = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (op : string) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) op)) (fun (st2 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st2) ")") then (let sp = ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st2)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (op, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp })); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dState.v_addSectionShape (Base_dLoc.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionOp (op))) (Frontend_dParser_dState.v_advance st2)) }))) else ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dState.t_PState) -> (let sp = ((Frontend_dParser_dState.v_spanOf st) st4) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionLeftExpr op) rhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dState.v_addSectionShape (Base_dLoc.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionLeft (op))) st4) }))))))))))))))
# 2393 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePiBinder = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (names : string B_dData_dList.t_List) (implicit : bool) (openSym : string) (closeSym : string) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (v_anyDottedName names) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_PiBinderNameNotSimple) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) openSym)) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_consumeQty st1) qty)) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePiNames (fuel - 1)) st2)) (fun (names2 : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st4)) (fun (dom : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st5) closeSym)) (fun (st6 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st6) "->")) (fun (st7 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st7)) (fun (cod : Frontend_dAst.t_Expr) (st8 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_foldPiNames names2) implicit) qty) dom) cod) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st8))); B_dData_dTuple.f_Tuple2_t2_u1 = st8 })))))))))))))))))))))
# 2443 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignments = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "}") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((Base_dCheck.v_step ((v_parseRecordAssignList (fuel - 1)) st)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2452 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (value : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st3) ",") then ((Base_dCheck.v_step ((v_parseRecordAssignList (fuel - 1)) (Frontend_dParser_dState.v_advance st3))) (fun (rest : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) "}")) (fun (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))
# 2461 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExpr = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) "]") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) (Frontend_dParser_dState.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else ((Base_dCheck.v_step ((v_parseListExprElems (fuel - 1)) st1)) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldCons (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2))) elems); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2470 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExprElems = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st)) (fun (e0 : Frontend_dAst.t_Expr) (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseListElemAt (fuel - 1)) e0) st0)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ",") then ((Base_dCheck.v_step ((v_parseListExprElems (fuel - 1)) (Frontend_dParser_dState.v_advance st1))) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dState.v_atSym st1) "]") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st1) })) else ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedCommaOrBracket)))))))))
# 2481 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListElemAt = (fun (fuel : int) (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "@") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "@")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((Frontend_dParser_dState.v_withLayout Frontend_dParser_dState.C_Layout_LayoutOff) st1) (fun (stO : Frontend_dParser_dState.t_PState) -> ((v_parseAtom (fuel - 1)) stO)))) (fun (nm : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))), (B_dData_dList.C_List__x58__x58_ (e, (B_dData_dList.C_List__x58__x58_ ((v_rowAtNameExpr nm), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2497 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLambda = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "\\")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseLambdaParam st1)) (fun (first : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseLambdaParams (Frontend_dParser_dState.v_stateFuel st2)) st2) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (params : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) "=>")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st4)) (fun (body : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELam (params, body, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st5)))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))
# 2524 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLet = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "let")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseLetBindings (fuel - 1)) st1)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "in")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELet (binds, body, false, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2535 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLetBindings = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedLetBinding) else (if ((Frontend_dParser_dState.v_atKw st) "in") then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedLetBinding) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__443; Base_dLoc.f_Pos_posCol = dtb__444; Base_dLoc.f_Pos_posOffset = dtb__445; Base_dLoc.f_Pos_posEndOffset = dtb__446 } -> (if ((Frontend_dParser_dState.v_layoutAtOrBelow st) dtb__444) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_LetBindingNotIndented) else (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__444))) st) (fun (stB : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseBindingItemsAt (fuel - 1)) stB) dtb__444)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2547 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCase = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "case")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (scrut : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "of")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseCaseAlts (fuel - 1)) st3)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ECase (scrut, alts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2556 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCaseAlts = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_CaseNeedsAlternative) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__447; Base_dLoc.f_Pos_posCol = dtb__448; Base_dLoc.f_Pos_posOffset = dtb__449; Base_dLoc.f_Pos_posEndOffset = dtb__450 } -> (if ((Frontend_dParser_dState.v_layoutAtOrBelow st) dtb__448) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_CaseAltNotIndented) else (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__448))) st) (fun (stA : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseAltList (fuel - 1)) stA) dtb__448)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_badCaseIndent st2) dtb__448) then ((v_ps0 st2) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentAfterCaseAlt) else (match alts with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((v_ps0 st2) Base_dErrorCatalog_dLexParse.C_PsError_CaseNeedsAlternative))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
)))))))
  | _ -> failwith "DT: impossible branch"
))))
# 2581 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (altCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__451; Base_dLoc.f_Pos_posCol = dtb__452; Base_dLoc.f_Pos_posOffset = dtb__453; Base_dLoc.f_Pos_posEndOffset = dtb__454 } -> (if (dtb__452 = altCol) then ((Base_dCheck.v_step ((v_parseAlt (fuel - 1)) st)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseAltList (fuel - 1)) st1) altCol)) (fun (rest : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (alt, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
))))
# 2592 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAlt = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semAlt) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseAltBody fuel) st0)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = (alt).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = (alt).Frontend_dAst.f_Alt_altBody; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2600 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePatternSingle (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))
# 2613 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePerform = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "perform")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseApplication (fuel - 1)) st1)) (fun (operand : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsPerform), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2642 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandle = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "handle")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseHandleComp (fuel - 1)) st1)) (fun (comp : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) "{")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseHandleBody (fuel - 1)) st3)) (fun (blk : t_HandleBlock) (st4 : Frontend_dParser_dState.t_PState) -> (match (((v_handleExpr comp) blk) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__455) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb__455)))
  | Base_dDiagnostic.C_Check_OkC (dtb__456) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__456; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 2664 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleComp = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__457; Frontend_dLexer.f_PTok_ptokPos = dtb__458 } -> (match dtb__457 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__459) -> (let nd_uscrut6 = (Frontend_dParser_dState.v_skipDottedName (st).Frontend_dParser_dState.f_PState_toksOf) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__460, dtb__461) -> (match dtb__460 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__462; Frontend_dLexer.f_PTok_ptokPos = dtb__463 } -> (match dtb__462 with
  | Frontend_dLexer.C_Tok_TSym (dtb__464) -> (if (dtb__464 = "{") then ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((v_parseExpr (fuel - 1)) st))
  | _ -> ((v_parseExpr (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_parseExpr (fuel - 1)) st)
))
  | _ -> ((v_parseExpr (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2677 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "}") then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_HandleNeedsOpClause) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__465; Base_dLoc.f_Pos_posCol = dtb__466; Base_dLoc.f_Pos_posOffset = dtb__467; Base_dLoc.f_Pos_posEndOffset = dtb__468 } -> (if ((Frontend_dParser_dState.v_layoutAtOrBelow st) dtb__466) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNotIndented) else (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__466))) st) (fun (stH : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((((v_parseHandleClauses (fuel - 1)) stH) dtb__466) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dList.C_List_Nil)) (fun (p : ((string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe, t_HandleOp B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__470 } -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) "}")) (fun (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleBlock_HandleBlock (dtb__469, dtb__470)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
# 2706 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleClauses = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (clauseCol : int) (retOpt : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (acc : t_HandleOp B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedEndOfInput) else (if ((Frontend_dParser_dState.v_atSym st) "}") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__471; Base_dLoc.f_Pos_posCol = dtb__472; Base_dLoc.f_Pos_posOffset = dtb__473; Base_dLoc.f_Pos_posEndOffset = dtb__474 } -> (if (dtb__472 = clauseCol) then (if (v_isReturnClauseHead st) then (match retOpt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_HandleReturnMisplaced)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match acc with
  | B_dData_dList.C_List__x58__x58_ (dtb__476, dtb__477) -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_HandleReturnMisplaced)
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_step ((v_parseHandleRetClause (fuel - 1)) st)) (fun (p : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) (st2 : Frontend_dParser_dState.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__478; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__480 } -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__478; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__480 }))) acc)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_step ((v_parseHandleOpClause (fuel - 1)) st)) (fun (op : t_HandleOp) (st2 : Frontend_dParser_dState.t_PState) -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) retOpt) (B_dData_dList.C_List__x58__x58_ (op, acc)))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))))
# 2736 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleRetClause = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleRet) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st0)) (fun (_ukw : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (x : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) "->")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = x; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dState.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st0) st4) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))
# 2748 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClause = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleOp) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (((v_parseHandleOpClauseBody fuel) st0) (st0).Frontend_dParser_dState.f_PState_openNodeId)))))
# 2756 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClauseBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parsePatternSingle (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match pat with
  | Frontend_dAst.C_Pat_PCon (dtb__481, dtb__482, dtb__483) -> (match (B_dData_dList.v_reverse dtb__482) with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor))
  | B_dData_dList.C_List__x58__x58_ (dtb__484, dtb__485) -> (match dtb__484 with
  | Frontend_dAst.C_Pat_PVar (dtb__486, dtb__487) -> ((((((((v_handleOpTail (fuel - 1)) st) st1) dtb__481) (B_dData_dList.v_reverse dtb__485)) dtb__483) nid) dtb__486)
  | Frontend_dAst.C_Pat_PWild (dtb__488) -> ((((((((v_handleOpTail (fuel - 1)) st) st1) dtb__481) (B_dData_dList.v_reverse dtb__485)) dtb__483) nid) "_")
  | Frontend_dAst.C_Pat_PAs (dtb__489, dtb__490, dtb__491) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PCon (dtb__492, dtb__493, dtb__494) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PInt (dtb__495, dtb__496) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PStr (dtb__497, dtb__498) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PRecord (dtb__499, dtb__500, dtb__501) -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__483)) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_HandleClauseNeedsCtor)
)))))))
# 2783 "Vuna/Compiler/Frontend/Parser.vuna"
and v_handleOpTail = (fun (fuel : int) (stStart : Frontend_dParser_dState.t_PState) (st : Frontend_dParser_dState.t_PState) (cname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Frontend_dAst.t_NodeRef) (nid : int) (kname : string) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "->")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (body : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleOp_HandleOp (cname, pats, psp, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf stStart) st2) }, kname, body)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2835 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseIf = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "if")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (cond : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "then")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (yes : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st4) "else")) (fun (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st5)) (fun (no : Frontend_dAst.t_Expr) (st6 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EIf (cond, yes, no, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st6)))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))))
# 2846 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDo = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "do")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st1) then ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement) else (match (Frontend_dParser_dState.v_peekPos st1) with
  | { Base_dLoc.f_Pos_posLine = dtb__502; Base_dLoc.f_Pos_posCol = dtb__503; Base_dLoc.f_Pos_posOffset = dtb__504; Base_dLoc.f_Pos_posEndOffset = dtb__505 } -> (if ((Frontend_dParser_dState.v_layoutAtOrBelow st) dtb__503) then ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_DoStatementNotIndented) else (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__503))) st1) (fun (stS : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((((v_parseDoStmts (fuel - 1)) stS) dtb__503) B_dData_dList.C_List_Nil)) (fun (stmts : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (let nd_uscrut10 = (B_dData_dList.v_reverse stmts) in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__506, dtb__507) -> (match dtb__506 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__508, dtb__509) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EDo (stmts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> ((v_ps0 st2) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockMustEndWithExpr)
)
  | _ -> ((v_ps0 st2) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockMustEndWithExpr)
)))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 2872 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmts = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (stmtCol : int) (acc : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__510; Base_dLoc.f_Pos_posCol = dtb__511; Base_dLoc.f_Pos_posOffset = dtb__512; Base_dLoc.f_Pos_posEndOffset = dtb__513 } -> (if (dtb__511 < stmtCol) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if (dtb__511 > stmtCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInDo) else ((Base_dCheck.v_step (((v_parseDoStmt (fuel - 1)) st) stmtCol)) (fun (stmt : Frontend_dAst.t_DoStmt) (st1 : Frontend_dParser_dState.t_PState) -> (match (Frontend_dParser_dState.v_peekPos st1) with
  | { Base_dLoc.f_Pos_posLine = dtb__514; Base_dLoc.f_Pos_posCol = dtb__515; Base_dLoc.f_Pos_posOffset = dtb__516; Base_dLoc.f_Pos_posEndOffset = dtb__517 } -> (if (Frontend_dParser_dState.v_isEof st1) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__515 < stmtCol) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__515 > stmtCol) then ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInDo) else ((((v_parseDoStmts (fuel - 1)) st1) stmtCol) (B_dData_dList.C_List__x58__x58_ (stmt, acc))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 2893 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmt = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (stmtCol : int) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDoStmtKind) v_semDoStmt) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((((v_parseDoStmtBody fuel) st0) stmtCol) (st0).Frontend_dParser_dState.f_PState_openNodeId))))
# 2916 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmtBody = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (stmtCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atKw st) "let") then (((v_doLetOrExpr fuel) st) nid) else (let nd_uscrut4 = ((v_parsePatternSingle (Frontend_dParser_dState.v_stateFuel st)) st) in (match nd_uscrut4 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__518) -> (if ((v_doStmtBindsAhead st) stmtCol) then (Base_dDiagnostic.C_Check_ErrC (dtb__518)) else (((v_parseDoExprStmt (fuel - 1)) st) nid))
  | Base_dDiagnostic.C_Check_OkC (dtb__519) -> (match dtb__519 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__520; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__521 } -> (if ((Frontend_dParser_dState.v_atSym dtb__521) "<-") then ((Base_dCheck.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (dtb__520, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym dtb__521) "<-")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (e : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DBind (dtb__520, e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))) else (((v_parseDoExprStmt (fuel - 1)) st) nid))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 2934 "Vuna/Compiler/Frontend/Parser.vuna"
and v_doLetOrExpr = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (match ((Frontend_dParser_dState.v_expectKw st) "let") with
  | Base_dDiagnostic.C_Check_ErrC (dtb__522) -> (Base_dDiagnostic.C_Check_ErrC (dtb__522))
  | Base_dDiagnostic.C_Check_OkC (dtb__523) -> (let nd_uscrut5 = ((v_parseLetBindings (fuel - 1)) dtb__523) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__524) -> (match dtb__524 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__525; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__526 } -> (if ((Frontend_dParser_dState.v_atKw dtb__526) "in") then (((v_parseDoExprStmt (fuel - 1)) st) nid) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DLet (dtb__525, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) dtb__526) })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__526 })))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__527) -> (Base_dDiagnostic.C_Check_ErrC (dtb__527))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2946 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoExprStmt = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else ((Base_dCheck.v_step ((v_parseExprAtBlockItem (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DExpr (e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st1) })); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 145 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExpressionSource = (fun (source : string) -> ((Base_dCheck.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel (((((Frontend_dParser_dState.v_mkState "<expr>") source) toks) Frontend_dParser_dState.C_ParseMode_PmStrict) Frontend_dParser_dState.C_EventMode_EvNone))) (((((Frontend_dParser_dState.v_mkState "<expr>") source) toks) Frontend_dParser_dState.C_ParseMode_PmStrict) Frontend_dParser_dState.C_EventMode_EvNone))) (fun (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC (e)) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedEndOfExpr)))))))

# 1124 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassSupersRest = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "=>") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st) })) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ",")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st2) (B_dData_dList.C_List__x58__x58_ (e, acc))))))))))

# 1114 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassSupers = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (((Frontend_dParser_dState.v_withLayout Frontend_dParser_dState.C_Layout_LayoutOff) st) (fun (stL : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr fuel) stL)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil)))))))))

# 1174 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMacroDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (kwPos : Base_dLoc.t_Pos) (nid : int) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "macro")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseMacroParams (Frontend_dParser_dState.v_stateFuel st2)) st2) B_dData_dList.C_List_Nil)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) "=")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st4)) st4)) (fun (body : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_MacroDecl_macroName = name; Frontend_dAst.f_MacroDecl_macroParams = params; Frontend_dAst.f_MacroDecl_macroBody = body; Frontend_dAst.f_MacroDecl_macroRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) kwPos) st5) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))))))))))

# 1170 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMacroDecl = (fun (st : Frontend_dParser_dState.t_PState) (kwPos : Base_dLoc.t_Pos) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semMacroDecl) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> (((v_parseMacroDeclBody st0) kwPos) (st0).Frontend_dParser_dState.f_PState_openNodeId))))

# 1279 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiom = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "axiom")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st3)) st3)) (fun (ty : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_rejectCtxSuffix st4)) (fun (st5 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DAxiom (name, ty, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))))))))))

# 933 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiomExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else ((Base_dCheck.v_step ((v_parseAxiom st) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dState.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DAxiom (dtb__528, dtb__529, dtb__530) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__528, (Frontend_dAst.v_nodeRefSpan dtb__530))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiagnostic.v_icInternal "parseAxiomExport: not an axiom")
)))))

# 1287 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExtern = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "extern")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> (let nd_uscrut5 = (Frontend_dParser_dState.v_peekTok st2) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__531; Frontend_dLexer.f_PTok_ptokPos = dtb__532 } -> (match dtb__531 with
  | Frontend_dLexer.C_Tok_TStr (dtb__533) -> ((Base_dCheck.v_step (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__533; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dState.v_advance st2) }))) (fun (cName2 : string) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st4)) st4)) (fun (ty : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_rejectCtxSuffix st5)) (fun (st6 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DExtern (name, cName2, ty, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))
  | _ -> (((v_ps1 st2) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("string"))) "string")
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 945 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExternExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else ((Base_dCheck.v_step ((v_parseExtern st) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dState.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DExtern (dtb__534, dtb__535, dtb__536, dtb__537) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__534, (Frontend_dAst.v_nodeRefSpan dtb__537))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiagnostic.v_icInternal "parseExternExport: not an extern")
)))))

# 1307 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSignature = (fun (st : Frontend_dParser_dState.t_PState) (allowCtx : bool) (name : string) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseCtxThenExpr (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__538; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__539 } -> (match dtb__538 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, B_dData_dList.C_List_Nil, dtb__539, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (if allowCtx then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, dtb__538, dtb__539, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })) else ((v_ps0 st1) Base_dErrorCatalog_dLexParse.C_PsError_ConstraintUnsupportedHere))
)
  | _ -> failwith "DT: impossible branch"
))))))

# 995 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityValue = (fun (kind : Frontend_dAst.t_Opacity) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__540; Frontend_dLexer.f_PTok_ptokPos = dtb__541 } -> (match dtb__540 with
  | Frontend_dLexer.C_Tok_TSym (dtb__542) -> (if (Frontend_dParser_dState.v_isReservedValueName dtb__542) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dState.v_advance st) in (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((Base_dCheck.v_step ((((v_parseSignature st1) true) dtb__542) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = dtb__542; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature"))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__543) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((Base_dCheck.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = name; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature"))))
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature")
)
  | _ -> failwith "DT: impossible branch"
)))

# 978 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__544; Frontend_dLexer.f_PTok_ptokPos = dtb__545 } -> (match dtb__544 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__546) -> (if (dtb__546 = "abstract") then ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityAbstract) st1) ds))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl))
  | Frontend_dLexer.C_Tok_TKw (dtb__547) -> (if (dtb__547 = "opaque") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "opaque")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityOpaque) st1) ds))) else (if (dtb__547 = "transparent") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "transparent")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityTransparent) st1) ds))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 970 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDecl = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseOpacityDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dState.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dState.v_peekPos st0) }))))

# 1367 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhereBindings = (fun (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__548; Base_dLoc.f_Pos_posCol = dtb__549; Base_dLoc.f_Pos_posOffset = dtb__550; Base_dLoc.f_Pos_posEndOffset = dtb__551 } -> (if ((Frontend_dParser_dState.v_layoutContinuesAt st) dtb__549) then (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__549))) st) (fun (stB : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseBindingItemsAt (Frontend_dParser_dState.v_stateFuel stB)) stB) dtb__549)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1355 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhere = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__552; Frontend_dLexer.f_PTok_ptokPos = dtb__553 } -> (match dtb__552 with
  | Frontend_dLexer.C_Tok_TKw (dtb__554) -> (if (dtb__554 = "where") then (if ((Frontend_dParser_dState.v_layoutContinuesAt st) (Base_dLoc.v_posCol dtb__553)) then ((Base_dCheck.v_step (v_parseWhereBindings (Frontend_dParser_dState.v_advance st))) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1321 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClause = (fun (st : Frontend_dParser_dState.t_PState) (name : string) (ds : t_DeclStart) -> ((Base_dCheck.v_step ((v_parseClausePatterns (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseWhere st3)) (fun (wheres : Frontend_dAst.t_Binding B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (let body2 = (match wheres with
  | B_dData_dList.C_List_Nil -> body
  | B_dData_dList.C_List__x58__x58_ (dtb__555, dtb__556) -> (Frontend_dAst.C_Expr_ELet (wheres, body, true, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st4))))
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DFun (name, pats, body2, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))

# 912 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedValue = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__557; Frontend_dLexer.f_PTok_ptokPos = dtb__558 } -> (match dtb__557 with
  | Frontend_dLexer.C_Tok_TSym (dtb__559) -> (if (dtb__559 = "(") then ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((Base_dCheck.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_step (((v_parseClause st1) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (Frontend_dParser_dState.v_isReservedValueName dtb__559) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dState.v_advance st) in (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((Base_dCheck.v_step ((((v_parseSignature st1) true) dtb__559) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__559, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__559) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_step (((v_parseClause st1) dtb__559) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__559, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__559) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__560) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((Base_dCheck.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCheck.v_step (((v_parseClause st1) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dState.v_spanFromStart (Frontend_dParser_dState.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))
  | _ -> (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value name"))) "value name")
)
  | _ -> failwith "DT: impossible branch"
)))

# 1628 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorArgs = (fun (fuel : int) (startLine : int) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (if (v_compactAtomStarts st) then ((Base_dLoc.v_posLine (Frontend_dParser_dState.v_peekPos st)) = startLine) else false) then ((Base_dCheck.v_step (((Frontend_dParser_dState.v_withLayout Frontend_dParser_dState.C_Layout_LayoutOff) st) (fun (stO : Frontend_dParser_dState.t_PState) -> ((v_parseAtomBase (fuel - 1)) stO)))) (fun (a : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dState.t_PState) -> ((((v_parseCompactCtorArgs (fuel - 1)) startLine) st1) (B_dData_dList.C_List__x58__x58_ (a, acc))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1639 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtor = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dState.t_PState) -> (let startLine = (Base_dLoc.v_posLine (Frontend_dParser_dState.v_peekPos st)) in ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((((v_parseCompactCtorArgs (Frontend_dParser_dState.v_stateFuel st1)) startLine) st1) B_dData_dList.C_List_Nil)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (let ref = (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st2)) in (let ty = (((v_compactCtorTy ref) args) (((v_compactFamilyTy family) params) ref)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dState.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = ref }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))

# 1660 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorsRest = (fun (fuel : int) (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dState.t_PState) (acc : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if ((Frontend_dParser_dState.v_atSym st) "|") then ((Base_dCheck.v_step (((v_parseCompactCtor family) params) (Frontend_dParser_dState.v_advance st))) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dState.t_PState) -> (((((v_parseCompactCtorsRest (fuel - 1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, acc))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1654 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtors = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseCompactCtor family) params) st)) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dState.t_PState) -> (((((v_parseCompactCtorsRest (Frontend_dParser_dState.v_stateFuel st1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))))))

# 1717 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFieldBody = (fun (st : Frontend_dParser_dState.t_PState) (nid : int) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Field_fieldName = name; Frontend_dAst.f_Field_fieldType = ty; Frontend_dAst.f_Field_fieldRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1714 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseField = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstFieldKind) v_semField) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseFieldBody st0) (st0).Frontend_dParser_dState.f_PState_openNodeId))))

# 1703 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (fieldCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__561; Base_dLoc.f_Pos_posCol = dtb__562; Base_dLoc.f_Pos_posOffset = dtb__563; Base_dLoc.f_Pos_posEndOffset = dtb__564 } -> (if (dtb__562 = fieldCol) then ((Base_dCheck.v_step (v_parseField st)) (fun (fld : Frontend_dAst.t_Field) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseFieldList (fuel - 1)) st1) fieldCol)) (fun (rest : Frontend_dAst.t_Field B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (fld, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__562 > fieldCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInRecord) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1695 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFields = (fun (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__565; Base_dLoc.f_Pos_posCol = dtb__566; Base_dLoc.f_Pos_posOffset = dtb__567; Base_dLoc.f_Pos_posEndOffset = dtb__568 } -> (if ((Frontend_dParser_dState.v_layoutContinuesAt st) dtb__566) then (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__566))) st) (fun (stF : Frontend_dParser_dState.t_PState) -> (((v_parseFieldList (Frontend_dParser_dState.v_stateFuel stF)) stF) dtb__566))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1024 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecordExport = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseParams (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st3b) "where")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseFields st4)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dState.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__569; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__570 } -> (let decl = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__569, dtb__570, lin, (((v_declRefAt st) ds) st6))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st6 })))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1672 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecord = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseParams (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseFields st4)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dState.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__571; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__572 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__571, dtb__572, lin, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 1779 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassParams = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__573; Frontend_dLexer.f_PTok_ptokPos = dtb__574 } -> (match dtb__573 with
  | Frontend_dLexer.C_Tok_TSym (dtb__575) -> (if (dtb__575 = "(") then (if (v_parenIsMemberList st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parsePiNames (fuel - 1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((Frontend_dParser_dState.v_withLayout Frontend_dParser_dState.C_Layout_LayoutOff) st3) (fun (stK : Frontend_dParser_dState.t_PState) -> ((v_parseExpr (Frontend_dParser_dState.v_stateFuel stK)) stK)))) (fun (kind : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st4) ")")) (fun (st5 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseClassParams (fuel - 1)) st5)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st6 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_ClassParam_classParamName = n; Frontend_dAst.f_ClassParam_classParamKind = (B_dData_dMaybe.C_Maybe_Just (kind)) })) names)) rest); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__576) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseClassParams (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_ClassParam_classParamName = name; Frontend_dAst.f_ClassParam_classParamKind = B_dData_dMaybe.C_Maybe_Nothing }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1081 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassHead = (fun (st : Frontend_dParser_dState.t_PState) -> (if (v_classSupersFollow st) then ((Base_dCheck.v_bind ((v_parseClassSupers (Frontend_dParser_dState.v_stateFuel st)) st)) (fun (p : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dParser_dState.t_PState) B_dData_dTuple.t_Tuple2) -> (let supers = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseClassParams (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = supers }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))) else ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseClassParams (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1812 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigBody = (fun (st : Frontend_dParser_dState.t_PState) (nid : int) -> ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseCtxThenExpr (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st3 : Frontend_dParser_dState.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__577; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__578 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassMethod_classMethodName = name; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__577; Frontend_dAst.f_ClassMethod_classMethodType = dtb__578; Frontend_dAst.f_ClassMethod_classMethodRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1808 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSig = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstMethodKind) v_semMethod) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseMethodSigBody st0) (st0).Frontend_dParser_dState.f_PState_openNodeId))))

# 1797 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMethodSigList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (methodCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__579; Base_dLoc.f_Pos_posCol = dtb__580; Base_dLoc.f_Pos_posOffset = dtb__581; Base_dLoc.f_Pos_posEndOffset = dtb__582 } -> (if (dtb__580 = methodCol) then ((Base_dCheck.v_step (v_parseMethodSig st)) (fun (m : Frontend_dAst.t_ClassMethod) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseMethodSigList (fuel - 1)) st1) methodCol)) (fun (rest : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (m, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__580 > methodCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInClass) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1789 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigs = (fun (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__583; Base_dLoc.f_Pos_posCol = dtb__584; Base_dLoc.f_Pos_posOffset = dtb__585; Base_dLoc.f_Pos_posEndOffset = dtb__586 } -> (if ((Frontend_dParser_dState.v_layoutContinuesAt st) dtb__584) then (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__584))) st) (fun (stM : Frontend_dParser_dState.t_PState) -> (((v_parseMethodSigList (Frontend_dParser_dState.v_stateFuel stM)) stM) dtb__584))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1053 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExport = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseClassExportMembers st2)) (fun (members : Frontend_dAst.t_ExportMembers) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseMethodSigs st4)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st5 : Frontend_dParser_dState.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st5))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType ((h).f_ClassHead_classHeadName, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))

# 1760 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClass = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseMethodSigs st3)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st4))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))

# 1914 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (if (v_instanceMethodStart st) then ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((((v_parseSignature st1) false) name) ds) else (((v_parseClause st1) name) ds)))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedInstanceMethod)))

# 1903 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDecl = (fun (st : Frontend_dParser_dState.t_PState) -> (if (v_instanceMethodStart st) then ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseInstanceDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dState.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dState.v_peekPos st0) }))) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedInstanceMethod)))

# 1893 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseInstanceDeclList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (declCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__587; Base_dLoc.f_Pos_posCol = dtb__588; Base_dLoc.f_Pos_posOffset = dtb__589; Base_dLoc.f_Pos_posEndOffset = dtb__590 } -> (if (dtb__588 = declCol) then ((Base_dCheck.v_step (v_parseInstanceDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseInstanceDeclList (fuel - 1)) st1) declCol)) (fun (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (decl, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__588 > declCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInInstance) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1885 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceBody = (fun (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__591; Base_dLoc.f_Pos_posCol = dtb__592; Base_dLoc.f_Pos_posOffset = dtb__593; Base_dLoc.f_Pos_posEndOffset = dtb__594 } -> (if ((Frontend_dParser_dState.v_layoutContinuesAt st) dtb__592) then (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__592))) st) (fun (stI : Frontend_dParser_dState.t_PState) -> (((v_parseInstanceDeclList (Frontend_dParser_dState.v_stateFuel stI)) stI) dtb__592))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1840 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceTail = (fun (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) (head : Frontend_dAst.t_Expr) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseInstanceBody st3)) (fun (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DInstance (ctxE, head, methods, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))

# 1829 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstance = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "instance")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseCtxThenExpr (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__595; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__596 } -> (((((v_parseInstanceTail dtb__595) dtb__596) st) ds) st2)
  | _ -> failwith "DT: impossible branch"
))))))

# 1969 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtorBody = (fun (st : Frontend_dParser_dState.t_PState) (nid : int) -> ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dState.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dState.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1966 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtor = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstCtorKind) v_semCtor) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseCtorBody st0) (st0).Frontend_dParser_dState.f_PState_openNodeId))))

# 1955 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCtorList = (fun (fuel : int) (st : Frontend_dParser_dState.t_PState) (ctorCol : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__597; Base_dLoc.f_Pos_posCol = dtb__598; Base_dLoc.f_Pos_posOffset = dtb__599; Base_dLoc.f_Pos_posEndOffset = dtb__600 } -> (if (dtb__598 = ctorCol) then ((Base_dCheck.v_step (v_parseCtor st)) (fun (ctor : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseCtorList (fuel - 1)) st1) ctorCol)) (fun (rest : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (ctor, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__598 > ctorCol) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_UnexpectedIndentInData) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1947 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtors = (fun (st : Frontend_dParser_dState.t_PState) -> (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__601; Base_dLoc.f_Pos_posCol = dtb__602; Base_dLoc.f_Pos_posOffset = dtb__603; Base_dLoc.f_Pos_posEndOffset = dtb__604 } -> (if ((Frontend_dParser_dState.v_layoutContinuesAt st) dtb__602) then (((Frontend_dParser_dState.v_withLayout (Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__602))) st) (fun (stC : Frontend_dParser_dState.t_PState) -> (((v_parseCtorList (Frontend_dParser_dState.v_stateFuel stC)) stC) dtb__602))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1571 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataDeclAfterHead = (fun (kind : Frontend_dAst.t_DataKind) (lin : bool) (name : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (if ((Frontend_dParser_dState.v_atSym st) "=") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (((v_parseCompactCtors name) params) st1)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseDeriving st2)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st3 : Frontend_dParser_dState.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__605; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__606 } -> (let ty = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dState.v_spanOf st) st1)))) in (let decl = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__605, dtb__606, kind, Frontend_dAst.C_DataStyle_DataCompact, lin, (((v_declRefAt st) ds) st3))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseExpr (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (ty : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseCtors st3)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st4 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseDeriving st4)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st5 : Frontend_dParser_dState.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__607; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__608 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__607, dtb__608, kind, Frontend_dAst.C_DataStyle_DataFull, lin, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))))

# 1018 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExportLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseParams (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((((((v_parseDataDeclAfterHead kind) lin) name) params) st3b) ds)) (fun (decl : Frontend_dAst.t_Decl) (st4 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))

# 1012 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExport = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (((((v_parseDataExportLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) ds))

# 1015 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtypeExport = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (((((v_parseDataExportLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) ds))

# 958 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearExport = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st1) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__609; Frontend_dLexer.f_PTok_ptokPos = dtb__610 } -> (match dtb__609 with
  | Frontend_dLexer.C_Tok_TKw (dtb__611) -> (if (dtb__611 = "data") then (((v_parseDataExport true) st1) ds) else (if (dtb__611 = "newtype") then (((v_parseNewtypeExport true) st1) ds) else (if (dtb__611 = "record") then (((v_parseRecordExport true) st1) ds) else (((v_ps1 st1) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 867 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedPlain = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__612; Frontend_dLexer.f_PTok_ptokPos = dtb__613 } -> (match dtb__612 with
  | Frontend_dLexer.C_Tok_TSym (dtb__614) -> (((v_parseExportedValue op) st) ds)
  | Frontend_dLexer.C_Tok_TIdent (dtb__615) -> (((v_parseExportedValue op) st) ds)
  | Frontend_dLexer.C_Tok_TKw (dtb__616) -> (if (dtb__616 = "data") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else (((v_parseDataExport false) st) ds)) else (if (dtb__616 = "newtype") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else (((v_parseNewtypeExport false) st) ds)) else (if (dtb__616 = "linear") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else ((v_parseLinearExport st) ds)) else (if (dtb__616 = "record") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else (((v_parseRecordExport false) st) ds)) else (if (dtb__616 = "class") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else ((v_parseClassExport st) ds)) else (if (dtb__616 = "axiom") then (((v_parseAxiomExport op) st) ds) else (if (dtb__616 = "extern") then (((v_parseExternExport op) st) ds) else (if (dtb__616 = "transparent") then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else (if (dtb__616 = "opaque") then (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value signature"))) "value signature") else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl))))))))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 861 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atKw st1) "opaque") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st1) "opaque")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityOpaque))) st2) ds))) else (if ((Frontend_dParser_dState.v_atKw st1) "transparent") then ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st1) "transparent")) (fun (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityTransparent))) st2) ds))) else (if ((v_atIdentName st1) "abstract") then ((Base_dCheck.v_step (Frontend_dParser_dState.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dState.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityAbstract))) st2) ds))) else (((v_parseExportedPlain B_dData_dMaybe.C_Maybe_Nothing) st1) ds)))))))

# 853 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDecl = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseExportDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dState.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dState.v_peekPos st0) }))))

# 1565 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseParams (Frontend_dParser_dState.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dState.t_PState) -> ((((((v_parseDataDeclAfterHead kind) lin) name) params) st3) ds))))))))

# 1558 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseData = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (((((v_parseDataLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) ds))

# 1561 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtype = (fun (lin : bool) (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (((((v_parseDataLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) ds))

# 1547 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearDecl = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> ((Base_dCheck.v_bind ((Frontend_dParser_dState.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dState.t_PState) -> (let nd_uscrut3 = (Frontend_dParser_dState.v_peekTok st1) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__617; Frontend_dLexer.f_PTok_ptokPos = dtb__618 } -> (match dtb__617 with
  | Frontend_dLexer.C_Tok_TKw (dtb__619) -> (if (dtb__619 = "data") then (((v_parseData true) st1) ds) else (if (dtb__619 = "newtype") then (((v_parseNewtype true) st1) ds) else (if (dtb__619 = "record") then (((v_parseRecord true) st1) ds) else (((v_ps1 st1) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1243 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeclBody = (fun (st : Frontend_dParser_dState.t_PState) (ds : t_DeclStart) -> (let nd_uscrut2 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__620; Frontend_dLexer.f_PTok_ptokPos = dtb__621 } -> (match dtb__620 with
  | Frontend_dLexer.C_Tok_TSym (dtb__622) -> (if (dtb__622 = "(") then ((Base_dCheck.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((((v_parseSignature st1) true) name) ds) else (((v_parseClause st1) name) ds)))) else (if (Frontend_dParser_dState.v_isReservedValueName dtb__622) then ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl) else (let st1 = (Frontend_dParser_dState.v_advance st) in (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((((v_parseSignature st1) true) dtb__622) ds) else (((v_parseClause st1) dtb__622) ds)))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__623) -> ((Base_dCheck.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dState.t_PState) -> (if ((Frontend_dParser_dState.v_atSym st1) ":") then ((((v_parseSignature st1) true) name) ds) else (((v_parseClause st1) name) ds))))
  | Frontend_dLexer.C_Tok_TKw (dtb__624) -> (if (dtb__624 = "data") then (((v_parseData false) st) ds) else (if (dtb__624 = "newtype") then (((v_parseNewtype false) st) ds) else (if (dtb__624 = "linear") then ((v_parseLinearDecl st) ds) else (if (dtb__624 = "axiom") then ((v_parseAxiom st) ds) else (if (dtb__624 = "extern") then ((v_parseExtern st) ds) else (if (dtb__624 = "record") then (((v_parseRecord false) st) ds) else (if (dtb__624 = "class") then ((v_parseClass st) ds) else (if (dtb__624 = "instance") then ((v_parseInstance st) ds) else ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)))))))))
  | _ -> ((v_ps0 st) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1235 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDecl = (fun (st : Frontend_dParser_dState.t_PState) -> ((((Frontend_dParser_dState.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dState.t_PState) -> ((v_parseDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dState.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dState.v_peekPos st0) }))))

# 788 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityOrDecl = (fun (st : Frontend_dParser_dState.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dState.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__625; Frontend_dLexer.f_PTok_ptokPos = dtb__626 } -> (match dtb__625 with
  | Frontend_dLexer.C_Tok_TKw (dtb__627) -> (if (dtb__627 = "infixl") then ((Base_dCheck.v_step (((v_parseFixityDecl st) 1) dtb__626)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__627 = "infixr") then ((Base_dCheck.v_step (((v_parseFixityDecl st) 2) dtb__626)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__627 = "infix") then ((Base_dCheck.v_step (((v_parseFixityDecl st) 0) dtb__626)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__627 = "macro") then ((Base_dCheck.v_step ((v_parseMacroDecl st) dtb__626)) (fun (md : Frontend_dAst.t_MacroDecl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = (B_dData_dMaybe.C_Maybe_Just (md)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (v_exportStart st) then (v_parseExportDecl st) else (if (v_opacityStart st) then (v_parseOpacityDecl st) else ((Base_dCheck.v_step (v_parseDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))))
  | _ -> (if (v_exportStart st) then (v_parseExportDecl st) else (if (v_opacityStart st) then (v_parseOpacityDecl st) else ((Base_dCheck.v_step (v_parseDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dState.t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
)
  | _ -> failwith "DT: impossible branch"
)))

# 658 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDecls = (fun (recover : bool) (fuel : int) (st : Frontend_dParser_dState.t_PState) (blockCol : int) (acc : t_DeclAcc) (blocks : t_DeclBlock) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "parser") else (if (Frontend_dParser_dState.v_isEof st) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_reverseDeclAcc acc); B_dData_dTuple.f_Tuple3_t3_u1 = st; B_dData_dTuple.f_Tuple3_t3_u2 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dState.v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__628; Base_dLoc.f_Pos_posCol = dtb__629; Base_dLoc.f_Pos_posOffset = dtb__630; Base_dLoc.f_Pos_posEndOffset = dtb__631 } -> (if (dtb__629 = blockCol) then (match (v_parseFixityOrDecl st) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__632) -> (if recover then (let st2 = ((v_recoverDecl st) blockCol) in ((Base_dCheck.v_bind ((((((v_parseDecls true) (fuel - 1)) st2) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dState.t_PState, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__633; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__634; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__635 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__633; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__634; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__632, dtb__635)) }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiagnostic.C_Check_ErrC (dtb__632)))
  | Base_dDiagnostic.C_Check_OkC (dtb__636) -> (let pd = (B_dData_dTuple_dOps.v_firstOf dtb__636) in (let st1 = (B_dData_dTuple_dOps.v_secondOf dtb__636) in (let acc2 = ((v_addParsedDecl pd) acc) in (let verdict = ((v_blockStep blocks) pd) in (match (B_dData_dTuple_dOps.v_firstOf verdict) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__637) -> (if recover then ((Base_dCheck.v_bind ((((((v_parseDecls true) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))) (fun (r : (t_DeclAcc, Frontend_dParser_dState.t_PState, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__638; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__639; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__640 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__638; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__639; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__637, dtb__640)) }))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_ErrC (dtb__637)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_parseDecls recover) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) else (if recover then ((Base_dCheck.v_bind ((((((v_parseDecls true) (fuel - 1)) ((v_recoverDecl st) blockCol)) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dState.t_PState, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__641; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__642; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__643 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__641; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__642; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (((v_declColumnDiag st) blockCol), dtb__643)) }))
  | _ -> failwith "DT: impossible branch"
))) else (((v_ps1 st) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedDeclAtColumn ((string_of_int blockCol)))) (string_of_int blockCol))))
  | _ -> failwith "DT: impossible branch"
))))

# 323 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceFile = (fun (recover : bool) (st : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step (v_parseModDecl st)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dState.t_PState) -> ((Base_dCheck.v_step ((v_parseImports (Frontend_dParser_dState.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dState.t_PState) -> (match imp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__644; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__645 } -> (if (Frontend_dParser_dState.v_isEof st2) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__644; Frontend_dAst.f_SourceFile_sourceFileFixities = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileMacros = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileDecls = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__645; Frontend_dAst.f_SourceFile_sourceFileOpacity = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dState.v_peekPos st2) with
  | { Base_dLoc.f_Pos_posLine = dtb__646; Base_dLoc.f_Pos_posCol = dtb__647; Base_dLoc.f_Pos_posOffset = dtb__648; Base_dLoc.f_Pos_posEndOffset = dtb__649 } -> (let stD = { st2 with Frontend_dParser_dState.f_PState_layoutStackOf = (B_dData_dList.C_List__x58__x58_ ((Frontend_dParser_dState.C_Layout_LayoutBlock (dtb__647)), (st2).Frontend_dParser_dState.f_PState_layoutStackOf)) } in ((Base_dCheck.v_bind ((((((v_parseDecls recover) (Frontend_dParser_dState.v_stateFuel stD)) stD) dtb__647) v_emptyDeclAcc) v_emptyDeclBlock)) (fun (r : (t_DeclAcc, Frontend_dParser_dState.t_PState, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__650; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__651; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__652 } -> (match dtb__650 with
  | { f_DeclAcc_declAccFixities = dtb__653; f_DeclAcc_declAccDecls = dtb__654; f_DeclAcc_declAccExports = dtb__655; f_DeclAcc_declAccOpacity = dtb__656; f_DeclAcc_declAccMacros = dtb__657 } -> (let sf = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__644; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__653; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb__657; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__654; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__655; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__645; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__656 } in (if (Frontend_dParser_dState.v_isEof dtb__651) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__652 })) else (if recover then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 }; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__652) (B_dData_dList.C_List__x58__x58_ ((v_endOfInputDiag dtb__651), B_dData_dList.C_List_Nil))) })) else ((v_ps0 dtb__651) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedEndOfInput))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 91 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceCore = (fun (events : Frontend_dParser_dState.t_EventMode) (file : string) (source : string) -> (let nd_uscrut3 = (Frontend_dLexer.v_lexSourceWithComments source) in (match nd_uscrut3 with
  | Base_dDiagnostic.C_Check_OkC (dtb__658) -> (match dtb__658 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__659; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__660 } -> (let st0 = (((((Frontend_dParser_dState.v_mkState file) source) dtb__659) Frontend_dParser_dState.C_ParseMode_PmTool) events) in (match ((v_parseSourceFile false) st0) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__661) -> (Base_dDiagnostic.C_Check_ErrC (dtb__661))
  | Base_dDiagnostic.C_Check_OkC (dtb__662) -> (Base_dDiagnostic.C_Check_OkC ({ f_ParsedCore_pcSource = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__662)); f_ParsedCore_pcComments = dtb__660; f_ParsedCore_pcToks = dtb__659; f_ParsedCore_pcFin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__662)) }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__663) -> (Base_dDiagnostic.C_Check_ErrC (dtb__663))
  | _ -> failwith "DT: impossible branch"
)))

# 108 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceDetailed = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dState.C_EventMode_EvFull) file) source) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__664) -> (Base_dDiagnostic.C_Check_ErrC (dtb__664))
  | Base_dDiagnostic.C_Check_OkC (dtb__665) -> (let events = (Frontend_dParser_dState.v_eventsOf (dtb__665).f_ParsedCore_pcFin) in (let toks = (((Frontend_dCst.v_lexTokensOf source) (dtb__665).f_ParsedCore_pcToks) (dtb__665).f_ParsedCore_pcComments) in (let cst = (((((((Frontend_dCst.v_nestToTreeWithSurface toks) events) ((Frontend_dCst.v_parenEntriesOf (dtb__665).f_ParsedCore_pcToks) events)) ((dtb__665).f_ParsedCore_pcFin).Frontend_dParser_dState.f_PState_backtickShapes) ((dtb__665).f_ParsedCore_pcFin).Frontend_dParser_dState.f_PState_sectionShapes) ((dtb__665).f_ParsedCore_pcFin).Frontend_dParser_dState.f_PState_interpMultis) ((dtb__665).f_ParsedCore_pcFin).Frontend_dParser_dState.f_PState_templateHoles) in (Base_dDiagnostic.C_Check_OkC ({ f_ParsedSource_parsedFile = (Frontend_dAstView.v_ofTree cst); f_ParsedSource_parsedComments = (dtb__665).f_ParsedCore_pcComments; f_ParsedSource_parsedRawToks = (dtb__665).f_ParsedCore_pcToks; f_ParsedSource_parsedCst = cst; f_ParsedSource_parsedToks = toks })))))
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceWithComments = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dState.C_EventMode_EvNone) file) source) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__666) -> (Base_dDiagnostic.C_Check_ErrC (dtb__666))
  | Base_dDiagnostic.C_Check_OkC (dtb__667) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__667).f_ParsedCore_pcSource; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__667).f_ParsedCore_pcComments }))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSource = (fun (file : string) (source : string) -> (let nd_uscrut2 = ((v_parseSourceWithComments file) source) in (match nd_uscrut2 with
  | Base_dDiagnostic.C_Check_OkC (dtb__668) -> (match dtb__668 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__669; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__670 } -> (Base_dDiagnostic.C_Check_OkC (dtb__669))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__671) -> (Base_dDiagnostic.C_Check_ErrC (dtb__671))
  | _ -> failwith "DT: impossible branch"
)))

# 3201 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecoveringTokens = (fun (file : string) (source : string) (mode : Frontend_dParser_dState.t_ParseMode) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dState.v_mkState file) source) toks) mode) Frontend_dParser_dState.C_EventMode_EvLayout) in ((Base_dCheck.v_bind ((v_parseSourceFile true) st0)) (fun (p : ((Frontend_dAst.t_SourceFile, Frontend_dParser_dState.t_PState) B_dData_dTuple.t_Tuple2, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let fin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf p)) in (let events = (Frontend_dParser_dState.v_eventsOf fin) in (let parens = ((Frontend_dCst.v_parenEntriesOf toks) events) in (let holes = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) (fin).Frontend_dParser_dState.f_PState_templateHoles) in (let facts = ((((Frontend_dCst.v_fixityFactsOfParts parens) (fin).Frontend_dParser_dState.f_PState_backtickShapes) (fin).Frontend_dParser_dState.f_PState_sectionShapes) holes) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = facts }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))))))

# 3189 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecovering = (fun (file : string) (source : string) -> ((Base_dCheck.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((((v_parseSourceRecoveringTokens file) source) Frontend_dParser_dState.C_ParseMode_PmStrict) toks))))

# 65 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFile = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__672; f_ParsedSource_parsedComments = dtb__673; f_ParsedSource_parsedRawToks = dtb__674; f_ParsedSource_parsedCst = dtb__675; f_ParsedSource_parsedToks = dtb__676 } -> dtb__672
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedComments = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__677; f_ParsedSource_parsedComments = dtb__678; f_ParsedSource_parsedRawToks = dtb__679; f_ParsedSource_parsedCst = dtb__680; f_ParsedSource_parsedToks = dtb__681 } -> dtb__678
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedRawToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__682; f_ParsedSource_parsedComments = dtb__683; f_ParsedSource_parsedRawToks = dtb__684; f_ParsedSource_parsedCst = dtb__685; f_ParsedSource_parsedToks = dtb__686 } -> dtb__684
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedCst = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__687; f_ParsedSource_parsedComments = dtb__688; f_ParsedSource_parsedRawToks = dtb__689; f_ParsedSource_parsedCst = dtb__690; f_ParsedSource_parsedToks = dtb__691 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__692; f_ParsedSource_parsedComments = dtb__693; f_ParsedSource_parsedRawToks = dtb__694; f_ParsedSource_parsedCst = dtb__695; f_ParsedSource_parsedToks = dtb__696 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcSource = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__697; f_ParsedCore_pcComments = dtb__698; f_ParsedCore_pcToks = dtb__699; f_ParsedCore_pcFin = dtb__700 } -> dtb__697
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcComments = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__701; f_ParsedCore_pcComments = dtb__702; f_ParsedCore_pcToks = dtb__703; f_ParsedCore_pcFin = dtb__704 } -> dtb__702
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcToks = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__705; f_ParsedCore_pcComments = dtb__706; f_ParsedCore_pcToks = dtb__707; f_ParsedCore_pcFin = dtb__708 } -> dtb__707
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcFin = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__709; f_ParsedCore_pcComments = dtb__710; f_ParsedCore_pcToks = dtb__711; f_ParsedCore_pcFin = dtb__712 } -> dtb__712
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccFixities = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__713; f_DeclAcc_declAccDecls = dtb__714; f_DeclAcc_declAccExports = dtb__715; f_DeclAcc_declAccOpacity = dtb__716; f_DeclAcc_declAccMacros = dtb__717 } -> dtb__713
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccDecls = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__718; f_DeclAcc_declAccDecls = dtb__719; f_DeclAcc_declAccExports = dtb__720; f_DeclAcc_declAccOpacity = dtb__721; f_DeclAcc_declAccMacros = dtb__722 } -> dtb__719
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccExports = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__723; f_DeclAcc_declAccDecls = dtb__724; f_DeclAcc_declAccExports = dtb__725; f_DeclAcc_declAccOpacity = dtb__726; f_DeclAcc_declAccMacros = dtb__727 } -> dtb__725
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccOpacity = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__728; f_DeclAcc_declAccDecls = dtb__729; f_DeclAcc_declAccExports = dtb__730; f_DeclAcc_declAccOpacity = dtb__731; f_DeclAcc_declAccMacros = dtb__732 } -> dtb__731
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccMacros = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__733; f_DeclAcc_declAccDecls = dtb__734; f_DeclAcc_declAccExports = dtb__735; f_DeclAcc_declAccOpacity = dtb__736; f_DeclAcc_declAccMacros = dtb__737 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFixity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__738; f_ParsedDecl_parsedDecl = dtb__739; f_ParsedDecl_parsedExport = dtb__740; f_ParsedDecl_parsedOpacity = dtb__741; f_ParsedDecl_parsedMacro = dtb__742 } -> dtb__738
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedDecl = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__743; f_ParsedDecl_parsedDecl = dtb__744; f_ParsedDecl_parsedExport = dtb__745; f_ParsedDecl_parsedOpacity = dtb__746; f_ParsedDecl_parsedMacro = dtb__747 } -> dtb__744
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedExport = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__748; f_ParsedDecl_parsedDecl = dtb__749; f_ParsedDecl_parsedExport = dtb__750; f_ParsedDecl_parsedOpacity = dtb__751; f_ParsedDecl_parsedMacro = dtb__752 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedOpacity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__753; f_ParsedDecl_parsedDecl = dtb__754; f_ParsedDecl_parsedExport = dtb__755; f_ParsedDecl_parsedOpacity = dtb__756; f_ParsedDecl_parsedMacro = dtb__757 } -> dtb__756
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedMacro = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__758; f_ParsedDecl_parsedDecl = dtb__759; f_ParsedDecl_parsedExport = dtb__760; f_ParsedDecl_parsedOpacity = dtb__761; f_ParsedDecl_parsedMacro = dtb__762 } -> dtb__762
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartId = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__763; f_DeclStart_declStartPos = dtb__764 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartPos = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__765; f_DeclStart_declStartPos = dtb__766 } -> dtb__766
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shModDecl = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__767; f_SourceHeader_shImports = dtb__768; f_SourceHeader_shReexports = dtb__769 } -> dtb__767
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shImports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__770; f_SourceHeader_shImports = dtb__771; f_SourceHeader_shReexports = dtb__772 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shReexports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__773; f_SourceHeader_shImports = dtb__774; f_SourceHeader_shReexports = dtb__775 } -> dtb__775
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpen = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__776; f_DeclBlock_dbClauses = dtb__777; f_DeclBlock_dbFirst = dtb__778; f_DeclBlock_dbResume = dtb__779 } -> dtb__776
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClauses = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__780; f_DeclBlock_dbClauses = dtb__781; f_DeclBlock_dbFirst = dtb__782; f_DeclBlock_dbResume = dtb__783 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbFirst = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__784; f_DeclBlock_dbClauses = dtb__785; f_DeclBlock_dbFirst = dtb__786; f_DeclBlock_dbResume = dtb__787 } -> dtb__786
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbResume = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__788; f_DeclBlock_dbClauses = dtb__789; f_DeclBlock_dbFirst = dtb__790; f_DeclBlock_dbResume = dtb__791 } -> dtb__791
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadName = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__792; f_ClassHead_classHeadParams = dtb__793; f_ClassHead_classHeadSupers = dtb__794 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 1077 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadParams = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__795; f_ClassHead_classHeadParams = dtb__796; f_ClassHead_classHeadSupers = dtb__797 } -> dtb__796
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadSupers = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__798; f_ClassHead_classHeadParams = dtb__799; f_ClassHead_classHeadSupers = dtb__800 } -> dtb__800
  | _ -> failwith "DT: impossible branch"
))
