open Vuna_runtime
type t_ParsedSource = { f_ParsedSource_parsedFile : Frontend_dAst.t_SourceFile; f_ParsedSource_parsedComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedSource_parsedRawToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedSource_parsedCst : Frontend_dCst.t_CstNode; f_ParsedSource_parsedToks : Frontend_dCst.t_CstToken B_dData_dList.t_List }
and t_ParsedCore = { f_ParsedCore_pcSource : Frontend_dAst.t_SourceFile; f_ParsedCore_pcComments : Frontend_dLexer.t_Comment B_dData_dList.t_List; f_ParsedCore_pcToks : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_ParsedCore_pcFin : Frontend_dParser_dSupport.t_PState }
and t_DeclAcc = { f_DeclAcc_declAccFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_DeclAcc_declAccDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DeclAcc_declAccExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List; f_DeclAcc_declAccOpacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List; f_DeclAcc_declAccMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List }
and t_ParsedDecl = { f_ParsedDecl_parsedFixity : Frontend_dAst.t_FixityDecl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedDecl : Frontend_dAst.t_Decl B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedExport : Frontend_dAst.t_ExportSpec B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedOpacity : Frontend_dAst.t_OpacitySpec B_dData_dMaybe.t_Maybe; f_ParsedDecl_parsedMacro : Frontend_dAst.t_MacroDecl B_dData_dMaybe.t_Maybe }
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
let v_endOfInputDiag = (fun (st : Frontend_dParser_dSupport.t_PState) -> (((v_psDiagAt st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfInput) [||]))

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

# 159 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclAcc = { f_DeclAcc_declAccFixities = B_dData_dList.C_List_Nil; f_DeclAcc_declAccDecls = B_dData_dList.C_List_Nil; f_DeclAcc_declAccExports = B_dData_dList.C_List_Nil; f_DeclAcc_declAccOpacity = B_dData_dList.C_List_Nil; f_DeclAcc_declAccMacros = B_dData_dList.C_List_Nil }

# 175 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declRefAt = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) (end_ : Frontend_dParser_dSupport.t_PState) -> { Frontend_dAst.f_NodeRef_nodeRefId = (ds).f_DeclStart_declStartId; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) end_) })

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
  | C_BindingItem_BISig (dtb__11, dtb__12, dtb__13) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemBindingSig (dtb__11, dtb__12, dtb__13))))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemMacro (dtb__14, arity))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semMacroAtom = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__15, dtb__16, dtb__17) -> (match dtb__15 with
  | Frontend_dAst.C_Expr_EVar (dtb__18, dtb__19) -> ((v_semMacroNamed (B_dData_dList.v_length dtb__16)) dtb__18)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__20, dtb__21) -> ((v_semMacroNamed 0) dtb__20)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 249 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleRet = (fun (_u : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) -> B_dData_dMaybe.C_Maybe_Nothing)

# 281 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerBudget = 4096

# 430 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportItemOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportMembers) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__22) -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, dtb__22, mc2))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XTypeSome (mc0, B_dData_dList.C_List_Nil, mc2))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (mc0, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespaceBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "module")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st2)) (fun (name : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st3) "as") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "as")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st4)) (fun (alias : string) (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, (B_dData_dMaybe.C_Maybe_Just (alias)), { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st5) })); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (name, B_dData_dMaybe.C_Maybe_Nothing, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))

# 449 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportNamespace = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semExportNamespace) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseExportNamespaceBody st0))))

# 480 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reexportPrefix = (fun (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> dtb__23
  | B_dData_dMaybe.C_Maybe_Nothing -> (imp).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Frontend/Parser.vuna"
let v_qualifyExportItem = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__24, dtb__25, dtb__26) -> (Frontend_dAst.C_ExportItem_XNamespace (dtb__24, dtb__25, dtb__26))
  | Frontend_dAst.C_ExportItem_XModule (dtb__27, dtb__28) -> (Frontend_dAst.C_ExportItem_XModule (dtb__27, dtb__28))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__29, dtb__30, dtb__31) -> (Frontend_dAst.C_ExportItem_XTypeSome ((String.concat "" [mc0; "."; dtb__29]), dtb__30, dtb__31))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__32, dtb__33) -> (Frontend_dAst.C_ExportItem_XTypeAll ((String.concat "" [mc0; "."; dtb__32]), dtb__33))
  | Frontend_dAst.C_ExportItem_XBare (dtb__34, dtb__35) -> (Frontend_dAst.C_ExportItem_XBare ((String.concat "" [mc0; "."; dtb__34]), dtb__35))
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAlias = (fun (start : Base_dSource.t_Pos) (nid : int) (st : Frontend_dParser_dSupport.t_PState) (isQualified : bool) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "as") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "as")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st2)) (fun (alias : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = (B_dData_dMaybe.C_Maybe_Just (alias)); Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) start) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = isQualified; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) start) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 461 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportAfterKeyword = (fun (start : Base_dSource.t_Pos) (nid : int) (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "qualified") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "qualified")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseImportAlias start) nid) st1) true))) else ((((v_parseImportAlias start) nid) st) false)))

# 496 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpecBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "import")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseImportAfterKeyword (Frontend_dParser_dSupport.v_peekPos st)) (st).Frontend_dParser_dSupport.f_PState_openNodeId) st1))))

# 493 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseImportSpec = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semImport) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseImportSpecBody st0))))

# 558 "Vuna/Compiler/Frontend/Parser.vuna"
let v_emptyDeclBlock = { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_DeclBlock_dbResume = false }

# 562 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbMarkResume = (fun (b : t_DeclBlock) -> { b with f_DeclBlock_dbResume = true })

# 565 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClose = (fun (b : t_DeclBlock) -> { f_DeclBlock_dbOpen = B_dData_dMaybe.C_Maybe_Nothing; f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 569 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpenAt = (fun (n : string) (sp : Base_dSource.t_Span) (b : t_DeclBlock) -> (let first2 = (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) then (b).f_DeclBlock_dbFirst else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) sp) (b).f_DeclBlock_dbFirst)) in { f_DeclBlock_dbOpen = (B_dData_dMaybe.C_Maybe_Just (n)); f_DeclBlock_dbClauses = B_dData_dList.C_List_Nil; f_DeclBlock_dbFirst = first2; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume }))

# 575 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbAddClause = (fun (b : t_DeclBlock) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> { f_DeclBlock_dbOpen = (b).f_DeclBlock_dbOpen; f_DeclBlock_dbClauses = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = pats; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (b).f_DeclBlock_dbClauses)); f_DeclBlock_dbFirst = (b).f_DeclBlock_dbFirst; f_DeclBlock_dbResume = (b).f_DeclBlock_dbResume })

# 578 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyNullary = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> (match dtb__38 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_anyNullary dtb__37)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_findShadow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> (if ((Frontend_dAst.v_clauseSubsumedBy dtb__42) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__43)) else ((v_findShadow dtb__41) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shadowDiag = (fun (n : string) (sp : Base_dSource.t_Span) (firstSp : Base_dSource.t_Span) -> ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiag.f_Label_labelText = "an earlier clause already matches these values"; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelSecondary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_ClauseShadowed (n))) (((dtp_arrayInsertAt [||]) 0) n)))))

# 589 "Vuna/Compiler/Frontend/Parser.vuna"
let v_clauseVerdict = (fun (mc0 : t_DeclBlock) (mc1 : string) (mc2 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (if (v_anyNullary (mc0).f_DeclBlock_dbClauses) then (B_dData_dMaybe.C_Maybe_Just (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (mc3)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_DefinitionDuplicate (mc1))) (((dtp_arrayInsertAt [||]) 0) mc1))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (match ((v_findShadow (mc0).f_DeclBlock_dbClauses) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (B_dData_dMaybe.C_Maybe_Just ((((v_shadowDiag mc1) mc3) dtb__44)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
))

# 612 "Vuna/Compiler/Frontend/Parser.vuna"
let v_notAdjacentDiag = (fun (n : string) (sp : Base_dSource.t_Span) (firstSp : Base_dSource.t_Span) -> ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (firstSp)); Base_dDiag.f_Label_labelText = "the definition starts here"; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelSecondary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_ClauseNotAdjacent (n))) (((dtp_arrayInsertAt [||]) 0) n)))))

# 606 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reopenDiag = (fun (b : t_DeclBlock) (n : string) (sp : Base_dSource.t_Span) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (b).f_DeclBlock_dbFirst) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (B_dData_dMaybe.C_Maybe_Just ((((v_notAdjacentDiag n) sp) dtb__45)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockFun = (fun (b : t_DeclBlock) (n : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (if (dtb__46 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_clauseVerdict b) n) pats) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbAddClause b) pats) sp) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) }
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockSig = (fun (b : t_DeclBlock) (n : string) (sp : Base_dSource.t_Span) -> (match (b).f_DeclBlock_dbOpen with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (if (dtb__47 = n) then { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = b } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) (v_dbClose b)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_reopenDiag b) n) sp); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dbOpenAt n) sp) b) }
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStepRaw = (fun (mc0 : t_DeclBlock) (mc1 : t_ParsedDecl) -> (match mc1 with
  | { f_ParsedDecl_parsedFixity = dtb__48; f_ParsedDecl_parsedDecl = dtb__49; f_ParsedDecl_parsedExport = dtb__50; f_ParsedDecl_parsedOpacity = dtb__51; f_ParsedDecl_parsedMacro = dtb__52 } -> (match dtb__48 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__56 with
  | Frontend_dAst.C_Decl_DSig (dtb__57, dtb__58, dtb__59, dtb__60) -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_blockSig mc0) dtb__57) (Frontend_dAst.v_nodeRefSpan dtb__60))
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DFun (dtb__63, dtb__64, dtb__65, dtb__66) -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_blockFun mc0) dtb__63) dtb__64) (Frontend_dAst.v_nodeRefSpan dtb__66))
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match dtb__51 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dbClose mc0) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Frontend/Parser.vuna"
let v_blockStep = (fun (b : t_DeclBlock) (pd : t_ParsedDecl) -> (match ((v_blockStepRaw b) pd) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__72; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (b).f_DeclBlock_dbResume then B_dData_dMaybe.C_Maybe_Nothing else dtb__72); B_dData_dTuple.f_Tuple2_t2_u1 = { dtb__73 with f_DeclBlock_dbResume = false } }
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declColumnDiag = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let col = (string_of_int blockCol) in (((v_psDiagAt st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedDeclAtColumn (col))) (((dtp_arrayInsertAt [||]) 0) col))))

# 715 "Vuna/Compiler/Frontend/Parser.vuna"
let v_addParsedDecl = (fun (mc0 : t_ParsedDecl) (mc1 : t_DeclAcc) -> (match mc0 with
  | { f_ParsedDecl_parsedFixity = dtb__74; f_ParsedDecl_parsedDecl = dtb__75; f_ParsedDecl_parsedExport = dtb__76; f_ParsedDecl_parsedOpacity = dtb__77; f_ParsedDecl_parsedMacro = dtb__78 } -> (match mc1 with
  | { f_DeclAcc_declAccFixities = dtb__79; f_DeclAcc_declAccDecls = dtb__80; f_DeclAcc_declAccExports = dtb__81; f_DeclAcc_declAccOpacity = dtb__82; f_DeclAcc_declAccMacros = dtb__83 } -> (let fixities2 = (match dtb__74 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__79))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__79
  | _ -> failwith "DT: impossible branch"
) in (let decls2 = (match dtb__75 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__80))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__80
  | _ -> failwith "DT: impossible branch"
) in (let exports2 = (match dtb__76 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__81))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__81
  | _ -> failwith "DT: impossible branch"
) in (let opacity2 = (match dtb__77 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__82))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__82
  | _ -> failwith "DT: impossible branch"
) in (let macros2 = (match dtb__78 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__83))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__83
  | _ -> failwith "DT: impossible branch"
) in { f_DeclAcc_declAccFixities = fixities2; f_DeclAcc_declAccDecls = decls2; f_DeclAcc_declAccExports = exports2; f_DeclAcc_declAccOpacity = opacity2; f_DeclAcc_declAccMacros = macros2 })))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Frontend/Parser.vuna"
let v_reverseDeclAcc = (fun (mc0 : t_DeclAcc) -> (match mc0 with
  | { f_DeclAcc_declAccFixities = dtb__89; f_DeclAcc_declAccDecls = dtb__90; f_DeclAcc_declAccExports = dtb__91; f_DeclAcc_declAccOpacity = dtb__92; f_DeclAcc_declAccMacros = dtb__93 } -> { f_DeclAcc_declAccFixities = (B_dData_dList.v_reverse dtb__89); f_DeclAcc_declAccDecls = (B_dData_dList.v_reverse dtb__90); f_DeclAcc_declAccExports = (B_dData_dList.v_reverse dtb__91); f_DeclAcc_declAccOpacity = (B_dData_dList.v_reverse dtb__92); f_DeclAcc_declAccMacros = (B_dData_dList.v_reverse dtb__93) }
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Frontend/Parser.vuna"
let v_closesBracket = (fun (mc0 : Frontend_dLexer.t_Tok) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__94) -> (if (dtb__94 = ")") then true else (if (dtb__94 = "]") then true else (if (dtb__94 = "}") then true else false)))
  | _ -> false
))

# 770 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartsAt = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) (mc2 : int) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__95; Frontend_dLexer.f_PTok_ptokPos = dtb__96 } -> (if (if (mc0 = 0) then ((Base_dSource.v_posCol dtb__96) = mc2) else false) then (B_dData_dBool.v_not (v_closesBracket dtb__95)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declDepthAfter = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok) -> (match mc1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__97; Frontend_dLexer.f_PTok_ptokPos = dtb__98 } -> (match ((Frontend_dParser_dSupport.v_tokBracketStep dtb__97) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> dtb__99
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_skipToDeclLine = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (if (((v_declStartsAt mc2) dtb__100) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101)) else (((v_skipToDeclLine dtb__101) mc1) ((v_declDepthAfter mc2) dtb__100)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Frontend/Parser.vuna"
let v_skipPastDeclStart = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (((v_skipToDeclLine dtb__103) mc1) 0)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Frontend/Parser.vuna"
let v_recoverDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) -> (let rest = ((v_skipPastDeclStart (st).Frontend_dParser_dSupport.f_PState_toksOf) blockCol) in (let skipped = (bi_natSub (B_dData_dList.v_length (st).Frontend_dParser_dSupport.f_PState_toksOf) (B_dData_dList.v_length rest)) in { st with Frontend_dParser_dSupport.f_PState_toksOf = rest; Frontend_dParser_dSupport.f_PState_toksLeft = (B_dData_dList.v_length rest); Frontend_dParser_dSupport.f_PState_tokIndex = ((st).Frontend_dParser_dSupport.f_PState_tokIndex + skipped) })))

# 824 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportMarkerFollows = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__104; Frontend_dLexer.f_PTok_ptokPos = dtb__105 } -> (match dtb__104 with
  | Frontend_dLexer.C_Tok_TKw (dtb__106) -> (if (dtb__106 = "data") then true else (if (dtb__106 = "newtype") then true else (if (dtb__106 = "record") then true else (if (dtb__106 = "class") then true else (if (dtb__106 = "axiom") then true else (if (dtb__106 = "extern") then true else (if (dtb__106 = "linear") then true else (if (dtb__106 = "opaque") then true else (if (dtb__106 = "transparent") then true else (if (dtb__106 = "import") then true else false))))))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__107) -> (if (dtb__107 = ":") then false else true)
  | Frontend_dLexer.C_Tok_TIdent (dtb__108) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 818 "Vuna/Compiler/Frontend/Parser.vuna"
let v_exportStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__109; Frontend_dLexer.f_PTok_ptokPos = dtb__110 } -> (match dtb__109 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__111) -> (if (dtb__111 = "export") then (v_exportMarkerFollows (Frontend_dParser_dSupport.v_advance st)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 843 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__112; Frontend_dLexer.f_PTok_ptokPos = dtb__113 } -> (match dtb__112 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__114) -> (if (dtb__114 = "abstract") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__115) -> (if (dtb__115 = "opaque") then true else (if (dtb__115 = "transparent") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 903 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacityGiven = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 907 "Vuna/Compiler/Frontend/Parser.vuna"
let v_opacitySpecOf = (fun (mc0 : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (mc1 : string) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = mc1; Frontend_dAst.f_OpacitySpec_opacityKind = dtb__117; Frontend_dAst.f_OpacitySpec_opacitySpan = mc2 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_classSupersFollowGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__120; Frontend_dLexer.f_PTok_ptokPos = dtb__121 } -> (let nd_uscrut7 = dtb__120 in (match nd_uscrut7 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__122) -> ((v_classSupersFollowGo mc0) dtb__119)
  | Frontend_dLexer.C_Tok_TEof -> ((v_classSupersFollowGo mc0) dtb__119)
  | Frontend_dLexer.C_Tok_TSym (dtb__123) -> (if (dtb__123 = "=>") then (mc0 = 0) else (if (dtb__123 = "(") then ((v_classSupersFollowGo (mc0 + 1)) dtb__119) else (if (dtb__123 = ")") then ((v_classSupersFollowGo (if (mc0 > 0) then (mc0 - 1) else 0)) dtb__119) else ((v_classSupersFollowGo mc0) dtb__119))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__124, dtb__125, dtb__126) -> ((v_classSupersFollowGo mc0) dtb__119)
  | Frontend_dLexer.C_Tok_TStr (dtb__127) -> ((v_classSupersFollowGo mc0) dtb__119)
  | Frontend_dLexer.C_Tok_TInt (dtb__128) -> ((v_classSupersFollowGo mc0) dtb__119)
  | Frontend_dLexer.C_Tok_TKw (dtb__129) -> (if (dtb__129 = "where") then false else ((v_classSupersFollowGo mc0) dtb__119))
  | Frontend_dLexer.C_Tok_TIdent (dtb__130) -> ((v_classSupersFollowGo mc0) dtb__119)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1094 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classSupersFollow = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((v_classSupersFollowGo 0) (st).Frontend_dParser_dSupport.f_PState_toksOf))

# 1141 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parenIsMemberList = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok (Frontend_dParser_dSupport.v_advance st)) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__131; Frontend_dLexer.f_PTok_ptokPos = dtb__132 } -> (match dtb__131 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__133) -> (let nd_uscrut5 = (Frontend_dParser_dSupport.v_peekTok (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st))) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__134; Frontend_dLexer.f_PTok_ptokPos = dtb__135 } -> (match dtb__134 with
  | Frontend_dLexer.C_Tok_TSym (dtb__136) -> (if (dtb__136 = ",") then true else (if (dtb__136 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dLexer.C_Tok_TSym (dtb__137) -> (if (dtb__137 = "..") then true else (if (dtb__137 = ")") then true else false))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1180 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMacroParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__138; Frontend_dLexer.f_PTok_ptokPos = dtb__139 } -> (match dtb__138 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__140) -> (((v_parseMacroParams (fuel - 1)) (Frontend_dParser_dSupport.v_advance st)) (B_dData_dList.C_List__x58__x58_ (dtb__140, acc)))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1191 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectDeclName = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__141; Frontend_dLexer.f_PTok_ptokPos = dtb__142 } -> (match dtb__141 with
  | Frontend_dLexer.C_Tok_TSym (dtb__143) -> (if (dtb__143 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (match dtb__144 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__145; Frontend_dLexer.f_PTok_ptokPos = dtb__146 } -> (match dtb__145 with
  | Frontend_dLexer.C_Tok_TSym (dtb__147) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__147) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (let nd_uscrut11 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (match dtb__148 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__149; Frontend_dLexer.f_PTok_ptokPos = dtb__150 } -> (match dtb__149 with
  | Frontend_dLexer.C_Tok_TSym (dtb__151) -> (if (dtb__151 = ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st))) })) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator"))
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
)) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__143) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__152) -> (v_expectDottedIdent st)
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 421 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMemberNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseMemberNames (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 415 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else (if ((Frontend_dParser_dSupport.v_atSym st1) "..") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "..")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMAll; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCommon.v_step ((v_parseMemberNames (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportMembers_EMOnly (names)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 395 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItem = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__153; Frontend_dLexer.f_PTok_ptokPos = dtb__154 } -> (match dtb__153 with
  | Frontend_dLexer.C_Tok_TSym (dtb__155) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__155) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (dtb__155, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__156) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "(") then ((Base_dCommon.v_step (v_parseExportMembers st1)) (fun (members : Frontend_dAst.t_ExportMembers) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_exportItemOf name) members) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TKw (dtb__157) -> (if (dtb__157 = "module") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XModule (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExportItem)
)
  | _ -> failwith "DT: impossible branch"
)))

# 386 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItemAt = (fun (mc0 : bool) (mc1 : Frontend_dParser_dSupport.t_PState) -> (if mc0 then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExportItemKind) v_semExportItem) mc1) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseExportItem st0)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExportItemRef { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf mc1) st1) }) item); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))) else (v_parseExportItem mc1)))

# 377 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseExportItemsFrom = (fun (anchored : bool) (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExportItemAt anchored) st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parseExportItemsFrom anchored) (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 371 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportItems = (fun (anchored : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else (((v_parseExportItemsFrom anchored) (Frontend_dParser_dSupport.v_stateFuel st1)) st1)))))

# 360 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "module") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "module")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) "(") then ((Base_dCommon.v_step ((v_parseExportItems true) st2)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = true; Frontend_dAst.f_ModDecl_modDeclExportItems = items; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = false; Frontend_dAst.f_ModDecl_modDeclExportItems = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclReexports = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclOpacity = B_dData_dList.C_List_Nil; Frontend_dAst.f_ModDecl_modDeclRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 353 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseModDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "module") then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstModHeadKind) v_semModHead) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseModDeclBody st0))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 470 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseReexportTail = (fun (imp : Frontend_dAst.t_Import) (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "(") then ((Base_dCommon.v_step ((v_parseExportItems false) st)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map (v_qualifyExportItem (v_reexportPrefix imp))) items) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = imp; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 441 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImportBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "import") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "import")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseImportAfterKeyword (Frontend_dParser_dSupport.v_peekPos st)) (st).Frontend_dParser_dSupport.f_PState_openNodeId) st2)) (fun (imp : Frontend_dAst.t_Import) (st3 : Frontend_dParser_dSupport.t_PState) -> ((v_parseReexportTail imp) st3))))) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))))

# 437 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportImport = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstImportKind) v_semReexportImport) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (v_parseExportImportBody st0))))

# 1153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOptionalMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "(") then (v_parseExportMembers st) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1136 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExportMembers = (fun (st : Frontend_dParser_dSupport.t_PState) -> (v_parseOptionalMembers st))

# 1212 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectFixityLevel = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__158; Frontend_dLexer.f_PTok_ptokPos = dtb__159 } -> (match dtb__158 with
  | Frontend_dLexer.C_Tok_TInt (dtb__160) -> (if (if (dtb__160 >= 0) then (dtb__160 <= 9) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__160; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_FixityLevelRange))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedFixityLevel)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1220 "Vuna/Compiler/Frontend/Parser.vuna"
let v_expectOpName = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__161; Frontend_dLexer.f_PTok_ptokPos = dtb__162 } -> (match dtb__161 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__163) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isReservedValueName name) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | Frontend_dLexer.C_Tok_TSym (dtb__164) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__164) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("operator"))) "operator")
)
  | _ -> failwith "DT: impossible branch"
)))

# 1162 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (assoc : int) (kwPos : Base_dSource.t_Pos) (nid : int) -> ((Base_dCommon.v_step (v_expectFixityLevel (Frontend_dParser_dSupport.v_advance st))) (fun (level : int) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectOpName st1)) (fun (op : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_FixityDecl_fixityOp = op; Frontend_dAst.f_FixityDecl_fixityLevel = level; Frontend_dAst.f_FixityDecl_fixityAssoc = assoc; Frontend_dAst.f_FixityDecl_fixityRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) kwPos) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 1158 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (assoc : int) (kwPos : Base_dSource.t_Pos) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstFixityKind) v_semFixity) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseFixityDeclBody st0) assoc) kwPos) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1302 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rejectCtxSuffix = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ConstraintUnsupportedHere) else (Base_dDiag.C_Check_OkC (st))))

# 1481 "Vuna/Compiler/Frontend/Parser.vuna"
let v_localFunMerge = (fun (mc0 : string) (mc1 : Frontend_dAst.t_BindingValue) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (match (dtb__165).Frontend_dAst.f_Binding_bindPat with
  | Frontend_dAst.C_Pat_PVar (dtb__167, dtb__168) -> (if (dtb__167 = mc0) then (match (dtb__165).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__169) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__170) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__167, dtb__168)); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_append dtb__169) dtb__170))); Frontend_dAst.f_Binding_bindSig = (dtb__165).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__165).Frontend_dAst.f_Binding_bindRef }, dtb__166))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1498 "Vuna/Compiler/Frontend/Parser.vuna"
let v_patBoundName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PVar (dtb__171, dtb__172) -> dtb__171
  | _ -> ""
))

# 1502 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingSigOf = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__175; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__176; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__177 } -> (if (dtb__175 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 })) else ((v_bindingSigOf mc0) dtb__174))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1506 "Vuna/Compiler/Frontend/Parser.vuna"
let v_hasBindingSig = (fun (name : string) (sigs : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match ((v_bindingSigOf name) sigs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstDanglingSig = (fun (mc0 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (match dtb__179 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__181; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__182; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__183 } -> (if ((B_dData_dList.v_memName dtb__181) mc1) then ((v_firstDanglingSig dtb__180) mc1) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__181; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1442 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_bindingBindsGo = (fun (mc0 : t_BindingItem B_dData_dList.t_List) (mc1 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (match dtb__184 with
  | C_BindingItem_BISig (dtb__186, dtb__187, dtb__188) -> (if ((B_dData_dList.v_memName dtb__186) mc2) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__188))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigBeforeClause (dtb__186))) (((dtp_arrayInsertAt [||]) 0) dtb__186))))) else (if ((v_hasBindingSig dtb__186) mc1) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__188))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigDuplicate (dtb__186))) (((dtp_arrayInsertAt [||]) 0) dtb__186))))) else ((((v_bindingBindsGo dtb__185) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__186; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__187; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__188 }, mc1))) mc2) mc3)))
  | C_BindingItem_BIBind (dtb__189) -> (match (((v_localFunMerge (v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat)) (dtb__189).Frontend_dAst.f_Binding_bindValue) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((((v_bindingBindsGo dtb__185) mc1) mc2) dtb__190)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = ((v_bindingSigOf (v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat)) mc1) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_bindingBindsGo dtb__185) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__189, mc3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (match dtb__191 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> (if ((B_dData_dList.v_memName (v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat)) mc2) then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__193))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigMultiClause ((v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat)))) (((dtp_arrayInsertAt [||]) 0) (v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat)))))) else ((((v_bindingBindsGo dtb__185) mc1) (B_dData_dList.C_List__x58__x58_ ((v_patBoundName (dtb__189).Frontend_dAst.f_Binding_bindPat), mc2))) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__189).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = (dtb__189).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigType = dtb__192; Frontend_dAst.f_BindingSig_sigRef = dtb__193 })); Frontend_dAst.f_Binding_bindRef = (dtb__189).Frontend_dAst.f_Binding_bindRef }, mc3))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let nd_uscrut5 = ((v_firstDanglingSig (B_dData_dList.v_reverse mc1)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (match dtb__194 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__196))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg (Base_dDiagnostics_dFrontend.C_PsDiag_WhereSigNoDef (dtb__195))) (((dtp_arrayInsertAt [||]) 0) dtb__195)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1439 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindingItemsToBinds = (fun (items : t_BindingItem B_dData_dList.t_List) -> ((((v_bindingBindsGo items) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1592 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactAtomStarts = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__197; Frontend_dLexer.f_PTok_ptokPos = dtb__198 } -> (match dtb__197 with
  | Frontend_dLexer.C_Tok_TSym (dtb__199) -> (if (dtb__199 = "(") then true else false)
  | Frontend_dLexer.C_Tok_TKw (dtb__200) -> (if (dtb__200 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TIdent (dtb__201) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1600 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactFamilyTy = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (mc0, mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc2)), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, mc2)))) mc1), mc2))
))

# 1604 "Vuna/Compiler/Frontend/Parser.vuna"
let v_compactArrow = (fun (ref : Frontend_dAst.t_NodeRef) (a : Frontend_dAst.t_Expr) (b : Frontend_dAst.t_Expr) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("->", ref)), (B_dData_dList.C_List__x58__x58_ (a, (B_dData_dList.C_List__x58__x58_ (b, B_dData_dList.C_List_Nil)))), ref)))

# 1607 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_compactCtorTy = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (((v_compactArrow mc0) dtb__202) (((v_compactCtorTy mc0) dtb__203) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1708 "Vuna/Compiler/Frontend/Parser.vuna"
let v_atIdentName = (fun (st : Frontend_dParser_dSupport.t_PState) (name : string) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__204; Frontend_dLexer.f_PTok_ptokPos = dtb__205 } -> (match dtb__204 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__206) -> (dtb__206 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 509 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseImports = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atKw st) "import") then ((Base_dCommon.v_step (v_parseImportSpec st)) (fun (imp : Frontend_dAst.t_Import) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (imp, dtb__207)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dSupport.v_atKw (Frontend_dParser_dSupport.v_advance st)) "import") else false) then ((Base_dCommon.v_step (v_parseExportImport st)) (fun (p : (Frontend_dAst.t_Import, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__211)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__210) dtb__212) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if (if ((v_atIdentName st) "export") then ((Frontend_dParser_dSupport.v_atKw (Frontend_dParser_dSupport.v_advance st)) "module") else false) then ((Base_dCommon.v_step (v_parseExportNamespace st)) (fun (item : Frontend_dAst.t_ExportItem) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (fuel - 1)) st1)) (fun (rest : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match rest with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (item, dtb__214)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> failwith "DT: impossible branch"
))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))))

# 272 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderRun = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone) in ((Base_dCommon.v_step (v_parseModDecl st0)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_SourceHeader_shModDecl = hdr; f_SourceHeader_shImports = (B_dData_dTuple_dOps.v_firstOf imp); f_SourceHeader_shReexports = (B_dData_dTuple_dOps.v_secondOf imp) }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 264 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderTokens = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match (((v_parseHeaderRun file) source) toks) with
  | Base_dDiag.C_Check_ErrC (dtb__215) -> (Base_dDiag.C_Check_ErrC (dtb__215))
  | Base_dDiag.C_Check_OkC (dtb__216) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__216)))
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/Parser.vuna"
let v_headerAttempt = (fun (budget : int) (file : string) (source : string) -> (let nd_uscrut3 = (((Frontend_dLexer.v_lexCharsUpTo budget) (Frontend_dLexer.v_sourceFuel source)) { Frontend_dLexer.f_Chars_charsSource = source; Frontend_dLexer.f_Chars_charsOffset = 0; Frontend_dLexer.f_Chars_charsLine = 1; Frontend_dLexer.f_Chars_charsCol = 1 }) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__217) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (match (((v_parseHeaderRun file) source) dtb__218) with
  | Base_dDiag.C_Check_ErrC (dtb__220) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_ErrC (dtb__220)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 }
  | Base_dDiag.C_Check_OkC (dtb__221) -> (let st = (B_dData_dTuple_dOps.v_secondOf dtb__221) in (if (if dtb__219 then ((st).Frontend_dParser_dSupport.f_PState_toksLeft < 2) else false) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__221))); B_dData_dTuple.f_Tuple2_t2_u1 = true } else { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb__221))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__222) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiag.C_Check_ErrC (dtb__222)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
)))

# 296 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_headerAttempts = (fun (budget : int) (remaining : int) (file : string) (source : string) -> (match (((v_headerAttempt budget) file) source) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__224 } -> (if (if (if dtb__224 then (budget < (String.length source)) else false) then (remaining > 0) else false) then ((((v_headerAttempts (budget * 2)) (remaining - 1)) file) source) else dtb__223)
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSourceWith = (fun (budget0 : int) (file : string) (source : string) -> ((((v_headerAttempts (if (budget0 <= 0) then 1 else budget0)) 64) file) source))

# 285 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseHeaderSource = (v_parseHeaderSourceWith v_headerBudget)

# 1732 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDerivingNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseDerivingNames (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1726 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDerivingParens = (fun (via : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step ((v_parseDerivingNames (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = names; B_dData_dTuple.f_Tuple2_t2_u1 = via }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1716 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeriving = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st) "deriving") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "deriving")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((v_atIdentName st1) "via") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st2)) (fun (fld : string) (st3 : Frontend_dParser_dSupport.t_PState) -> (if (fld = "field") then ((v_parseDerivingParens true) st3) else (((v_ps1 st2) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("field"))) "field")))))) else ((v_parseDerivingParens false) st1)))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))

# 1838 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_innermostPiCod = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (v_innermostPiCod dtb__229)
  | _ -> mc0
))

# 1842 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_replacePiCod = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235, dtb__236) -> (Frontend_dAst.C_Expr_EPi (dtb__231, dtb__232, dtb__233, dtb__234, ((v_replacePiCod dtb__235) mc1), dtb__236))
  | _ -> mc1
))

# 1833 "Vuna/Compiler/Frontend/Parser.vuna"
let v_ctxThenSplit = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241, dtb__242) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((v_innermostPiCod (Frontend_dAst.C_Expr_EPi (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241, dtb__242))), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_replacePiCod (Frontend_dAst.C_Expr_EPi (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241, dtb__242))) mc1) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 1899 "Vuna/Compiler/Frontend/Parser.vuna"
let v_instanceMethodStart = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__243; Frontend_dLexer.f_PTok_ptokPos = dtb__244 } -> (match dtb__243 with
  | Frontend_dLexer.C_Tok_TSym (dtb__245) -> (if (dtb__245 = "(") then (let nd_uscrut5 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (match dtb__246 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__247; Frontend_dLexer.f_PTok_ptokPos = dtb__248 } -> (match dtb__247 with
  | Frontend_dLexer.C_Tok_TSym (dtb__249) -> (let nd_uscrut11 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__251; Frontend_dLexer.f_PTok_ptokPos = dtb__252 } -> (match dtb__251 with
  | Frontend_dLexer.C_Tok_TSym (dtb__253) -> (if (dtb__253 = ")") then (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isReservedValueName dtb__249)) else false)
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
)) else (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isReservedValueName dtb__245)))
  | Frontend_dLexer.C_Tok_TIdent (dtb__254) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 1913 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__255; Frontend_dLexer.f_PTok_ptokPos = dtb__256 } -> (match dtb__255 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__257) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (fuel - 1)) st1)) (fun (rest : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2072 "Vuna/Compiler/Frontend/Parser.vuna"
let v_spanFromExpr = (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (let sp = (Frontend_dAst.v_exprSpan e) in (let p1 = (Frontend_dParser_dSupport.v_lastPos st2) in { Base_dSource.f_Span_spanFile = (sp).Base_dSource.f_Span_spanFile; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_spanStartLine sp); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_spanStartCol sp); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (Frontend_dParser_dSupport.v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_spanStartOffset sp); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) })))

# 2138 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_dottedNameTextRest = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (if (Frontend_dLexer.v_isIdentChar dtb__258) then (v_dottedNameTextRest dtb__259) else (if (dtb__258 = 46) then (v_dottedNameTextDot dtb__259) else false))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 2146 "Vuna/Compiler/Frontend/Parser.vuna"
and v_dottedNameTextDot = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (if (Frontend_dLexer.v_isIdentStart dtb__260) then (v_dottedNameTextRest dtb__261) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2131 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dottedNameText = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (if (Frontend_dLexer.v_isIdentStart dtb__262) then (v_dottedNameTextRest dtb__263) else false)
  | _ -> failwith "DT: impossible branch"
))

# 2109 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldSuffix = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) ".") then (match base with
  | Frontend_dAst.C_Expr_EVar (dtb__264, dtb__265) -> (if (v_dottedNameText dtb__264) then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseFieldSuffix (fuel - 1)) st2) (Frontend_dAst.C_Expr_EVar ((String.concat "" [dtb__264; "."; fname]), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2))))))))) else (((v_parsePostfixField fuel) st) base))
  | _ -> (((v_parsePostfixField fuel) st) base)
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2121 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePostfixField = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (base : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ".")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (fname : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseFieldSuffix (fuel - 1)) st2) (Frontend_dAst.C_Expr_EField (base, fname, (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr base) st2)))))))))))

# 2153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroBangAt = (fun (st : Frontend_dParser_dSupport.t_PState) (start : Base_dSource.t_Pos) (name : string) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__266; Frontend_dLexer.f_PTok_ptokPos = dtb__267 } -> (match dtb__266 with
  | Frontend_dLexer.C_Tok_TSym (dtb__268) -> (if (dtb__268 = "!") then (if ((Base_dSource.v_posLine dtb__267) = (Base_dSource.v_posLine start)) then ((Base_dSource.v_posCol dtb__267) = ((Base_dSource.v_posCol start) + (String.length name))) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2160 "Vuna/Compiler/Frontend/Parser.vuna"
let v_macroAtom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Base_dSource.t_Span) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3)))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (mc0))), (Frontend_dAst.v_detachedNodeRef mc3))), mc1, (Frontend_dAst.v_detachedNodeRef mc2)))
))

# 2266 "Vuna/Compiler/Frontend/Parser.vuna"
let v_holeSpan = (fun (mc0 : string) (mc1 : Base_dSource.t_Pos) -> (match mc1 with
  | { Base_dSource.f_Pos_posLine = dtb__269; Base_dSource.f_Pos_posCol = dtb__270; Base_dSource.f_Pos_posOffset = dtb__271; Base_dSource.f_Pos_posEndOffset = dtb__272 } -> { Base_dSource.f_Span_spanFile = mc0; Base_dSource.f_Span_spanStartLine = dtb__269; Base_dSource.f_Span_spanStartCol = dtb__270; Base_dSource.f_Span_spanEndLine = dtb__269; Base_dSource.f_Span_spanEndCol = dtb__270; Base_dSource.f_Span_spanStartOffset = dtb__271; Base_dSource.f_Span_spanEndOffset = dtb__271 }
  | _ -> failwith "DT: impossible branch"
))

# 2270 "Vuna/Compiler/Frontend/Parser.vuna"
let v_toksFuel = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (Frontend_dParser_dSupport.v_stateFuelFor (B_dData_dList.v_length toks)))

# 2274 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_textPartsOf = (fun (mc0 : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__273 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__275) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_TmplPart_TPText (dtb__276) -> (match (v_textPartsOf dtb__274) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__276 ^ dtb__277)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (""))
  | _ -> failwith "DT: impossible branch"
))

# 2310 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTupleExprs = (fun (mc0 : Base_dSource.t_Span) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match dtb__279 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__278))
  | _ -> (match (Base_dTuple.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__280))), (Frontend_dAst.v_detachedNodeRef mc0))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dFrontend.v_psErr1At mc0) (Base_dDiagnostics_dFrontend.C_PsDiag_TupleTooManyElements ((string_of_int Base_dTuple.v_maxTupleArity)))) (string_of_int Base_dTuple.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 2351 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionLeftExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2358 "Vuna/Compiler/Frontend/Parser.vuna"
let v_sectionRightExpr = (fun (op : string) (operand : Frontend_dAst.t_Expr) (r : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_sectionBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan r) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (op, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), (B_dData_dList.C_List__x58__x58_ (operand, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_sectionBinderName, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan r)))), r)))

# 2389 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePiNamesRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__281; Frontend_dLexer.f_PTok_ptokPos = dtb__282 } -> (match dtb__281 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__283) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, acc)))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 2380 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsePiNames = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parsePiNamesRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)))))))

# 2399 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPiNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool) (mc2 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (Frontend_dAst.C_Expr_EPi (dtb__284, mc1, mc2, mc3, ((((((v_foldPiNames dtb__285) mc1) mc2) mc3) mc4) mc5), mc5))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 2404 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_anyDottedName = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (if (Base_dSource.v_containsDot dtb__286) then true else (v_anyDottedName dtb__287))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2409 "Vuna/Compiler/Frontend/Parser.vuna"
let v_consumeQty = (fun (mc0 : Frontend_dParser_dSupport.t_PState) (mc1 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok mc0) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__289; Frontend_dLexer.f_PTok_ptokPos = dtb__290 } -> (match dtb__289 with
  | Frontend_dLexer.C_Tok_TInt (dtb__291) -> (if (dtb__291 = 0) then (Base_dDiag.C_Check_OkC ((Frontend_dParser_dSupport.v_advance mc0))) else (if (dtb__291 = 1) then (Base_dDiag.C_Check_OkC ((Frontend_dParser_dSupport.v_advance mc0))) else ((v_ps0 mc0) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)))
  | _ -> ((v_ps0 mc0) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2468 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldCons = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), mc0)), (B_dData_dList.C_List__x58__x58_ (dtb__292, (B_dData_dList.C_List__x58__x58_ (((v_foldCons mc0) dtb__293), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), mc0))
  | _ -> failwith "DT: impossible branch"
))

# 2482 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLambdaParam = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = ((Frontend_dParser_dSupport.v_spanOf st) st1) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))

# 2488 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseLambdaParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) ",") then ((Base_dCommon.v_step (v_parseLambdaParam (Frontend_dParser_dSupport.v_advance st))) (fun (p : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseLambdaParams (fuel - 1)) st1) ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (p, B_dData_dList.C_List_Nil)))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 2582 "Vuna/Compiler/Frontend/Parser.vuna"
let v_rowAtNameExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__294, dtb__295) -> (Frontend_dAst.C_Expr_EStr (dtb__294, dtb__295))
  | _ -> mc0
))

# 2674 "Vuna/Compiler/Frontend/Parser.vuna"
let v_isReturnClauseHead = (fun (stat : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok stat) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__296; Frontend_dLexer.f_PTok_ptokPos = dtb__297 } -> (match dtb__296 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__298) -> (dtb__298 = "return")
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 2768 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpKName = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__299, dtb__300, dtb__301, dtb__302, dtb__303, dtb__304) -> dtb__303
  | _ -> failwith "DT: impossible branch"
))

# 2772 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstOtherKName = (fun (mc0 : t_HandleOp B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__305, dtb__306) -> (let k2 = (v_handleOpKName dtb__305) in (if (k2 = mc1) then ((v_firstOtherKName dtb__306) mc1) else (B_dData_dMaybe.C_Maybe_Just (k2))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2780 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleAlt = (fun (mc0 : t_HandleOp) -> (match mc0 with
  | C_HandleOp_HandleOp (dtb__307, dtb__308, dtb__309, dtb__310, dtb__311, dtb__312) -> { Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__307, dtb__308, dtb__309)); Frontend_dAst.f_Alt_altBody = dtb__312; Frontend_dAst.f_Alt_altRef = dtb__310 }
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Frontend/Parser.vuna"
let v_semHandleOp = (fun (op : t_HandleOp) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dCst.C_CstSem_SemAlt ((v_handleAlt op))))))

# 2784 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleRetExpr = (fun (mc0 : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (match dtb__313 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__314; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__315; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__316 } -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__314; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__316) }, B_dData_dList.C_List_Nil)), dtb__315, dtb__316))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandleNoRet), mc1))
  | _ -> failwith "DT: impossible branch"
))

# 2789 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleOpLam = (fun (ops : t_HandleOp B_dData_dList.t_List) (kname : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpIndexBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleOpBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = kname; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)))))), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleOpBinderName, sp)), ((B_dData_dList.v_map v_handleAlt) ops), sp)), sp)))

# 2797 "Vuna/Compiler/Frontend/Parser.vuna"
let v_handleExpr = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : t_HandleBlock) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | C_HandleBlock_HandleBlock (dtb__317, dtb__318) -> (match dtb__318 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (match ((v_firstOtherKName dtb__320) (v_handleOpKName dtb__319)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsHandle), mc2)), (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (((v_handleRetExpr dtb__317) mc2), (B_dData_dList.C_List__x58__x58_ ((((v_handleOpLam (B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320))) (v_handleOpKName dtb__319)) mc2), B_dData_dList.C_List_Nil)))))), mc2))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__321) -> (((Base_dDiagnostics_dFrontend.v_psErrAt (Frontend_dAst.v_nodeRefSpan mc2)) (Base_dDiagnostics_dFrontend.C_PsDiag_HandleContinuationNameMismatch ((v_handleOpKName dtb__319), dtb__321))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb__321)) 0) (v_handleOpKName dtb__319)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan mc2)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleNeedsOpClause)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2874 "Vuna/Compiler/Frontend/Parser.vuna"
let v_bindArrowTok = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__322; Frontend_dLexer.f_PTok_ptokPos = dtb__323 } -> (match dtb__322 with
  | Frontend_dLexer.C_Tok_TSym (dtb__324) -> (if (dtb__324 = "<-") then (B_dData_dMaybe.C_Maybe_Just (true)) else (if (dtb__324 = "@") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__324 = "::") then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__324 = ",") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (false))))))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__325, dtb__326, dtb__327) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TStr (dtb__328) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TFloat (dtb__329) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TInt (dtb__330) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dLexer.C_Tok_TIdent (dtb__331) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))

# 2888 "Vuna/Compiler/Frontend/Parser.vuna"
let v_doStmtBindsAhead = (fun (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) -> (((Frontend_dParser_dSupport.v_scanDoStmtLevel st) stmtCol) v_bindArrowTok))

# 2940 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_patBinderBindings = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__332, dtb__333) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__334, dtb__335) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PWild (dtb__336) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__337, dtb__338, dtb__339) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinderBindings (B_dData_dTuple_dOps.v_secondOf (Obj.magic f))))) dtb__338)
  | Frontend_dAst.C_Pat_PCon (dtb__340, dtb__341, dtb__342) -> ((B_dData_dList.v_concatMap v_patBinderBindings) dtb__341)
  | Frontend_dAst.C_Pat_PAs (dtb__343, dtb__344, dtb__345) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__343; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__345) }, (v_patBinderBindings dtb__344)))
  | Frontend_dAst.C_Pat_PVar (dtb__346, dtb__347) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__346; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__347) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2954 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_firstRepeatedBindingGo = (fun (mc0 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> (match dtb__348 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__351 } -> (if ((B_dData_dList.v_memName dtb__350) mc1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__351 })) else ((v_firstRepeatedBindingGo dtb__349) (B_dData_dList.C_List__x58__x58_ (dtb__350, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2950 "Vuna/Compiler/Frontend/Parser.vuna"
let v_firstRepeatedBinding = (fun (binds : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_firstRepeatedBindingGo binds) B_dData_dList.C_List_Nil))

# 2969 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkNoRepeatedBinders = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut1 = (v_firstRepeatedBinding ((B_dData_dList.v_concatMap v_patBinderBindings) pats)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (match dtb__352 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__353; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__354 } -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__354)); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiag.v_appendMessage (String.concat "" [" (repeated name: `"; dtb__353; "`)"])) ((Base_dDiagnostics_dFrontend.v_psMsg Base_dDiagnostics_dFrontend.C_PsDiag_RepeatedPatternBinder) [||])))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (pats))
  | _ -> failwith "DT: impossible branch"
)))

# 2963 "Vuna/Compiler/Frontend/Parser.vuna"
let v_checkBindersAt = (fun (st : Frontend_dParser_dSupport.t_PState) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (Frontend_dParser_dSupport.v_pmodeOf st) with
  | Frontend_dParser_dSupport.C_ParseMode_PmTool -> (Base_dDiag.C_Check_OkC (pats))
  | Frontend_dParser_dSupport.C_ParseMode_PmStrict -> (v_checkNoRepeatedBinders pats)
  | _ -> failwith "DT: impossible branch"
))

# 3082 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAsName = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__355; Frontend_dLexer.f_PTok_ptokPos = dtb__356 } -> (match dtb__355 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__357) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (name = "_") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))

# 3139 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_foldPCon = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), (B_dData_dList.C_List__x58__x58_ (dtb__358, (B_dData_dList.C_List__x58__x58_ (((v_foldPCon mc0) dtb__359), B_dData_dList.C_List_Nil)))), mc0))
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 3154 "Vuna/Compiler/Frontend/Parser.vuna"
let v_foldTuplePats = (fun (mc0 : Base_dSource.t_Span) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__361 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__360))
  | _ -> (match (Base_dTuple.v_tupleArityOfInt (B_dData_dList.v_length mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__362) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsTuple (dtb__362))), mc1, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dFrontend.v_psErr1At mc0) (Base_dDiagnostics_dFrontend.C_PsDiag_TupleTooManyElements ((string_of_int Base_dTuple.v_maxTupleArity)))) (string_of_int Base_dTuple.v_maxTupleArity))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef mc0)))))
  | _ -> failwith "DT: impossible branch"
))

# 2978 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parsePatternSingle = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstPatKind) v_semPat) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePatternSingleBody fuel) st0)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withPatId (st0).Frontend_dParser_dSupport.f_PState_openNodeId) p); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2986 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternSingleBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((v_parsePatternCons (fuel - 1)) st)))
# 2991 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternCons = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parsePatternHead (fuel - 1)) st)) (fun (lhs : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (if ((Frontend_dParser_dSupport.v_atSym st1) "::") then (Frontend_dParser_dSupport.v_canContinue st1) else false) then ((Base_dCommon.v_step ((v_parsePatternCons (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("::", (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 3000 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternHead = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__363; Frontend_dLexer.f_PTok_ptokPos = dtb__364 } -> (match dtb__363 with
  | Frontend_dLexer.C_Tok_TSym (dtb__365) -> (if (dtb__365 = "(") then (let nd_uscrut6 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__366) -> (match dtb__366 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__367; Frontend_dLexer.f_PTok_ptokPos = dtb__368 } -> (match dtb__367 with
  | Frontend_dLexer.C_Tok_TSym (dtb__369) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__369) then ((v_parsePatternAtom (fuel - 1)) st) else (let nd_uscrut12 = ((Frontend_dParser_dSupport.v_peekTokAt st) 2) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (match dtb__370 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__371; Frontend_dLexer.f_PTok_ptokPos = dtb__372 } -> (match dtb__371 with
  | Frontend_dLexer.C_Tok_TSym (dtb__373) -> (if (dtb__373 = ")") then ((Base_dCommon.v_step ((v_parsePatternAtoms (fuel - 1)) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st))))) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (dtb__369, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((v_parsePatternAtom (fuel - 1)) st))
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
  | Frontend_dLexer.C_Tok_TIdent (dtb__374) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then ((Frontend_dParser_dSupport.v_atSym st1) "{") else false) then ((Base_dCommon.v_step ((v_parseRecordPatternFields (fuel - 1)) st1)) (fun (fields : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then ((Base_dCommon.v_step ((v_parsePatternAtoms (fuel - 1)) st1)) (fun (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if (name = "_") then ((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1))))) st1) else ((((v_finishAsPattern (fuel - 1)) st) (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1))))) st1))))))
  | _ -> ((v_parsePatternAtom (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3020 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternFields = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((v_parseRecordPatternList (fuel - 1)) st1)))))
# 3029 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step ((v_parseRecordPatternField (fuel - 1)) st)) (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseRecordPatternList (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "}")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (f, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 3040 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordPatternField = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__375; Frontend_dLexer.f_PTok_ptokPos = dtb__376 } -> (match dtb__375 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__377) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "=") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePatternSingle (fuel - 1)) st2)) (fun (pat : Frontend_dAst.t_Pat) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = pat }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Pat_PVar (fname, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokSpan st)))) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedRecordFieldPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3049 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtoms = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then (Frontend_dParser_dSupport.v_canContinue st) else false) then ((Base_dCommon.v_step ((v_parsePatternAtom (fuel - 1)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePatternAtoms (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 3060 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parsePatternAtomBase (fuel - 1)) st)) (fun (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_finishAsPattern (fuel - 1)) st) base) st1)))))
# 3070 "Vuna/Compiler/Frontend/Parser.vuna"
and v_finishAsPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (base : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if ((Frontend_dParser_dSupport.v_atSym st1) "@") then (Frontend_dParser_dSupport.v_canContinue st1) else false) then (let nd_uscrut4 = base in (match nd_uscrut4 with
  | Frontend_dAst.C_Pat_PVar (dtb__378, dtb__379) -> (if (dtb__378 = "_") then ((Base_dCommon.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, (Frontend_dAst.C_Pat_PWild (dtb__379)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step ((v_parsePatternAtom (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rhs : Frontend_dAst.t_Pat) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__378, rhs, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCommon.v_step ((v_parseAsName (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, base, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = base; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))
# 3091 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternAtomBase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__380; Frontend_dLexer.f_PTok_ptokPos = dtb__381 } -> (match dtb__380 with
  | Frontend_dLexer.C_Tok_TSym (dtb__382) -> (if (dtb__382 = "(") then (if ((Frontend_dParser_dSupport.v_atSym (Frontend_dParser_dSupport.v_advance st)) ")") then (let st2 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCommon.v_step ((v_parsePatternSingle (fuel - 1)) (Frontend_dParser_dSupport.v_advance st))) (fun (first : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step (((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_foldTuplePats ((Frontend_dParser_dSupport.v_spanOf st) st2)) pats)) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = p; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))) else (if (dtb__382 = "[") then ((v_parseListPattern (fuel - 1)) st) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__383, dtb__384, dtb__385) -> (match (v_textPartsOf dtb__384) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (let advanced = (Frontend_dParser_dSupport.v_advance st) in (let st2 = ((Frontend_dParser_dSupport.v_withLastPos dtb__385) advanced) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__386, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_TemplateInPattern)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dLexer.C_Tok_TStr (dtb__387) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__387, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__388) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (dtb__388, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__389) -> (if (dtb__389 = "_") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if (name = "_") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (Frontend_dParser_dSupport.v_ctorPatternStart name) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedPattern)
)
  | _ -> failwith "DT: impossible branch"
))))
# 3120 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), B_dData_dList.C_List_Nil, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step ((v_parseListPatternElems (fuel - 1)) st1)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldPCon (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))) pats); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 3129 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListPatternElems = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parsePatternSingle (fuel - 1)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseListPatternElems (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedCommaOrBracket)))))))
# 3144 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePatternTupleRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parsePatternSingle (fuel - 1)) st)) (fun (p : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then (((v_parsePatternTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (p, acc))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (p, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))

# 1518 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClausePatterns = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then (Frontend_dParser_dSupport.v_canContinue st) else false) then ((Base_dCommon.v_step ((v_parsePatternAtom (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClausePatterns (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (pat, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1380 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseBindingItemsAt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (bindCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Frontend_dParser_dSupport.v_atKw st) "in") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__390; Base_dSource.f_Pos_posCol = dtb__391; Base_dSource.f_Pos_posOffset = dtb__392; Base_dSource.f_Pos_posEndOffset = dtb__393 } -> (if (dtb__391 = bindCol) then ((Base_dCommon.v_step ((v_parseBindingItem (fuel - 1)) st)) (fun (item : t_BindingItem) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseBindingItemsAt (fuel - 1)) st1) bindCol)) (fun (rest : t_BindingItem B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (item, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__391 > bindCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInBinding) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1392 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItem = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstBindingKind) v_semBindingItem) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseBindingItemBody fuel) st0)))))
# 1399 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingItemBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__394; Frontend_dLexer.f_PTok_ptokPos = dtb__395 } -> (match dtb__394 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__396) -> (if (dtb__396 = "_") then ((v_parseBindingPattern fuel) st) else (if ((Frontend_dParser_dSupport.v_dottedNameFollowedBy st) ":") then ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BISig (name, ty, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st4) })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))) else ((v_parseBindingPattern fuel) st)))
  | _ -> ((v_parseBindingPattern fuel) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 1412 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingPattern = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseBindingDef (fuel - 1)) st) st1) pat))))
# 1419 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingDef = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__397, dtb__398) -> (if (if (Frontend_dParser_dSupport.v_startsPatternAtom st) then (Frontend_dParser_dSupport.v_canContinue st) else false) then ((Base_dCommon.v_step ((v_parseClausePatterns (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "=")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (value : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__397, (Frontend_dAst.v_patRef pat))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BClauses ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = pats; Frontend_dAst.f_LocalClause_lcBody = value; Frontend_dAst.f_LocalClause_lcRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st4) }; Frontend_dAst.f_LocalClause_lcHead = (Frontend_dAst.v_patRef pat) }, B_dData_dList.C_List_Nil)))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = (stStart).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st4) } })); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))) else ((Base_dCommon.v_step (((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dSupport.f_PState_openNodeId) pat)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))
  | _ -> ((Base_dCommon.v_step (((((v_parseBindingValue (fuel - 1)) stStart) st) (stStart).Frontend_dParser_dSupport.f_PState_openNodeId) pat)) (fun (b : Frontend_dAst.t_Binding) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_BindingItem_BIBind (b)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
)))
# 1428 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseBindingValue = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (nid : int) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (value : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = pat; Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (value)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st2) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 1951 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (((v_parseExprWith false) fuel) st))
# 1956 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprAtBlockItem = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (((v_parseExprWith true) fuel) st))
# 1960 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprWith = (fun (allowStart : bool) (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((v_parseExprBody allowStart) fuel) (st0).Frontend_dParser_dSupport.f_PState_openNodeId) st0)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Frontend_dAst.v_withExprId (st0).Frontend_dParser_dSupport.f_PState_openNodeId) e); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_rekeyInfix (Frontend_dAst.v_nodeRefId (Frontend_dAst.v_exprRef e))) (st0).Frontend_dParser_dSupport.f_PState_openNodeId) st1) })))))))
# 1968 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseExprBody = (fun (allowStart : bool) (fuel : int) (nid : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedEndOfInput) else (if (if allowStart then true else (Frontend_dParser_dSupport.v_canContinue st)) then ((Base_dCommon.v_step ((v_parseLhs (fuel - 1)) st)) (fun (lhs : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) st1) lhs))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExprNotIndented)))))
# 1984 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseInfix = (fun (fuel : int) (nid : int) (st : Frontend_dParser_dSupport.t_PState) (lhs : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut4 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__399; Frontend_dLexer.f_PTok_ptokPos = dtb__400 } -> (match dtb__399 with
  | Frontend_dLexer.C_Tok_TSym (dtb__401) -> (if (dtb__401 = "`") then (if (Frontend_dParser_dSupport.v_canContinue st) then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectValueName (Frontend_dParser_dSupport.v_advance st))) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "`")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) ((Frontend_dParser_dSupport.v_addBacktickShape nid) st3)) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokenSpan (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3))))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (if (if (Frontend_dParser_dSupport.v_canContinue st) then (B_dData_dBool.v_not (Frontend_dParser_dSupport.v_isSyntaxSym dtb__401)) else false) then (if (Frontend_dParser_dSupport.v_closeParenNext st) then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (let sp = ((Frontend_dParser_dSupport.v_spanOf st0) (Frontend_dParser_dSupport.v_advance st0)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionRightExpr dtb__401) lhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionRight (dtb__401))) (Frontend_dParser_dSupport.v_advance st0)) }))))) else ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st))) (fun (rhs : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseInfix (fuel - 1)) nid) st2) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__401, (Frontend_dAst.v_detachedNodeRef (Frontend_dParser_dSupport.v_tokenSpan st)))), (B_dData_dList.C_List__x58__x58_ (lhs, (B_dData_dList.C_List__x58__x58_ (rhs, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = lhs; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))
# 2011 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLhs = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__402; Frontend_dLexer.f_PTok_ptokPos = dtb__403 } -> (match dtb__402 with
  | Frontend_dLexer.C_Tok_TSym (dtb__404) -> (if (dtb__404 = "\\") then ((v_parseLambda (fuel - 1)) st) else (if (dtb__404 = "-") then ((v_parseNegation (fuel - 1)) st) else ((v_parseApplication (fuel - 1)) st)))
  | Frontend_dLexer.C_Tok_TKw (dtb__405) -> (if (dtb__405 = "let") then ((v_parseLet (fuel - 1)) st) else (if (dtb__405 = "case") then ((v_parseCase (fuel - 1)) st) else (if (dtb__405 = "if") then ((v_parseIf (fuel - 1)) st) else (if (dtb__405 = "do") then ((v_parseDo (fuel - 1)) st) else (if (dtb__405 = "perform") then ((v_parsePerform (fuel - 1)) st) else (if (dtb__405 = "handle") then ((v_parseHandle (fuel - 1)) st) else ((v_parseApplication (fuel - 1)) st)))))))
  | _ -> ((v_parseApplication (fuel - 1)) st)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2029 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseNegation = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = ((Frontend_dParser_dSupport.v_peekTokAt st) 1) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (match dtb__406 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__407; Frontend_dLexer.f_PTok_ptokPos = dtb__408 } -> (match dtb__407 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__409) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (("-" ^ dtb__409), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__410) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt ((0 - dtb__410), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | _ -> ((Base_dCommon.v_step ((v_parseApplication (fuel - 1)) (Frontend_dParser_dSupport.v_advance st))) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCommon.v_step ((v_parseApplication (fuel - 1)) (Frontend_dParser_dSupport.v_advance st))) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("negate", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))), (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))
))))
# 2039 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseApplication = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseAtom (fuel - 1)) st)) (fun (first : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "@") then ((Base_dCommon.v_step ((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (payload : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseArgs (fuel - 1)) st2)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAppAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (payload, args)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else ((Base_dCommon.v_step ((v_parseArgs (fuel - 1)) st1)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (let app = (Frontend_dAst.C_Expr_EApp (first, args, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))) in (if ((Frontend_dParser_dSupport.v_atSym st2) "@") then ((Base_dCommon.v_step ((v_parseAtPayload (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2))) (fun (payload : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))), (B_dData_dList.C_List__x58__x58_ (app, (B_dData_dList.C_List__x58__x58_ (payload, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st3)))); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = app; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
))))))))
# 2063 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtPayload = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseAtom (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Frontend_dParser_dSupport.v_atSym st) "(") then e else (v_rowAtNameExpr e)); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
# 2086 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseArgs = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (Frontend_dParser_dSupport.v_startsAtom st) then (Frontend_dParser_dSupport.v_canContinue st) else false) then ((Base_dCommon.v_step ((v_parseAtom (fuel - 1)) st)) (fun (arg : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseArgs (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (arg, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2097 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseAtomBase (fuel - 1)) st)) (fun (base : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseFieldSuffix (Frontend_dParser_dSupport.v_stateFuel st1)) st1) base)))))
# 2167 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseMacroAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (name : string) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstMacroKind) v_semMacroAtom) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym (Frontend_dParser_dSupport.v_advance st0)) "!")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseArgs fuel) st1)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_macroAtom name) args) ((Frontend_dParser_dSupport.v_spanOf st) st2)) ((Frontend_dParser_dSupport.v_spanOf st) st1)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2175 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAtomBase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__411; Frontend_dLexer.f_PTok_ptokPos = dtb__412 } -> (match dtb__411 with
  | Frontend_dLexer.C_Tok_TSym (dtb__413) -> (if (dtb__413 = "(") then (match (Frontend_dParser_dSupport.v_binderHead (Frontend_dParser_dSupport.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__414) -> (if (Frontend_dParser_dSupport.v_piArrowAhead (Frontend_dParser_dSupport.v_advance st)) then (((((((v_parsePiBinder (fuel - 1)) st) (B_dData_dTuple_dOps.v_firstOf dtb__414)) (B_dData_dTuple_dOps.v_secondOf dtb__414)) false) "(") ")") else ((v_parseParenAtom (fuel - 1)) st))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Frontend_dParser_dSupport.v_sectionOpAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseSectionAtom (fuel - 1)) st0) dtb__415)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_parseParenAtom (fuel - 1)) st)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__413 = "[") then ((v_parseListExpr (fuel - 1)) st) else (if (dtb__413 = "?") then (match (Frontend_dParser_dSupport.v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((B_dData_dTuple_dOps.v_firstOf dtb__416), (Frontend_dAst.v_detachedNodeRef (B_dData_dTuple_dOps.v_secondOf dtb__416)))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance (Frontend_dParser_dSupport.v_advance st)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__413 = "{") then (match (Frontend_dParser_dSupport.v_binderHead (Frontend_dParser_dSupport.v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__417) -> (((((((v_parsePiBinder (fuel - 1)) st) (B_dData_dTuple_dOps.v_firstOf dtb__417)) (B_dData_dTuple_dOps.v_secondOf dtb__417)) true) "{") "}")
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "{")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (base : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "|")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseRecordAssignments (fuel - 1)) st3)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecUpdate (base, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))
  | _ -> failwith "DT: impossible branch"
) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)))))
  | Frontend_dLexer.C_Tok_TKw (dtb__418) -> (if (dtb__418 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__419, dtb__420, dtb__421) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstExprKind) v_semExpr) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseTemplateAtom (fuel - 1)) st0) dtb__419) dtb__420) dtb__421)))
  | Frontend_dLexer.C_Tok_TStr (dtb__422) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EStr (dtb__422, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TFloat (dtb__423) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (dtb__423, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TInt (dtb__424) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt (dtb__424, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) }))
  | Frontend_dLexer.C_Tok_TIdent (dtb__425) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "{") then (if (Frontend_dParser_dSupport.v_recordUpdateAhead st1) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "{")) (fun (st1b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseRecordAssignments (fuel - 1)) st1b)) (fun (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecord (name, fields, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (((v_macroBangAt st1) (Frontend_dParser_dSupport.v_peekPos st)) name) then (((v_parseMacroAtom (fuel - 1)) st) name) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedExpression)
)
  | _ -> failwith "DT: impossible branch"
))))
# 2213 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (multi : bool) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) (endP : Base_dSource.t_Pos) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) (Frontend_dParser_dSupport.v_tokSpan st)) parts)) (fun (parsed : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let ps = (B_dData_dTuple_dOps.v_firstOf parsed) in (let holes = (B_dData_dTuple_dOps.v_secondOf parsed) in (let advanced = (Frontend_dParser_dSupport.v_advance st) in (let st2 = (((Frontend_dParser_dSupport.v_addInterpMulti (Base_dSource.v_posOffset (Frontend_dParser_dSupport.v_peekPos st))) multi) (((Frontend_dParser_dSupport.v_addTemplateHoles (st).Frontend_dParser_dSupport.f_PState_openNodeId) holes) ((Frontend_dParser_dSupport.v_withLastPos endP) advanced))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInterp (ps, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st2) })); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))
# 2229 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateParts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fallback : Base_dSource.t_Span) (parts : Frontend_dLexer.t_TmplPart B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut4 = parts in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (match dtb__426 with
  | Frontend_dLexer.C_TmplPart_TPHole (dtb__428) -> ((Base_dCommon.v_bind ((((v_parseTemplateHole (v_toksFuel dtb__428)) st) fallback) dtb__428)) (fun (hole : (Frontend_dAst.t_Expr, Frontend_dCst.t_CstNode) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__427)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((B_dData_dTuple_dOps.v_firstOf hole))), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf hole), (B_dData_dTuple_dOps.v_secondOf tail))) }))))))
  | Frontend_dLexer.C_TmplPart_TPText (dtb__429) -> ((Base_dCommon.v_bind ((((v_parseTemplateParts (fuel - 1)) st) fallback) dtb__427)) (fun (tail : (Frontend_dAst.t_InterpPart B_dData_dList.t_List, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__429)), (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tail) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))))
# 2242 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseTemplateHole = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fallback : Base_dSource.t_Span) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match toks with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dFrontend.v_psErr0At fallback) Base_dDiagnostics_dFrontend.C_PsDiag_TemplateHoleEmpty)
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (let pos = (dtb__430).Frontend_dLexer.f_PTok_ptokPos in (let file = (Frontend_dParser_dSupport.v_fileOf st) in (let subState = (((((((Frontend_dParser_dSupport.v_mkStateAt file) (st).Frontend_dParser_dSupport.f_PState_sourceOf) toks) pos) (B_dData_dList.v_length toks)) (Frontend_dParser_dSupport.v_pmodeOf st)) (Frontend_dParser_dSupport.v_eventMode st)) in (let nd_uscrut10 = ((v_parseExpr (fuel - 1)) subState) in (match nd_uscrut10 with
  | Base_dDiag.C_Check_OkC (dtb__432) -> (match dtb__432 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__433; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__434 } -> (if (Frontend_dParser_dSupport.v_isEof dtb__434) then (let events = (Frontend_dParser_dSupport.v_eventsOf dtb__434) in (let tree = (((((((Frontend_dCst.v_nestToTreeWithSurface (((Frontend_dCst.v_lexTokensOfFrom (st).Frontend_dParser_dSupport.f_PState_sourceOf) pos) toks)) events) ((Frontend_dCst.v_parenEntriesOf toks) events)) (dtb__434).Frontend_dParser_dSupport.f_PState_backtickShapes) (dtb__434).Frontend_dParser_dSupport.f_PState_sectionShapes) (dtb__434).Frontend_dParser_dSupport.f_PState_interpMultis) (dtb__434).Frontend_dParser_dSupport.f_PState_templateHoles) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__433; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dCst.v_holeRootOf tree) })))) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withLabel { Base_dDiag.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (((v_holeSpan file) pos))); Base_dDiag.f_Label_labelText = ""; Base_dDiag.f_Label_labelStyle = Base_dDiag.C_LabelStyle_LabelPrimary; Base_dDiag.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostics_dFrontend.v_psMsg Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfExpr) [||])))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__435) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan ((v_holeSpan file) pos)) dtb__435)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 2283 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ")") then (let st2 = (Frontend_dParser_dSupport.v_advance st1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsTupleUnit), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))) else ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (first : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) ",") then ((Base_dCommon.v_step (((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2)) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_foldTupleExprs ((Frontend_dParser_dSupport.v_spanOf st) st3)) elems)) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))) else (if ((Frontend_dParser_dSupport.v_atSym st2) ":") then ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st2))) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (first, (B_dData_dList.C_List__x58__x58_ (ty, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ")")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = first; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))))
# 2299 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseParenTupleRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then (((v_parseParenTupleRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e, acc))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ")")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2323 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseSectionAtom = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (op : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) op)) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st2) ")") then (let sp = ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st2)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (op, { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp })); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionOp (op))) (Frontend_dParser_dSupport.v_advance st2)) }))) else ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (rhs : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ")")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (let sp = ((Frontend_dParser_dSupport.v_spanOf st) st4) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_sectionLeftExpr op) rhs) { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = sp }); B_dData_dTuple.f_Tuple2_t2_u1 = (((Frontend_dParser_dSupport.v_addSectionShape (Base_dSource.v_spanStartOffset sp)) (Frontend_dCst.C_SectionShape_SectionLeft (op))) st4) }))))))))))))))
# 2368 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePiBinder = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (names : string B_dData_dList.t_List) (implicit : bool) (openSym : string) (closeSym : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (v_anyDottedName names) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_PiBinderNameNotSimple) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) openSym)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_consumeQty st1) qty)) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePiNames (fuel - 1)) st2)) (fun (names2 : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st4)) (fun (dom : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st5) closeSym)) (fun (st6 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st6) "->")) (fun (st7 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st7)) (fun (cod : Frontend_dAst.t_Expr) (st8 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_foldPiNames names2) implicit) qty) dom) cod) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st8))); B_dData_dTuple.f_Tuple2_t2_u1 = st8 })))))))))))))))))))))
# 2418 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignments = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_step ((v_parseRecordAssignList (fuel - 1)) st)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2427 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseRecordAssignList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (fname : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (value : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st3) ",") then ((Base_dCommon.v_step ((v_parseRecordAssignList (fuel - 1)) (Frontend_dParser_dSupport.v_advance st3))) (fun (rest : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) "}")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fname; B_dData_dTuple.f_Tuple2_t2_u1 = value }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))
# 2436 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "[")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) (Frontend_dParser_dSupport.v_advance st1))))); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((Base_dCommon.v_step ((v_parseListExprElems (fuel - 1)) st1)) (fun (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_foldCons (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2))) elems); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
# 2445 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListExprElems = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st)) (fun (e0 : Frontend_dAst.t_Expr) (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseListElemAt (fuel - 1)) e0) st0)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then ((Base_dCommon.v_step ((v_parseListExprElems (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) "]") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st1) })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedCommaOrBracket)))))))))
# 2456 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseListElemAt = (fun (fuel : int) (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "@") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "@")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((Frontend_dParser_dSupport.v_withLayout Frontend_dParser_dSupport.C_Layout_LayoutOff) st1) (fun (stO : Frontend_dParser_dSupport.t_PState) -> ((v_parseAtom (fuel - 1)) stO)))) (fun (nm : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsRowAt), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))), (B_dData_dList.C_List__x58__x58_ (e, (B_dData_dList.C_List__x58__x58_ ((v_rowAtNameExpr nm), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef ((v_spanFromExpr e) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
# 2472 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLambda = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "\\")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseLambdaParam st1)) (fun (first : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseLambdaParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2) (B_dData_dList.C_List__x58__x58_ (first, B_dData_dList.C_List_Nil)))) (fun (params : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) "=>")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st4)) (fun (body : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELam (params, body, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st5)))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))
# 2499 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLet = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "let")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseLetBindings (fuel - 1)) st1)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "in")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELet (binds, body, false, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2510 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseLetBindings = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedLetBinding) else (if ((Frontend_dParser_dSupport.v_atKw st) "in") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedLetBinding) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__436; Base_dSource.f_Pos_posCol = dtb__437; Base_dSource.f_Pos_posOffset = dtb__438; Base_dSource.f_Pos_posEndOffset = dtb__439 } -> (if ((Frontend_dParser_dSupport.v_layoutAtOrBelow st) dtb__437) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_LetBindingNotIndented) else (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__437))) st) (fun (stB : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseBindingItemsAt (fuel - 1)) stB) dtb__437)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2522 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCase = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "case")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (scrut : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "of")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseCaseAlts (fuel - 1)) st3)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ECase (scrut, alts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4)))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))
# 2531 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseCaseAlts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_CaseNeedsAlternative) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__440; Base_dSource.f_Pos_posCol = dtb__441; Base_dSource.f_Pos_posOffset = dtb__442; Base_dSource.f_Pos_posEndOffset = dtb__443 } -> (if ((Frontend_dParser_dSupport.v_layoutAtOrBelow st) dtb__441) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_CaseAltNotIndented) else (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__441))) st) (fun (stA : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseAltList (fuel - 1)) stA) dtb__441)) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_badCaseIndent st2) dtb__441) then ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentAfterCaseAlt) else (match alts with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_CaseNeedsAlternative))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
)))))))
  | _ -> failwith "DT: impossible branch"
))))
# 2556 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (altCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__444; Base_dSource.f_Pos_posCol = dtb__445; Base_dSource.f_Pos_posOffset = dtb__446; Base_dSource.f_Pos_posEndOffset = dtb__447 } -> (if (dtb__445 = altCol) then ((Base_dCommon.v_step ((v_parseAlt (fuel - 1)) st)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseAltList (fuel - 1)) st1) altCol)) (fun (rest : Frontend_dAst.t_Alt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (alt, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
))))
# 2567 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAlt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semAlt) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseAltBody fuel) st0)) (fun (alt : Frontend_dAst.t_Alt) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = (alt).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = (alt).Frontend_dAst.f_Alt_altBody; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st1) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))
# 2575 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseAltBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = { Frontend_dAst.f_NodeRef_nodeRefId = (st).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))))
# 2588 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parsePerform = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "perform")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseApplication (fuel - 1)) st1)) (fun (operand : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsPerform), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))), (B_dData_dList.C_List__x58__x58_ (operand, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2617 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandle = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "handle")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseHandleComp (fuel - 1)) st1)) (fun (comp : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "{")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseHandleBody (fuel - 1)) st3)) (fun (blk : t_HandleBlock) (st4 : Frontend_dParser_dSupport.t_PState) -> (match (((v_handleExpr comp) blk) (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4))) with
  | Base_dDiag.C_Check_ErrC (dtb__448) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__448)))
  | Base_dDiag.C_Check_OkC (dtb__449) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__449; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 2639 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleComp = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__450; Frontend_dLexer.f_PTok_ptokPos = dtb__451 } -> (match dtb__450 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__452) -> (let nd_uscrut6 = (Frontend_dParser_dSupport.v_skipDottedName (st).Frontend_dParser_dSupport.f_PState_toksOf) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__453, dtb__454) -> (match dtb__453 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__455; Frontend_dLexer.f_PTok_ptokPos = dtb__456 } -> (match dtb__455 with
  | Frontend_dLexer.C_Tok_TSym (dtb__457) -> (if (dtb__457 = "{") then ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((v_parseExpr (fuel - 1)) st))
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
# 2652 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleNeedsOpClause) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__458; Base_dSource.f_Pos_posCol = dtb__459; Base_dSource.f_Pos_posOffset = dtb__460; Base_dSource.f_Pos_posEndOffset = dtb__461 } -> (if ((Frontend_dParser_dSupport.v_layoutAtOrBelow st) dtb__459) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNotIndented) else (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__459))) st) (fun (stH : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((((v_parseHandleClauses (fuel - 1)) stH) dtb__459) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dList.C_List_Nil)) (fun (p : ((string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe, t_HandleOp B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__463 } -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "}")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleBlock_HandleBlock (dtb__462, dtb__463)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
# 2681 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleClauses = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (clauseCol : int) (retOpt : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (acc : t_HandleOp B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedEndOfInput) else (if ((Frontend_dParser_dSupport.v_atSym st) "}") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__464; Base_dSource.f_Pos_posCol = dtb__465; Base_dSource.f_Pos_posOffset = dtb__466; Base_dSource.f_Pos_posEndOffset = dtb__467 } -> (if (dtb__465 = clauseCol) then (if (v_isReturnClauseHead st) then (match retOpt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleReturnMisplaced)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match acc with
  | B_dData_dList.C_List__x58__x58_ (dtb__469, dtb__470) -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleReturnMisplaced)
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_step ((v_parseHandleRetClause (fuel - 1)) st)) (fun (p : (string, Frontend_dAst.t_Expr, Frontend_dAst.t_NodeRef) B_dData_dTuple.t_Tuple3) (st2 : Frontend_dParser_dSupport.t_PState) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__471; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__472; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__473 } -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__471; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__472; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__473 }))) acc)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCommon.v_step ((v_parseHandleOpClause (fuel - 1)) st)) (fun (op : t_HandleOp) (st2 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseHandleClauses (fuel - 1)) st2) clauseCol) retOpt) (B_dData_dList.C_List__x58__x58_ (op, acc)))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = retOpt; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse acc) }; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))))
# 2711 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleRetClause = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleRet) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st0)) (fun (_ukw : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (x : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) "->")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (body : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = x; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = { Frontend_dAst.f_NodeRef_nodeRefId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st0) st4) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))
# 2723 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClause = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstAltKind) v_semHandleOp) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseHandleOpClauseBody fuel) st0) (st0).Frontend_dParser_dSupport.f_PState_openNodeId)))))
# 2731 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseHandleOpClauseBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pat : Frontend_dAst.t_Pat) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (pat, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match pat with
  | Frontend_dAst.C_Pat_PCon (dtb__474, dtb__475, dtb__476) -> (match (B_dData_dList.v_reverse dtb__475) with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor))
  | B_dData_dList.C_List__x58__x58_ (dtb__477, dtb__478) -> (match dtb__477 with
  | Frontend_dAst.C_Pat_PVar (dtb__479, dtb__480) -> ((((((((v_handleOpTail (fuel - 1)) st) st1) dtb__474) (B_dData_dList.v_reverse dtb__478)) dtb__476) nid) dtb__479)
  | Frontend_dAst.C_Pat_PWild (dtb__481) -> ((((((((v_handleOpTail (fuel - 1)) st) st1) dtb__474) (B_dData_dList.v_reverse dtb__478)) dtb__476) nid) "_")
  | Frontend_dAst.C_Pat_PAs (dtb__482, dtb__483, dtb__484) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PCon (dtb__485, dtb__486, dtb__487) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PInt (dtb__488, dtb__489) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PStr (dtb__490, dtb__491) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | Frontend_dAst.C_Pat_PRecord (dtb__492, dtb__493, dtb__494) -> ((Base_dDiagnostics_dFrontend.v_psErr0At (Frontend_dAst.v_nodeRefSpan dtb__476)) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_HandleClauseNeedsCtor)
)))))))
# 2758 "Vuna/Compiler/Frontend/Parser.vuna"
and v_handleOpTail = (fun (fuel : int) (stStart : Frontend_dParser_dSupport.t_PState) (st : Frontend_dParser_dSupport.t_PState) (cname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Frontend_dAst.t_NodeRef) (nid : int) (kname : string) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "->")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (body : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_HandleOp_HandleOp (cname, pats, psp, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf stStart) st2) }, kname, body)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
# 2810 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseIf = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "if")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (cond : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "then")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st3)) (fun (yes : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st4) "else")) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st5)) (fun (no : Frontend_dAst.t_Expr) (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EIf (cond, yes, no, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st6)))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))))
# 2821 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDo = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "do")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st1) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockNeedsStatement) else (match (Frontend_dParser_dSupport.v_peekPos st1) with
  | { Base_dSource.f_Pos_posLine = dtb__495; Base_dSource.f_Pos_posCol = dtb__496; Base_dSource.f_Pos_posOffset = dtb__497; Base_dSource.f_Pos_posEndOffset = dtb__498 } -> (if ((Frontend_dParser_dSupport.v_layoutAtOrBelow st) dtb__496) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_DoStatementNotIndented) else (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__496))) st1) (fun (stS : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((v_parseDoStmts (fuel - 1)) stS) dtb__496) B_dData_dList.C_List_Nil)) (fun (stmts : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut10 = (B_dData_dList.v_reverse stmts) in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__499, dtb__500) -> (match dtb__499 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__501, dtb__502) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EDo (stmts, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockMustEndWithExpr)
)
  | _ -> ((v_ps0 st2) Base_dDiagnostics_dFrontend.C_PsDiag_DoBlockMustEndWithExpr)
)))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 2847 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmts = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (acc : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__503; Base_dSource.f_Pos_posCol = dtb__504; Base_dSource.f_Pos_posOffset = dtb__505; Base_dSource.f_Pos_posEndOffset = dtb__506 } -> (if (dtb__504 < stmtCol) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if (dtb__504 > stmtCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInDo) else ((Base_dCommon.v_step (((v_parseDoStmt (fuel - 1)) st) stmtCol)) (fun (stmt : Frontend_dAst.t_DoStmt) (st1 : Frontend_dParser_dSupport.t_PState) -> (match (Frontend_dParser_dSupport.v_peekPos st1) with
  | { Base_dSource.f_Pos_posLine = dtb__507; Base_dSource.f_Pos_posCol = dtb__508; Base_dSource.f_Pos_posOffset = dtb__509; Base_dSource.f_Pos_posEndOffset = dtb__510 } -> (if (Frontend_dParser_dSupport.v_isEof st1) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__508 < stmtCol) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (stmt, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })) else (if (dtb__508 > stmtCol) then ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInDo) else ((((v_parseDoStmts (fuel - 1)) st1) stmtCol) (B_dData_dList.C_List__x58__x58_ (stmt, acc))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 2868 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDoStmtKind) v_semDoStmt) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseDoStmtBody fuel) st0) stmtCol) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))
# 2891 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoStmtBody = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (stmtCol : int) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atKw st) "let") then (((v_doLetOrExpr fuel) st) nid) else (let nd_uscrut4 = ((v_parsePatternSingle (Frontend_dParser_dSupport.v_stateFuel st)) st) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_ErrC (dtb__511) -> (if ((v_doStmtBindsAhead st) stmtCol) then (Base_dDiag.C_Check_ErrC (dtb__511)) else (((v_parseDoExprStmt (fuel - 1)) st) nid))
  | Base_dDiag.C_Check_OkC (dtb__512) -> (match dtb__512 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__514 } -> (if ((Frontend_dParser_dSupport.v_atSym dtb__514) "<-") then ((Base_dCommon.v_bind ((v_checkBindersAt st) (B_dData_dList.C_List__x58__x58_ (dtb__513, B_dData_dList.C_List_Nil)))) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym dtb__514) "<-")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (e : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DBind (dtb__513, e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) })); B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))) else (((v_parseDoExprStmt (fuel - 1)) st) nid))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 2909 "Vuna/Compiler/Frontend/Parser.vuna"
and v_doLetOrExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (match ((Frontend_dParser_dSupport.v_expectKw st) "let") with
  | Base_dDiag.C_Check_ErrC (dtb__515) -> (Base_dDiag.C_Check_ErrC (dtb__515))
  | Base_dDiag.C_Check_OkC (dtb__516) -> (let nd_uscrut5 = ((v_parseLetBindings (fuel - 1)) dtb__516) in (match nd_uscrut5 with
  | Base_dDiag.C_Check_OkC (dtb__517) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__518; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 } -> (if ((Frontend_dParser_dSupport.v_atKw dtb__519) "in") then (((v_parseDoExprStmt (fuel - 1)) st) nid) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DLet (dtb__518, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) dtb__519) })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 })))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__520) -> (Base_dDiag.C_Check_ErrC (dtb__520))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2921 "Vuna/Compiler/Frontend/Parser.vuna"
and v_parseDoExprStmt = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExprAtBlockItem (fuel - 1)) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DExpr (e, { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st1) })); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))

# 145 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExpressionSource = (fun (source : string) -> ((Base_dCommon.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel (((((Frontend_dParser_dSupport.v_mkState "<expr>") source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone))) (((((Frontend_dParser_dSupport.v_mkState "<expr>") source) toks) Frontend_dParser_dSupport.C_ParseMode_PmStrict) Frontend_dParser_dSupport.C_EventMode_EvNone))) (fun (e : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC (e)) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfExpr)))))))

# 1124 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassSupersRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st) })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ",")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st1)) (fun (e : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st2) (B_dData_dList.C_List__x58__x58_ (e, acc))))))))))

# 1114 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassSupers = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (((Frontend_dParser_dSupport.v_withLayout Frontend_dParser_dSupport.C_Layout_LayoutOff) st) (fun (stL : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr fuel) stL)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseClassSupersRest (fuel - 1)) st1) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil)))))))))

# 1174 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMacroDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (kwPos : Base_dSource.t_Pos) (nid : int) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "macro")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseMacroParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2) B_dData_dList.C_List_Nil)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) "=")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st4)) st4)) (fun (body : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_MacroDecl_macroName = name; Frontend_dAst.f_MacroDecl_macroParams = params; Frontend_dAst.f_MacroDecl_macroBody = body; Frontend_dAst.f_MacroDecl_macroRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) kwPos) st5) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))))))))))

# 1170 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMacroDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (kwPos : Base_dSource.t_Pos) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semMacroDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> (((v_parseMacroDeclBody st0) kwPos) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1279 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiom = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "axiom")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st3)) st3)) (fun (ty : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st4)) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DAxiom (name, ty, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 })))))))))))))

# 933 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseAxiomExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((Base_dCommon.v_step ((v_parseAxiom st) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DAxiom (dtb__521, dtb__522, dtb__523) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__521, (Frontend_dAst.v_nodeRefSpan dtb__523))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiag.v_icInternal "parseAxiomExport: not an axiom")
)))))

# 1287 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExtern = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "extern")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut5 = (Frontend_dParser_dSupport.v_peekTok st2) in (match nd_uscrut5 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__524; Frontend_dLexer.f_PTok_ptokPos = dtb__525 } -> (match dtb__524 with
  | Frontend_dLexer.C_Tok_TStr (dtb__526) -> ((Base_dCommon.v_step (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__526; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dParser_dSupport.v_advance st2) }))) (fun (cName2 : string) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st3) ":")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st4)) st4)) (fun (ty : Frontend_dAst.t_Expr) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st5)) (fun (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DExtern (name, cName2, ty, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))
  | _ -> (((v_ps1 st2) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("string"))) "string")
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 945 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExternExport = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((Base_dCommon.v_step ((v_parseExtern st) ds)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (match decl with
  | Frontend_dAst.C_Decl_DExtern (dtb__527, dtb__528, dtb__529, dtb__530) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__527, (Frontend_dAst.v_nodeRefSpan dtb__530))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> (Base_dDiag.v_icInternal "parseExternExport: not an extern")
)))))

# 1367 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhereBindings = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__531; Base_dSource.f_Pos_posCol = dtb__532; Base_dSource.f_Pos_posOffset = dtb__533; Base_dSource.f_Pos_posEndOffset = dtb__534 } -> (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) dtb__532) then (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__532))) st) (fun (stB : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseBindingItemsAt (Frontend_dParser_dSupport.v_stateFuel stB)) stB) dtb__532)) (fun (items : t_BindingItem B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_bindingItemsToBinds items)) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1355 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseWhere = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__535; Frontend_dLexer.f_PTok_ptokPos = dtb__536 } -> (match dtb__535 with
  | Frontend_dLexer.C_Tok_TKw (dtb__537) -> (if (dtb__537 = "where") then (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) (Base_dSource.v_posCol dtb__536)) then ((Base_dCommon.v_step (v_parseWhereBindings (Frontend_dParser_dSupport.v_advance st))) (fun (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1321 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClause = (fun (st : Frontend_dParser_dSupport.t_PState) (name : string) (ds : t_DeclStart) -> ((Base_dCommon.v_step ((v_parseClausePatterns (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((v_checkBindersAt st) pats)) (fun (_u : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (body : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseWhere st3)) (fun (wheres : Frontend_dAst.t_Binding B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (let body2 = (match wheres with
  | B_dData_dList.C_List_Nil -> body
  | B_dData_dList.C_List__x58__x58_ (dtb__538, dtb__539) -> (Frontend_dAst.C_Expr_ELet (wheres, body, true, (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st4))))
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DFun (name, pats, body2, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))))

# 1611 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorArgs = (fun (fuel : int) (startLine : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (if (v_compactAtomStarts st) then ((Base_dSource.v_posLine (Frontend_dParser_dSupport.v_peekPos st)) = startLine) else false) then ((Base_dCommon.v_step (((Frontend_dParser_dSupport.v_withLayout Frontend_dParser_dSupport.C_Layout_LayoutOff) st) (fun (stO : Frontend_dParser_dSupport.t_PState) -> ((v_parseAtomBase (fuel - 1)) stO)))) (fun (a : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> ((((v_parseCompactCtorArgs (fuel - 1)) startLine) st1) (B_dData_dList.C_List__x58__x58_ (a, acc))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1622 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtor = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) -> (let startLine = (Base_dSource.v_posLine (Frontend_dParser_dSupport.v_peekPos st)) in ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((v_parseCompactCtorArgs (Frontend_dParser_dSupport.v_stateFuel st1)) startLine) st1) B_dData_dList.C_List_Nil)) (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (let ref = (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st2)) in (let ty = (((v_compactCtorTy ref) args) (((v_compactFamilyTy family) params) ref)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dSupport.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = ref }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))))

# 1643 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCompactCtorsRest = (fun (fuel : int) (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "|") then ((Base_dCommon.v_step (((v_parseCompactCtor family) params) (Frontend_dParser_dSupport.v_advance st))) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseCompactCtorsRest (fuel - 1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, acc))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 1637 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCompactCtors = (fun (family : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCompactCtor family) params) st)) (fun (c : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> (((((v_parseCompactCtorsRest (Frontend_dParser_dSupport.v_stateFuel st1)) family) params) st1) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))))))

# 1700 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFieldBody = (fun (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Field_fieldName = name; Frontend_dAst.f_Field_fieldType = ty; Frontend_dAst.f_Field_fieldRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1697 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseField = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstFieldKind) v_semField) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseFieldBody st0) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1686 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseFieldList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (fieldCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__540; Base_dSource.f_Pos_posCol = dtb__541; Base_dSource.f_Pos_posOffset = dtb__542; Base_dSource.f_Pos_posEndOffset = dtb__543 } -> (if (dtb__541 = fieldCol) then ((Base_dCommon.v_step (v_parseField st)) (fun (fld : Frontend_dAst.t_Field) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseFieldList (fuel - 1)) st1) fieldCol)) (fun (rest : Frontend_dAst.t_Field B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (fld, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__541 > fieldCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInRecord) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1678 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFields = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__544; Base_dSource.f_Pos_posCol = dtb__545; Base_dSource.f_Pos_posOffset = dtb__546; Base_dSource.f_Pos_posEndOffset = dtb__547 } -> (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) dtb__545) then (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__545))) st) (fun (stF : Frontend_dParser_dSupport.t_PState) -> (((v_parseFieldList (Frontend_dParser_dSupport.v_stateFuel stF)) stF) dtb__545))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1024 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecordExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3b) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseFields st4)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__548; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__549 } -> (let decl = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__548, dtb__549, lin, (((v_declRefAt st) ds) st6))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st6 })))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1655 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseRecord = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "record")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseFields st4)) (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st5)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st6 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__550; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__551 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DRecord (name, params, fields, dtb__550, dtb__551, lin, (((v_declRefAt st) ds) st6))); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 1762 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseClassParams = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__552; Frontend_dLexer.f_PTok_ptokPos = dtb__553 } -> (match dtb__552 with
  | Frontend_dLexer.C_Tok_TSym (dtb__554) -> (if (dtb__554 = "(") then (if (v_parenIsMemberList st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "(")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parsePiNames (fuel - 1)) st1)) (fun (names : string B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st2) ":")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((Frontend_dParser_dSupport.v_withLayout Frontend_dParser_dSupport.C_Layout_LayoutOff) st3) (fun (stK : Frontend_dParser_dSupport.t_PState) -> ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel stK)) stK)))) (fun (kind : Frontend_dAst.t_Expr) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st4) ")")) (fun (st5 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (fuel - 1)) st5)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st6 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_ClassParam_classParamName = n; Frontend_dAst.f_ClassParam_classParamKind = (B_dData_dMaybe.C_Maybe_Just (kind)) })) names)) rest); B_dData_dTuple.f_Tuple2_t2_u1 = st6 }))))))))))))))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__555) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (fuel - 1)) st1)) (fun (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_ClassParam_classParamName = name; Frontend_dAst.f_ClassParam_classParamKind = B_dData_dMaybe.C_Maybe_Nothing }, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1081 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassHead = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (v_classSupersFollow st) then ((Base_dCommon.v_bind ((v_parseClassSupers (Frontend_dParser_dSupport.v_stateFuel st)) st)) (fun (p : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dParser_dSupport.t_PState) B_dData_dTuple.t_Tuple2) -> (let supers = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = supers }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 })))))))))) else ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseClassParams (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ClassHead_classHeadName = name; f_ClassHead_classHeadParams = params; f_ClassHead_classHeadSupers = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))

# 1795 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigBody = (fun (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassMethod_classMethodName = name; Frontend_dAst.f_ClassMethod_classMethodType = ty; Frontend_dAst.f_ClassMethod_classMethodRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1791 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSig = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstMethodKind) v_semMethod) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseMethodSigBody st0) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1780 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseMethodSigList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (methodCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__556; Base_dSource.f_Pos_posCol = dtb__557; Base_dSource.f_Pos_posOffset = dtb__558; Base_dSource.f_Pos_posEndOffset = dtb__559 } -> (if (dtb__557 = methodCol) then ((Base_dCommon.v_step (v_parseMethodSig st)) (fun (m : Frontend_dAst.t_ClassMethod) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseMethodSigList (fuel - 1)) st1) methodCol)) (fun (rest : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (m, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__557 > methodCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInClass) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1772 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseMethodSigs = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__560; Base_dSource.f_Pos_posCol = dtb__561; Base_dSource.f_Pos_posOffset = dtb__562; Base_dSource.f_Pos_posEndOffset = dtb__563 } -> (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) dtb__561) then (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__561))) st) (fun (stM : Frontend_dParser_dSupport.t_PState) -> (((v_parseMethodSigList (Frontend_dParser_dSupport.v_stateFuel stM)) stM) dtb__561))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1053 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClassExport = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassExportMembers st2)) (fun (members : Frontend_dAst.t_ExportMembers) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st3) "where")) (fun (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseMethodSigs st4)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st5 : Frontend_dParser_dSupport.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st5))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType ((h).f_ClassHead_classHeadName, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))))))))))))))

# 1743 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseClass = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "class")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseClassHead st1)) (fun (h : t_ClassHead) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseMethodSigs st3)) (fun (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (let decl = (Frontend_dAst.C_Decl_DClass ((h).f_ClassHead_classHeadName, (h).f_ClassHead_classHeadParams, (h).f_ClassHead_classHeadSupers, methods, (((v_declRefAt st) ds) st4))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st4 }))))))))))))

# 1847 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCtxRest = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if ((Frontend_dParser_dSupport.v_atSym st) "=>") then ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st))) (fun (hd : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else ((Base_dCommon.v_step ((v_parseExpr fuel) st)) (fun (e : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then (((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e, acc))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) "=>")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) st2)) (fun (hd : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (e, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = hd }; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))))))))))

# 1821 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtxThenExpr = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else ((Base_dCommon.v_step ((v_parseExpr fuel) st)) (fun (e1 : Frontend_dAst.t_Expr) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) "=>") then ((Base_dCommon.v_step ((v_parseExpr (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1))) (fun (hd : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_ctxThenSplit e1) hd); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (if ((Frontend_dParser_dSupport.v_atSym st1) ",") then (((v_parseCtxRest (fuel - 1)) (Frontend_dParser_dSupport.v_advance st1)) (B_dData_dList.C_List__x58__x58_ (e1, B_dData_dList.C_List_Nil))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = e1 }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))

# 1307 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSignature = (fun (st : Frontend_dParser_dSupport.t_PState) (allowCtx : bool) (name : string) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseCtxThenExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__564; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__565 } -> (match dtb__564 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, B_dData_dList.C_List_Nil, dtb__565, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))
  | _ -> (if allowCtx then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (name, dtb__564, dtb__565, (((v_declRefAt st) ds) st2))); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })) else ((v_ps0 st1) Base_dDiagnostics_dFrontend.C_PsDiag_ConstraintUnsupportedHere))
)
  | _ -> failwith "DT: impossible branch"
))))))

# 912 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedValue = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__566; Frontend_dLexer.f_PTok_ptokPos = dtb__567 } -> (match dtb__566 with
  | Frontend_dLexer.C_Tok_TSym (dtb__568) -> (if (dtb__568 = "(") then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step (((v_parseClause st1) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__568) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step ((((v_parseSignature st1) true) dtb__568) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__568, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__568) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step (((v_parseClause st1) dtb__568) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (dtb__568, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) dtb__568) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__569) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else ((Base_dCommon.v_step (((v_parseClause st1) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESValue (name, (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2))))); f_ParsedDecl_parsedOpacity = (((v_opacitySpecOf op) name) (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2)); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name")
)
  | _ -> failwith "DT: impossible branch"
)))

# 995 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityValue = (fun (kind : Frontend_dAst.t_Opacity) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__570; Frontend_dLexer.f_PTok_ptokPos = dtb__571 } -> (match dtb__570 with
  | Frontend_dLexer.C_Tok_TSym (dtb__572) -> (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__572) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step ((((v_parseSignature st1) true) dtb__572) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = dtb__572; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature"))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__573) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((Base_dCommon.v_step ((((v_parseSignature st1) true) name) ds)) (fun (decl : Frontend_dAst.t_Decl) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_OpacitySpec_opacityName = name; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = (((Frontend_dParser_dSupport.v_spanFromStart (Frontend_dParser_dSupport.v_fileOf st)) (ds).f_DeclStart_declStartPos) st2) })); f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature"))))
  | _ -> (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature")
)
  | _ -> failwith "DT: impossible branch"
)))

# 978 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__574; Frontend_dLexer.f_PTok_ptokPos = dtb__575 } -> (match dtb__574 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__576) -> (if (dtb__576 = "abstract") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityAbstract) st1) ds))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl))
  | Frontend_dLexer.C_Tok_TKw (dtb__577) -> (if (dtb__577 = "opaque") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "opaque")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityOpaque) st1) ds))) else (if (dtb__577 = "transparent") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "transparent")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (((v_parseOpacityValue Frontend_dAst.C_Opacity_OpacityTransparent) st1) ds))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 970 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseOpacityDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseOpacityDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 1889 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (if (v_instanceMethodStart st) then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((((v_parseSignature st1) false) name) ds) else (((v_parseClause st1) name) ds)))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedInstanceMethod)))

# 1878 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (v_instanceMethodStart st) then ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseInstanceDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedInstanceMethod)))

# 1868 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseInstanceDeclList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (declCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__578; Base_dSource.f_Pos_posCol = dtb__579; Base_dSource.f_Pos_posOffset = dtb__580; Base_dSource.f_Pos_posEndOffset = dtb__581 } -> (if (dtb__579 = declCol) then ((Base_dCommon.v_step (v_parseInstanceDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseInstanceDeclList (fuel - 1)) st1) declCol)) (fun (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (decl, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__579 > declCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInInstance) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1860 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceBody = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__582; Base_dSource.f_Pos_posCol = dtb__583; Base_dSource.f_Pos_posOffset = dtb__584; Base_dSource.f_Pos_posEndOffset = dtb__585 } -> (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) dtb__583) then (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__583))) st) (fun (stI : Frontend_dParser_dSupport.t_PState) -> (((v_parseInstanceDeclList (Frontend_dParser_dSupport.v_stateFuel stI)) stI) dtb__583))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1815 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstanceTail = (fun (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) (head : Frontend_dAst.t_Expr) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseInstanceBody st3)) (fun (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DInstance (ctxE, head, methods, (((v_declRefAt st) ds) st4))); B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))

# 1804 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseInstance = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "instance")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseCtxThenExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (hc : (Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match hc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__586; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__587 } -> (((((v_parseInstanceTail dtb__586) dtb__587) st) ds) st2)
  | _ -> failwith "DT: impossible branch"
))))))

# 1944 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtorBody = (fun (st : Frontend_dParser_dSupport.t_PState) (nid : int) -> ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st1) ":")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (ty : Frontend_dAst.t_Expr) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind (v_rejectCtxSuffix st3)) (fun (st3b : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = name; Frontend_dAst.f_Ctor_ctorType = ty; Frontend_dAst.f_Ctor_ctorArity = (Frontend_dParser_dSupport.v_countArrows ty); Frontend_dAst.f_Ctor_ctorRef = { Frontend_dAst.f_NodeRef_nodeRefId = nid; Frontend_dAst.f_NodeRef_nodeRefSpan = ((Frontend_dParser_dSupport.v_spanOf st) st3) } }; B_dData_dTuple.f_Tuple2_t2_u1 = st3b })))))))))))

# 1941 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtor = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstCtorKind) v_semCtor) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseCtorBody st0) (st0).Frontend_dParser_dSupport.f_PState_openNodeId))))

# 1930 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseCtorList = (fun (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (ctorCol : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__588; Base_dSource.f_Pos_posCol = dtb__589; Base_dSource.f_Pos_posOffset = dtb__590; Base_dSource.f_Pos_posEndOffset = dtb__591 } -> (if (dtb__589 = ctorCol) then ((Base_dCommon.v_step (v_parseCtor st)) (fun (ctor : Frontend_dAst.t_Ctor) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCtorList (fuel - 1)) st1) ctorCol)) (fun (rest : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (ctor, rest)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))) else (if (dtb__589 > ctorCol) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_UnexpectedIndentInData) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | _ -> failwith "DT: impossible branch"
))))

# 1922 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseCtors = (fun (st : Frontend_dParser_dSupport.t_PState) -> (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__592; Base_dSource.f_Pos_posCol = dtb__593; Base_dSource.f_Pos_posOffset = dtb__594; Base_dSource.f_Pos_posEndOffset = dtb__595 } -> (if ((Frontend_dParser_dSupport.v_layoutContinuesAt st) dtb__593) then (((Frontend_dParser_dSupport.v_withLayout (Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__593))) st) (fun (stC : Frontend_dParser_dSupport.t_PState) -> (((v_parseCtorList (Frontend_dParser_dSupport.v_stateFuel stC)) stC) dtb__593))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
)))

# 1554 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataDeclAfterHead = (fun (kind : Frontend_dAst.t_DataKind) (lin : bool) (name : string) (params : string B_dData_dList.t_List) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (if ((Frontend_dParser_dSupport.v_atSym st) "=") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) "=")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (((v_parseCompactCtors name) params) st1)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st2)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st3 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__596; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__597 } -> (let ty = (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef ((Frontend_dParser_dSupport.v_spanOf st) st1)))) in (let decl = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__596, dtb__597, kind, Frontend_dAst.C_DataStyle_DataCompact, lin, (((v_declRefAt st) ds) st3))) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = decl; B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectSym st) ":")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseExpr (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (ty : Frontend_dAst.t_Expr) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st2) "where")) (fun (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseCtors st3)) (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (st4 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseDeriving st4)) (fun (dv : (string B_dData_dList.t_List, bool) B_dData_dTuple.t_Tuple2) (st5 : Frontend_dParser_dSupport.t_PState) -> (match dv with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__598; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__599 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DData (name, params, ty, ctors, dtb__598, dtb__599, kind, Frontend_dAst.C_DataStyle_DataFull, lin, (((v_declRefAt st) ds) st5))); B_dData_dTuple.f_Tuple2_t2_u1 = st5 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))))

# 1018 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExportLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseOptionalMembers st3)) (fun (members : Frontend_dAst.t_ExportMembers) (st3b : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((((((v_parseDataDeclAfterHead kind) lin) name) params) st3b) ds)) (fun (decl : Frontend_dAst.t_Decl) (st4 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_ExportSpec_ESType (name, members, (Frontend_dAst.v_declSpan decl))))); f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))))))))))

# 1012 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (((((v_parseDataExportLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) ds))

# 1015 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtypeExport = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (((((v_parseDataExportLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) ds))

# 958 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearExport = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st1) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__600; Frontend_dLexer.f_PTok_ptokPos = dtb__601 } -> (match dtb__600 with
  | Frontend_dLexer.C_Tok_TKw (dtb__602) -> (if (dtb__602 = "data") then (((v_parseDataExport true) st1) ds) else (if (dtb__602 = "newtype") then (((v_parseNewtypeExport true) st1) ds) else (if (dtb__602 = "record") then (((v_parseRecordExport true) st1) ds) else (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 867 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportedPlain = (fun (op : Frontend_dAst.t_Opacity B_dData_dMaybe.t_Maybe) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__603; Frontend_dLexer.f_PTok_ptokPos = dtb__604 } -> (match dtb__603 with
  | Frontend_dLexer.C_Tok_TSym (dtb__605) -> (((v_parseExportedValue op) st) ds)
  | Frontend_dLexer.C_Tok_TIdent (dtb__606) -> (((v_parseExportedValue op) st) ds)
  | Frontend_dLexer.C_Tok_TKw (dtb__607) -> (if (dtb__607 = "data") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (((v_parseDataExport false) st) ds)) else (if (dtb__607 = "newtype") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (((v_parseNewtypeExport false) st) ds)) else (if (dtb__607 = "linear") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((v_parseLinearExport st) ds)) else (if (dtb__607 = "record") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (((v_parseRecordExport false) st) ds)) else (if (dtb__607 = "class") then (if (v_opacityGiven op) then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((v_parseClassExport st) ds)) else (if (dtb__607 = "axiom") then (((v_parseAxiomExport op) st) ds) else (if (dtb__607 = "extern") then (((v_parseExternExport op) st) ds) else (if (dtb__607 = "transparent") then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else (if (dtb__607 = "opaque") then (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value signature"))) "value signature") else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl))))))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 861 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st)) (fun (_u : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atKw st1) "opaque") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "opaque")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityOpaque))) st2) ds))) else (if ((Frontend_dParser_dSupport.v_atKw st1) "transparent") then ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st1) "transparent")) (fun (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityTransparent))) st2) ds))) else (if ((v_atIdentName st1) "abstract") then ((Base_dCommon.v_step (Frontend_dParser_dSupport.v_expectIdent st1)) (fun (_u : string) (st2 : Frontend_dParser_dSupport.t_PState) -> (((v_parseExportedValue (B_dData_dMaybe.C_Maybe_Just (Frontend_dAst.C_Opacity_OpacityAbstract))) st2) ds))) else (((v_parseExportedPlain B_dData_dMaybe.C_Maybe_Nothing) st1) ds)))))))

# 853 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseExportDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semParsedDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseExportDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 1548 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDataLike = (fun (kw : string) (kind : Frontend_dAst.t_DataKind) (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) kw)) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_expectDottedIdent st1)) (fun (name : string) (st2 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseParams (Frontend_dParser_dSupport.v_stateFuel st2)) st2)) (fun (params : string B_dData_dList.t_List) (st3 : Frontend_dParser_dSupport.t_PState) -> ((((((v_parseDataDeclAfterHead kind) lin) name) params) st3) ds))))))))

# 1541 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseData = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (((((v_parseDataLike "data") Frontend_dAst.C_DataKind_DataPlain) lin) st) ds))

# 1544 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseNewtype = (fun (lin : bool) (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (((((v_parseDataLike "newtype") Frontend_dAst.C_DataKind_DataNewtype) lin) st) ds))

# 1530 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseLinearDecl = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> ((Base_dCommon.v_bind ((Frontend_dParser_dSupport.v_expectKw st) "linear")) (fun (st1 : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut3 = (Frontend_dParser_dSupport.v_peekTok st1) in (match nd_uscrut3 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__608; Frontend_dLexer.f_PTok_ptokPos = dtb__609 } -> (match dtb__608 with
  | Frontend_dLexer.C_Tok_TKw (dtb__610) -> (if (dtb__610 = "data") then (((v_parseData true) st1) ds) else (if (dtb__610 = "newtype") then (((v_parseNewtype true) st1) ds) else (if (dtb__610 = "record") then (((v_parseRecord true) st1) ds) else (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record"))))
  | _ -> (((v_ps1 st1) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("data/record"))) "data/record")
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1243 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDeclBody = (fun (st : Frontend_dParser_dSupport.t_PState) (ds : t_DeclStart) -> (let nd_uscrut2 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__611; Frontend_dLexer.f_PTok_ptokPos = dtb__612 } -> (match dtb__611 with
  | Frontend_dLexer.C_Tok_TSym (dtb__613) -> (if (dtb__613 = "(") then ((Base_dCommon.v_step (v_expectDeclName st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((((v_parseSignature st1) true) name) ds) else (((v_parseClause st1) name) ds)))) else (if (Frontend_dParser_dSupport.v_isReservedValueName dtb__613) then ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl) else (let st1 = (Frontend_dParser_dSupport.v_advance st) in (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((((v_parseSignature st1) true) dtb__613) ds) else (((v_parseClause st1) dtb__613) ds)))))
  | Frontend_dLexer.C_Tok_TIdent (dtb__614) -> ((Base_dCommon.v_step (v_expectDottedIdent st)) (fun (name : string) (st1 : Frontend_dParser_dSupport.t_PState) -> (if ((Frontend_dParser_dSupport.v_atSym st1) ":") then ((((v_parseSignature st1) true) name) ds) else (((v_parseClause st1) name) ds))))
  | Frontend_dLexer.C_Tok_TKw (dtb__615) -> (if (dtb__615 = "data") then (((v_parseData false) st) ds) else (if (dtb__615 = "newtype") then (((v_parseNewtype false) st) ds) else (if (dtb__615 = "linear") then ((v_parseLinearDecl st) ds) else (if (dtb__615 = "axiom") then ((v_parseAxiom st) ds) else (if (dtb__615 = "extern") then ((v_parseExtern st) ds) else (if (dtb__615 = "record") then (((v_parseRecord false) st) ds) else (if (dtb__615 = "class") then ((v_parseClass st) ds) else (if (dtb__615 = "instance") then ((v_parseInstance st) ds) else ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)))))))))
  | _ -> ((v_ps0 st) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedTopLevelDecl)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1235 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> ((((Frontend_dParser_dSupport.v_withExtent Frontend_dCst.C_CstKind_CstDeclKind) v_semDecl) st) (fun (st0 : Frontend_dParser_dSupport.t_PState) -> ((v_parseDeclBody st0) { f_DeclStart_declStartId = (st0).Frontend_dParser_dSupport.f_PState_openNodeId; f_DeclStart_declStartPos = (Frontend_dParser_dSupport.v_peekPos st0) }))))

# 788 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseFixityOrDecl = (fun (st : Frontend_dParser_dSupport.t_PState) -> (let nd_uscrut1 = (Frontend_dParser_dSupport.v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__616; Frontend_dLexer.f_PTok_ptokPos = dtb__617 } -> (match dtb__616 with
  | Frontend_dLexer.C_Tok_TKw (dtb__618) -> (if (dtb__618 = "infixl") then ((Base_dCommon.v_step (((v_parseFixityDecl st) 1) dtb__617)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__618 = "infixr") then ((Base_dCommon.v_step (((v_parseFixityDecl st) 2) dtb__617)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__618 = "infix") then ((Base_dCommon.v_step (((v_parseFixityDecl st) 0) dtb__617)) (fun (fd : Frontend_dAst.t_FixityDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = (B_dData_dMaybe.C_Maybe_Just (fd)); f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (dtb__618 = "macro") then ((Base_dCommon.v_step ((v_parseMacroDecl st) dtb__617)) (fun (md : Frontend_dAst.t_MacroDecl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = (B_dData_dMaybe.C_Maybe_Just (md)) }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))) else (if (v_exportStart st) then (v_parseExportDecl st) else (if (v_opacityStart st) then (v_parseOpacityDecl st) else ((Base_dCommon.v_step (v_parseDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))))
  | _ -> (if (v_exportStart st) then (v_parseExportDecl st) else (if (v_opacityStart st) then (v_parseOpacityDecl st) else ((Base_dCommon.v_step (v_parseDecl st)) (fun (decl : Frontend_dAst.t_Decl) (st1 : Frontend_dParser_dSupport.t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_ParsedDecl_parsedFixity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedDecl = (B_dData_dMaybe.C_Maybe_Just (decl)); f_ParsedDecl_parsedExport = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedOpacity = B_dData_dMaybe.C_Maybe_Nothing; f_ParsedDecl_parsedMacro = B_dData_dMaybe.C_Maybe_Nothing }; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))
)
  | _ -> failwith "DT: impossible branch"
)))

# 658 "Vuna/Compiler/Frontend/Parser.vuna"
let rec v_parseDecls = (fun (recover : bool) (fuel : int) (st : Frontend_dParser_dSupport.t_PState) (blockCol : int) (acc : t_DeclAcc) (blocks : t_DeclBlock) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "parser") else (if (Frontend_dParser_dSupport.v_isEof st) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_reverseDeclAcc acc); B_dData_dTuple.f_Tuple3_t3_u1 = st; B_dData_dTuple.f_Tuple3_t3_u2 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dSupport.v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__619; Base_dSource.f_Pos_posCol = dtb__620; Base_dSource.f_Pos_posOffset = dtb__621; Base_dSource.f_Pos_posEndOffset = dtb__622 } -> (if (dtb__620 = blockCol) then (match (v_parseFixityOrDecl st) with
  | Base_dDiag.C_Check_ErrC (dtb__623) -> (if recover then (let st2 = ((v_recoverDecl st) blockCol) in ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) st2) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__624; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__625; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__626 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__624; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__625; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__623, dtb__626)) }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiag.C_Check_ErrC (dtb__623)))
  | Base_dDiag.C_Check_OkC (dtb__627) -> (let pd = (B_dData_dTuple_dOps.v_firstOf dtb__627) in (let st1 = (B_dData_dTuple_dOps.v_secondOf dtb__627) in (let acc2 = ((v_addParsedDecl pd) acc) in (let verdict = ((v_blockStep blocks) pd) in (match (B_dData_dTuple_dOps.v_firstOf verdict) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (if recover then ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__629; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__630; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__631 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__629; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__630; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (dtb__628, dtb__631)) }))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_ErrC (dtb__628)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_parseDecls recover) (fuel - 1)) st1) blockCol) acc2) (B_dData_dTuple_dOps.v_secondOf verdict))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) else (if recover then ((Base_dCommon.v_bind ((((((v_parseDecls true) (fuel - 1)) ((v_recoverDecl st) blockCol)) blockCol) acc) (v_dbMarkResume (v_dbClose blocks)))) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__632; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__633; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__634 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__632; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__633; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dList.C_List__x58__x58_ (((v_declColumnDiag st) blockCol), dtb__634)) }))
  | _ -> failwith "DT: impossible branch"
))) else (((v_ps1 st) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedDeclAtColumn ((string_of_int blockCol)))) (string_of_int blockCol))))
  | _ -> failwith "DT: impossible branch"
))))

# 323 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceFile = (fun (recover : bool) (st : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step (v_parseModDecl st)) (fun (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (st1 : Frontend_dParser_dSupport.t_PState) -> ((Base_dCommon.v_step ((v_parseImports (Frontend_dParser_dSupport.v_stateFuel st1)) st1)) (fun (imp : (Frontend_dAst.t_Import B_dData_dList.t_List, Frontend_dAst.t_ExportItem B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (st2 : Frontend_dParser_dSupport.t_PState) -> (match imp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__635; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__636 } -> (if (Frontend_dParser_dSupport.v_isEof st2) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__635; Frontend_dAst.f_SourceFile_sourceFileFixities = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileMacros = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileDecls = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileExports = B_dData_dList.C_List_Nil; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__636; Frontend_dAst.f_SourceFile_sourceFileOpacity = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) else (match (Frontend_dParser_dSupport.v_peekPos st2) with
  | { Base_dSource.f_Pos_posLine = dtb__637; Base_dSource.f_Pos_posCol = dtb__638; Base_dSource.f_Pos_posOffset = dtb__639; Base_dSource.f_Pos_posEndOffset = dtb__640 } -> (let stD = { st2 with Frontend_dParser_dSupport.f_PState_layoutStackOf = (B_dData_dList.C_List__x58__x58_ ((Frontend_dParser_dSupport.C_Layout_LayoutBlock (dtb__638)), (st2).Frontend_dParser_dSupport.f_PState_layoutStackOf)) } in ((Base_dCommon.v_bind ((((((v_parseDecls recover) (Frontend_dParser_dSupport.v_stateFuel stD)) stD) dtb__638) v_emptyDeclAcc) v_emptyDeclBlock)) (fun (r : (t_DeclAcc, Frontend_dParser_dSupport.t_PState, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match r with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__641; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__642; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__643 } -> (match dtb__641 with
  | { f_DeclAcc_declAccFixities = dtb__644; f_DeclAcc_declAccDecls = dtb__645; f_DeclAcc_declAccExports = dtb__646; f_DeclAcc_declAccOpacity = dtb__647; f_DeclAcc_declAccMacros = dtb__648 } -> (let sf = { Frontend_dAst.f_SourceFile_sourceFileModDecl = hdr; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__635; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__644; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb__648; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__645; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__646; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__636; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__647 } in (if (Frontend_dParser_dSupport.v_isEof dtb__642) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__642 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__643 })) else (if recover then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sf; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__642 }; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__643) (B_dData_dList.C_List__x58__x58_ ((v_endOfInputDiag dtb__642), B_dData_dList.C_List_Nil))) })) else ((v_ps0 dtb__642) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedEndOfInput))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 91 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceCore = (fun (events : Frontend_dParser_dSupport.t_EventMode) (file : string) (source : string) -> (let nd_uscrut3 = (Frontend_dLexer.v_lexSourceWithComments source) in (match nd_uscrut3 with
  | Base_dDiag.C_Check_OkC (dtb__649) -> (match dtb__649 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__650; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 } -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) dtb__650) Frontend_dParser_dSupport.C_ParseMode_PmTool) events) in (match ((v_parseSourceFile false) st0) with
  | Base_dDiag.C_Check_ErrC (dtb__652) -> (Base_dDiag.C_Check_ErrC (dtb__652))
  | Base_dDiag.C_Check_OkC (dtb__653) -> (Base_dDiag.C_Check_OkC ({ f_ParsedCore_pcSource = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__653)); f_ParsedCore_pcComments = dtb__651; f_ParsedCore_pcToks = dtb__650; f_ParsedCore_pcFin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__653)) }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__654) -> (Base_dDiag.C_Check_ErrC (dtb__654))
  | _ -> failwith "DT: impossible branch"
)))

# 108 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceDetailed = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dSupport.C_EventMode_EvFull) file) source) with
  | Base_dDiag.C_Check_ErrC (dtb__655) -> (Base_dDiag.C_Check_ErrC (dtb__655))
  | Base_dDiag.C_Check_OkC (dtb__656) -> (let events = (Frontend_dParser_dSupport.v_eventsOf (dtb__656).f_ParsedCore_pcFin) in (let toks = (((Frontend_dCst.v_lexTokensOf source) (dtb__656).f_ParsedCore_pcToks) (dtb__656).f_ParsedCore_pcComments) in (let cst = (((((((Frontend_dCst.v_nestToTreeWithSurface toks) events) ((Frontend_dCst.v_parenEntriesOf (dtb__656).f_ParsedCore_pcToks) events)) ((dtb__656).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_backtickShapes) ((dtb__656).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_sectionShapes) ((dtb__656).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_interpMultis) ((dtb__656).f_ParsedCore_pcFin).Frontend_dParser_dSupport.f_PState_templateHoles) in (Base_dDiag.C_Check_OkC ({ f_ParsedSource_parsedFile = (Frontend_dAstView.v_ofTree cst); f_ParsedSource_parsedComments = (dtb__656).f_ParsedCore_pcComments; f_ParsedSource_parsedRawToks = (dtb__656).f_ParsedCore_pcToks; f_ParsedSource_parsedCst = cst; f_ParsedSource_parsedToks = toks })))))
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceWithComments = (fun (file : string) (source : string) -> (match (((v_parseSourceCore Frontend_dParser_dSupport.C_EventMode_EvNone) file) source) with
  | Base_dDiag.C_Check_ErrC (dtb__657) -> (Base_dDiag.C_Check_ErrC (dtb__657))
  | Base_dDiag.C_Check_OkC (dtb__658) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__658).f_ParsedCore_pcSource; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__658).f_ParsedCore_pcComments }))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSource = (fun (file : string) (source : string) -> (let nd_uscrut2 = ((v_parseSourceWithComments file) source) in (match nd_uscrut2 with
  | Base_dDiag.C_Check_OkC (dtb__659) -> (match dtb__659 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__660; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__661 } -> (Base_dDiag.C_Check_OkC (dtb__660))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__662) -> (Base_dDiag.C_Check_ErrC (dtb__662))
  | _ -> failwith "DT: impossible branch"
)))

# 3178 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecoveringTokens = (fun (file : string) (source : string) (mode : Frontend_dParser_dSupport.t_ParseMode) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let st0 = (((((Frontend_dParser_dSupport.v_mkState file) source) toks) mode) Frontend_dParser_dSupport.C_EventMode_EvLayout) in ((Base_dCommon.v_bind ((v_parseSourceFile true) st0)) (fun (p : ((Frontend_dAst.t_SourceFile, Frontend_dParser_dSupport.t_PState) B_dData_dTuple.t_Tuple2, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let fin = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf p)) in (let events = (Frontend_dParser_dSupport.v_eventsOf fin) in (let parens = ((Frontend_dCst.v_parenEntriesOf toks) events) in (let holes = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) (fin).Frontend_dParser_dSupport.f_PState_templateHoles) in (let facts = ((((Frontend_dCst.v_fixityFactsOfParts parens) (fin).Frontend_dParser_dSupport.f_PState_backtickShapes) (fin).Frontend_dParser_dSupport.f_PState_sectionShapes) holes) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = facts }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))))))

# 3166 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parseSourceRecovering = (fun (file : string) (source : string) -> ((Base_dCommon.v_bind (Frontend_dLexer.v_lexSource source)) (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> ((((v_parseSourceRecoveringTokens file) source) Frontend_dParser_dSupport.C_ParseMode_PmStrict) toks))))

# 65 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFile = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__663; f_ParsedSource_parsedComments = dtb__664; f_ParsedSource_parsedRawToks = dtb__665; f_ParsedSource_parsedCst = dtb__666; f_ParsedSource_parsedToks = dtb__667 } -> dtb__663
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedComments = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__668; f_ParsedSource_parsedComments = dtb__669; f_ParsedSource_parsedRawToks = dtb__670; f_ParsedSource_parsedCst = dtb__671; f_ParsedSource_parsedToks = dtb__672 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedRawToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__673; f_ParsedSource_parsedComments = dtb__674; f_ParsedSource_parsedRawToks = dtb__675; f_ParsedSource_parsedCst = dtb__676; f_ParsedSource_parsedToks = dtb__677 } -> dtb__675
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedCst = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__678; f_ParsedSource_parsedComments = dtb__679; f_ParsedSource_parsedRawToks = dtb__680; f_ParsedSource_parsedCst = dtb__681; f_ParsedSource_parsedToks = dtb__682 } -> dtb__681
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedToks = (fun (p : t_ParsedSource) -> (match p with
  | { f_ParsedSource_parsedFile = dtb__683; f_ParsedSource_parsedComments = dtb__684; f_ParsedSource_parsedRawToks = dtb__685; f_ParsedSource_parsedCst = dtb__686; f_ParsedSource_parsedToks = dtb__687 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcSource = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__688; f_ParsedCore_pcComments = dtb__689; f_ParsedCore_pcToks = dtb__690; f_ParsedCore_pcFin = dtb__691 } -> dtb__688
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcComments = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__692; f_ParsedCore_pcComments = dtb__693; f_ParsedCore_pcToks = dtb__694; f_ParsedCore_pcFin = dtb__695 } -> dtb__693
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcToks = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__696; f_ParsedCore_pcComments = dtb__697; f_ParsedCore_pcToks = dtb__698; f_ParsedCore_pcFin = dtb__699 } -> dtb__698
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Parser.vuna"
let v_pcFin = (fun (p : t_ParsedCore) -> (match p with
  | { f_ParsedCore_pcSource = dtb__700; f_ParsedCore_pcComments = dtb__701; f_ParsedCore_pcToks = dtb__702; f_ParsedCore_pcFin = dtb__703 } -> dtb__703
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccFixities = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__704; f_DeclAcc_declAccDecls = dtb__705; f_DeclAcc_declAccExports = dtb__706; f_DeclAcc_declAccOpacity = dtb__707; f_DeclAcc_declAccMacros = dtb__708 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccDecls = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__709; f_DeclAcc_declAccDecls = dtb__710; f_DeclAcc_declAccExports = dtb__711; f_DeclAcc_declAccOpacity = dtb__712; f_DeclAcc_declAccMacros = dtb__713 } -> dtb__710
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccExports = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__714; f_DeclAcc_declAccDecls = dtb__715; f_DeclAcc_declAccExports = dtb__716; f_DeclAcc_declAccOpacity = dtb__717; f_DeclAcc_declAccMacros = dtb__718 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccOpacity = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__719; f_DeclAcc_declAccDecls = dtb__720; f_DeclAcc_declAccExports = dtb__721; f_DeclAcc_declAccOpacity = dtb__722; f_DeclAcc_declAccMacros = dtb__723 } -> dtb__722
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declAccMacros = (fun (p : t_DeclAcc) -> (match p with
  | { f_DeclAcc_declAccFixities = dtb__724; f_DeclAcc_declAccDecls = dtb__725; f_DeclAcc_declAccExports = dtb__726; f_DeclAcc_declAccOpacity = dtb__727; f_DeclAcc_declAccMacros = dtb__728 } -> dtb__728
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedFixity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__729; f_ParsedDecl_parsedDecl = dtb__730; f_ParsedDecl_parsedExport = dtb__731; f_ParsedDecl_parsedOpacity = dtb__732; f_ParsedDecl_parsedMacro = dtb__733 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedDecl = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__734; f_ParsedDecl_parsedDecl = dtb__735; f_ParsedDecl_parsedExport = dtb__736; f_ParsedDecl_parsedOpacity = dtb__737; f_ParsedDecl_parsedMacro = dtb__738 } -> dtb__735
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedExport = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__739; f_ParsedDecl_parsedDecl = dtb__740; f_ParsedDecl_parsedExport = dtb__741; f_ParsedDecl_parsedOpacity = dtb__742; f_ParsedDecl_parsedMacro = dtb__743 } -> dtb__741
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedOpacity = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__744; f_ParsedDecl_parsedDecl = dtb__745; f_ParsedDecl_parsedExport = dtb__746; f_ParsedDecl_parsedOpacity = dtb__747; f_ParsedDecl_parsedMacro = dtb__748 } -> dtb__747
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Frontend/Parser.vuna"
let v_parsedMacro = (fun (p : t_ParsedDecl) -> (match p with
  | { f_ParsedDecl_parsedFixity = dtb__749; f_ParsedDecl_parsedDecl = dtb__750; f_ParsedDecl_parsedExport = dtb__751; f_ParsedDecl_parsedOpacity = dtb__752; f_ParsedDecl_parsedMacro = dtb__753 } -> dtb__753
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartId = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__754; f_DeclStart_declStartPos = dtb__755 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Frontend/Parser.vuna"
let v_declStartPos = (fun (p : t_DeclStart) -> (match p with
  | { f_DeclStart_declStartId = dtb__756; f_DeclStart_declStartPos = dtb__757 } -> dtb__757
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shModDecl = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__758; f_SourceHeader_shImports = dtb__759; f_SourceHeader_shReexports = dtb__760 } -> dtb__758
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shImports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__761; f_SourceHeader_shImports = dtb__762; f_SourceHeader_shReexports = dtb__763 } -> dtb__762
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Frontend/Parser.vuna"
let v_shReexports = (fun (p : t_SourceHeader) -> (match p with
  | { f_SourceHeader_shModDecl = dtb__764; f_SourceHeader_shImports = dtb__765; f_SourceHeader_shReexports = dtb__766 } -> dtb__766
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbOpen = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__767; f_DeclBlock_dbClauses = dtb__768; f_DeclBlock_dbFirst = dtb__769; f_DeclBlock_dbResume = dtb__770 } -> dtb__767
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbClauses = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__771; f_DeclBlock_dbClauses = dtb__772; f_DeclBlock_dbFirst = dtb__773; f_DeclBlock_dbResume = dtb__774 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbFirst = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__775; f_DeclBlock_dbClauses = dtb__776; f_DeclBlock_dbFirst = dtb__777; f_DeclBlock_dbResume = dtb__778 } -> dtb__777
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Frontend/Parser.vuna"
let v_dbResume = (fun (p : t_DeclBlock) -> (match p with
  | { f_DeclBlock_dbOpen = dtb__779; f_DeclBlock_dbClauses = dtb__780; f_DeclBlock_dbFirst = dtb__781; f_DeclBlock_dbResume = dtb__782 } -> dtb__782
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadName = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__783; f_ClassHead_classHeadParams = dtb__784; f_ClassHead_classHeadSupers = dtb__785 } -> dtb__783
  | _ -> failwith "DT: impossible branch"
))

# 1077 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadParams = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__786; f_ClassHead_classHeadParams = dtb__787; f_ClassHead_classHeadSupers = dtb__788 } -> dtb__787
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Frontend/Parser.vuna"
let v_classHeadSupers = (fun (p : t_ClassHead) -> (match p with
  | { f_ClassHead_classHeadName = dtb__789; f_ClassHead_classHeadParams = dtb__790; f_ClassHead_classHeadSupers = dtb__791 } -> dtb__791
  | _ -> failwith "DT: impossible branch"
))
