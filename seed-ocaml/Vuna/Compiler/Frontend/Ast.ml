open Vuna_runtime
type t_NodeRef = { f_NodeRef_nodeRefId : int; f_NodeRef_nodeRefSpan : Base_dLoc.t_Span }
and t_Field = { f_Field_fieldName : string; f_Field_fieldType : t_Expr; f_Field_fieldRef : t_NodeRef }
and t_ClassMethod = { f_ClassMethod_classMethodName : string; f_ClassMethod_classMethodType : t_Expr; f_ClassMethod_classMethodRef : t_NodeRef }
and t_ClassParam = { f_ClassParam_classParamName : string; f_ClassParam_classParamKind : t_Expr B_dData_dMaybe.t_Maybe }
and t_Pat = C_Pat_PVar of (string) * (t_NodeRef) | C_Pat_PAs of (string) * (t_Pat) * (t_NodeRef) | C_Pat_PWild of (t_NodeRef) | C_Pat_PCon of (string) * (t_Pat B_dData_dList.t_List) * (t_NodeRef) | C_Pat_PInt of (int) * (t_NodeRef) | C_Pat_PStr of (string) * (t_NodeRef) | C_Pat_PRecord of (string) * ((string, t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_NodeRef)
and t_InterpPart = C_InterpPart_IPText of (string) | C_InterpPart_IPHole of (t_Expr)
and t_Qty = C_Qty_Q0 | C_Qty_Q1
and t_DataKind = C_DataKind_DataPlain | C_DataKind_DataNewtype
and t_DataStyle = C_DataStyle_DataFull | C_DataStyle_DataCompact
and t_LocalClause = { f_LocalClause_lcPats : t_Pat B_dData_dList.t_List; f_LocalClause_lcBody : t_Expr; f_LocalClause_lcRef : t_NodeRef; f_LocalClause_lcHead : t_NodeRef }
and t_Alt = { f_Alt_altPat : t_Pat; f_Alt_altBody : t_Expr; f_Alt_altRef : t_NodeRef }
and t_BindingSig = { f_BindingSig_sigCtx : t_Expr B_dData_dList.t_List; f_BindingSig_sigType : t_Expr; f_BindingSig_sigRef : t_NodeRef }
and t_BindingValue = C_BindingValue_BVal of (t_Expr) | C_BindingValue_BClauses of (t_LocalClause B_dData_dList.t_List)
and t_Binding = { f_Binding_bindPat : t_Pat; f_Binding_bindValue : t_BindingValue; f_Binding_bindSig : t_BindingSig B_dData_dMaybe.t_Maybe; f_Binding_bindRef : t_NodeRef }
and t_Expr = C_Expr_EVar of (string) * (t_NodeRef) | C_Expr_EInt of (int) * (t_NodeRef) | C_Expr_EStr of (string) * (t_NodeRef) | C_Expr_ELam of ((string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_Expr) * (t_NodeRef) | C_Expr_EApp of (t_Expr) * (t_Expr B_dData_dList.t_List) * (t_NodeRef) | C_Expr_EPi of (string) * (bool) * (t_Qty B_dData_dMaybe.t_Maybe) * (t_Expr) * (t_Expr) * (t_NodeRef) | C_Expr_ELet of (t_Binding B_dData_dList.t_List) * (t_Expr) * (bool) * (t_NodeRef) | C_Expr_ECase of (t_Expr) * (t_Alt B_dData_dList.t_List) * (t_NodeRef) | C_Expr_EIf of (t_Expr) * (t_Expr) * (t_Expr) * (t_NodeRef) | C_Expr_EField of (t_Expr) * (string) * (t_NodeRef) | C_Expr_ERecord of (string) * ((string, t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_NodeRef) | C_Expr_ERecUpdate of (t_Expr) * ((string, t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_NodeRef) | C_Expr_EDo of (t_DoStmt B_dData_dList.t_List) * (t_NodeRef) | C_Expr_EInterp of (t_InterpPart B_dData_dList.t_List) * (t_NodeRef) | C_Expr_EFloat of (string) * (t_NodeRef)
and t_FixityDecl = { f_FixityDecl_fixityOp : string; f_FixityDecl_fixityLevel : int; f_FixityDecl_fixityAssoc : int; f_FixityDecl_fixityRef : t_NodeRef }
and t_MacroDecl = { f_MacroDecl_macroName : string; f_MacroDecl_macroParams : string B_dData_dList.t_List; f_MacroDecl_macroBody : t_Expr; f_MacroDecl_macroRef : t_NodeRef }
and t_DoStmt = C_DoStmt_DBind of (t_Pat) * (t_Expr) * (t_NodeRef) | C_DoStmt_DExpr of (t_Expr) * (t_NodeRef) | C_DoStmt_DLet of (t_Binding B_dData_dList.t_List) * (t_NodeRef)
and t_Ctor = { f_Ctor_ctorName : string; f_Ctor_ctorType : t_Expr; f_Ctor_ctorArity : int; f_Ctor_ctorRef : t_NodeRef }
and t_Decl = C_Decl_DData of (string) * (string B_dData_dList.t_List) * (t_Expr) * (t_Ctor B_dData_dList.t_List) * (string B_dData_dList.t_List) * (bool) * (t_DataKind) * (t_DataStyle) * (bool) * (t_NodeRef) | C_Decl_DAxiom of (string) * (t_Expr) * (t_NodeRef) | C_Decl_DExtern of (string) * (string) * (t_Expr) * (t_NodeRef) | C_Decl_DSig of (string) * (t_Expr B_dData_dList.t_List) * (t_Expr) * (t_NodeRef) | C_Decl_DFun of (string) * (t_Pat B_dData_dList.t_List) * (t_Expr) * (t_NodeRef) | C_Decl_DRecord of (string) * (string B_dData_dList.t_List) * (t_Field B_dData_dList.t_List) * (string B_dData_dList.t_List) * (bool) * (bool) * (t_NodeRef) | C_Decl_DClass of (string) * (t_ClassParam B_dData_dList.t_List) * (t_Expr B_dData_dList.t_List) * (t_ClassMethod B_dData_dList.t_List) * (t_NodeRef) | C_Decl_DInstance of (t_Expr B_dData_dList.t_List) * (t_Expr) * (t_Decl B_dData_dList.t_List) * (t_NodeRef)
and t_ExportItem = C_ExportItem_XBare of (string) * (t_NodeRef) | C_ExportItem_XTypeAll of (string) * (t_NodeRef) | C_ExportItem_XTypeSome of (string) * (string B_dData_dList.t_List) * (t_NodeRef) | C_ExportItem_XModule of (string) * (t_NodeRef) | C_ExportItem_XNamespace of (string) * (string B_dData_dMaybe.t_Maybe) * (t_NodeRef)
and t_ExportMembers = C_ExportMembers_EMNone | C_ExportMembers_EMAll | C_ExportMembers_EMOnly of (string B_dData_dList.t_List)
and t_ExportSpec = C_ExportSpec_ESValue of (string) * (Base_dLoc.t_Span) | C_ExportSpec_ESType of (string) * (t_ExportMembers) * (Base_dLoc.t_Span)
and t_Opacity = C_Opacity_OpacityOpaque | C_Opacity_OpacityTransparent | C_Opacity_OpacityAbstract
and t_OpacitySpec = { f_OpacitySpec_opacityName : string; f_OpacitySpec_opacityKind : t_Opacity; f_OpacitySpec_opacitySpan : Base_dLoc.t_Span }
and t_ModDecl = { f_ModDecl_modDeclName : string; f_ModDecl_modDeclHasExportList : bool; f_ModDecl_modDeclExportItems : t_ExportItem B_dData_dList.t_List; f_ModDecl_modDeclExports : t_ExportSpec B_dData_dList.t_List; f_ModDecl_modDeclReexports : t_ExportItem B_dData_dList.t_List; f_ModDecl_modDeclOpacity : t_OpacitySpec B_dData_dList.t_List; f_ModDecl_modDeclRef : t_NodeRef }
and t_SourceFile = { f_SourceFile_sourceFileModDecl : t_ModDecl B_dData_dMaybe.t_Maybe; f_SourceFile_sourceFileImports : t_Import B_dData_dList.t_List; f_SourceFile_sourceFileFixities : t_FixityDecl B_dData_dList.t_List; f_SourceFile_sourceFileMacros : t_MacroDecl B_dData_dList.t_List; f_SourceFile_sourceFileDecls : t_Decl B_dData_dList.t_List; f_SourceFile_sourceFileExports : t_ExportSpec B_dData_dList.t_List; f_SourceFile_sourceFileReexports : t_ExportItem B_dData_dList.t_List; f_SourceFile_sourceFileOpacity : t_OpacitySpec B_dData_dList.t_List }
and t_Import = { f_Import_importName : string; f_Import_importIsQualified : bool; f_Import_importAlias : string B_dData_dMaybe.t_Maybe; f_Import_importRef : t_NodeRef }

# 21 "Vuna/Compiler/Frontend/Ast.vuna"
let v_noNodeRef = { f_NodeRef_nodeRefId = (0 - 1); f_NodeRef_nodeRefSpan = Base_dLoc.v_spanEmpty }

# 25 "Vuna/Compiler/Frontend/Ast.vuna"
let v_detachedNodeRef = (fun (sp : Base_dLoc.t_Span) -> { f_NodeRef_nodeRefId = (0 - 1); f_NodeRef_nodeRefSpan = sp })

# 37 "Vuna/Compiler/Frontend/Ast.vuna"
let v_synthNodeIdBase = 1099511627776

# 45 "Vuna/Compiler/Frontend/Ast.vuna"
let v_synthRefAt = (fun (sp : Base_dLoc.t_Span) -> { f_NodeRef_nodeRefId = (v_synthNodeIdBase + (Base_dLoc.v_spanStartOffset sp)); f_NodeRef_nodeRefSpan = sp })

# 96 "Vuna/Compiler/Frontend/Ast.vuna"
let v_qtyIsZero = (fun (mc0 : t_Qty) -> (match mc0 with
  | C_Qty_Q1 -> false
  | C_Qty_Q0 -> true
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Frontend/Ast.vuna"
let v_dataKindWord = (fun (mc0 : t_DataKind) -> (match mc0 with
  | C_DataKind_DataPlain -> "data"
  | C_DataKind_DataNewtype -> "newtype"
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportSpecName = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__0, dtb__1, dtb__2) -> dtb__0
  | C_ExportSpec_ESValue (dtb__3, dtb__4) -> dtb__3
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportSpecSpan = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__5, dtb__6, dtb__7) -> dtb__7
  | C_ExportSpec_ESValue (dtb__8, dtb__9) -> dtb__9
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpecName = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__10; f_OpacitySpec_opacityKind = dtb__11; f_OpacitySpec_opacitySpan = dtb__12 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpecSpan = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__13; f_OpacitySpec_opacityKind = dtb__14; f_OpacitySpec_opacitySpan = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withPatRef = (fun (mc0 : t_NodeRef) (mc1 : t_Pat) -> (match mc1 with
  | C_Pat_PRecord (dtb__16, dtb__17, dtb__18) -> (C_Pat_PRecord (dtb__16, dtb__17, mc0))
  | C_Pat_PStr (dtb__19, dtb__20) -> (C_Pat_PStr (dtb__19, mc0))
  | C_Pat_PInt (dtb__21, dtb__22) -> (C_Pat_PInt (dtb__21, mc0))
  | C_Pat_PCon (dtb__23, dtb__24, dtb__25) -> (C_Pat_PCon (dtb__23, dtb__24, mc0))
  | C_Pat_PWild (dtb__26) -> (C_Pat_PWild (mc0))
  | C_Pat_PAs (dtb__27, dtb__28, dtb__29) -> (C_Pat_PAs (dtb__27, dtb__28, mc0))
  | C_Pat_PVar (dtb__30, dtb__31) -> (C_Pat_PVar (dtb__30, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Frontend/Ast.vuna"
let v_patRef = (fun (mc0 : t_Pat) -> (match mc0 with
  | C_Pat_PRecord (dtb__32, dtb__33, dtb__34) -> dtb__34
  | C_Pat_PStr (dtb__35, dtb__36) -> dtb__36
  | C_Pat_PInt (dtb__37, dtb__38) -> dtb__38
  | C_Pat_PCon (dtb__39, dtb__40, dtb__41) -> dtb__41
  | C_Pat_PWild (dtb__42) -> dtb__42
  | C_Pat_PAs (dtb__43, dtb__44, dtb__45) -> dtb__45
  | C_Pat_PVar (dtb__46, dtb__47) -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_fieldPatOf = (fun (mc0 : string) (mc1 : (string, t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (if (dtb__50 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__51)) else ((v_fieldPatOf mc0) dtb__49))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_patSubsumes = (fun (mc0 : t_Pat) (mc1 : t_Pat) -> (match mc0 with
  | C_Pat_PRecord (dtb__52, dtb__53, dtb__54) -> (match mc1 with
  | C_Pat_PRecord (dtb__55, dtb__56, dtb__57) -> (if (dtb__52 = dtb__55) then ((v_subsumePatFields dtb__53) dtb__56) else false)
  | C_Pat_PAs (dtb__58, dtb__59, dtb__60) -> ((v_patSubsumes mc0) dtb__59)
  | _ -> false
)
  | C_Pat_PStr (dtb__61, dtb__62) -> (match mc1 with
  | C_Pat_PStr (dtb__63, dtb__64) -> (dtb__61 = dtb__63)
  | C_Pat_PAs (dtb__65, dtb__66, dtb__67) -> ((v_patSubsumes mc0) dtb__66)
  | _ -> false
)
  | C_Pat_PInt (dtb__68, dtb__69) -> (match mc1 with
  | C_Pat_PInt (dtb__70, dtb__71) -> (dtb__68 = dtb__70)
  | C_Pat_PAs (dtb__72, dtb__73, dtb__74) -> ((v_patSubsumes mc0) dtb__73)
  | _ -> false
)
  | C_Pat_PCon (dtb__75, dtb__76, dtb__77) -> (match mc1 with
  | C_Pat_PCon (dtb__78, dtb__79, dtb__80) -> (if (dtb__75 = dtb__78) then ((v_subsumePatList dtb__76) dtb__79) else false)
  | C_Pat_PAs (dtb__81, dtb__82, dtb__83) -> ((v_patSubsumes mc0) dtb__82)
  | _ -> false
)
  | C_Pat_PAs (dtb__84, dtb__85, dtb__86) -> ((v_patSubsumes dtb__85) mc1)
  | C_Pat_PWild (dtb__87) -> true
  | C_Pat_PVar (dtb__88, dtb__89) -> true
  | _ -> failwith "DT: impossible branch"
))
# 377 "Vuna/Compiler/Frontend/Ast.vuna"
and v_subsumePatList = (fun (mc0 : t_Pat B_dData_dList.t_List) (mc1 : t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((v_patSubsumes dtb__90) dtb__92) then ((v_subsumePatList dtb__91) dtb__93) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
# 383 "Vuna/Compiler/Frontend/Ast.vuna"
and v_subsumePatFields = (fun (mc0 : (string, t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 } -> (match ((v_fieldPatOf dtb__96) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (if ((v_patSubsumes dtb__97) dtb__98) then ((v_subsumePatFields dtb__95) mc1) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_subsumePatFields dtb__95) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Compiler/Frontend/Ast.vuna"
let v_clauseSubsumedBy = (fun (ps : t_Pat B_dData_dList.t_List) (qs : t_Pat B_dData_dList.t_List) -> ((v_subsumePatList ps) qs))

# 412 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withExprRef = (fun (mc0 : t_NodeRef) (mc1 : t_Expr) -> (match mc1 with
  | C_Expr_EInterp (dtb__99, dtb__100) -> (C_Expr_EInterp (dtb__99, mc0))
  | C_Expr_EDo (dtb__101, dtb__102) -> (C_Expr_EDo (dtb__101, mc0))
  | C_Expr_ERecUpdate (dtb__103, dtb__104, dtb__105) -> (C_Expr_ERecUpdate (dtb__103, dtb__104, mc0))
  | C_Expr_ERecord (dtb__106, dtb__107, dtb__108) -> (C_Expr_ERecord (dtb__106, dtb__107, mc0))
  | C_Expr_EField (dtb__109, dtb__110, dtb__111) -> (C_Expr_EField (dtb__109, dtb__110, mc0))
  | C_Expr_EIf (dtb__112, dtb__113, dtb__114, dtb__115) -> (C_Expr_EIf (dtb__112, dtb__113, dtb__114, mc0))
  | C_Expr_ECase (dtb__116, dtb__117, dtb__118) -> (C_Expr_ECase (dtb__116, dtb__117, mc0))
  | C_Expr_ELet (dtb__119, dtb__120, dtb__121, dtb__122) -> (C_Expr_ELet (dtb__119, dtb__120, dtb__121, mc0))
  | C_Expr_EPi (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> (C_Expr_EPi (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, mc0))
  | C_Expr_EApp (dtb__129, dtb__130, dtb__131) -> (C_Expr_EApp (dtb__129, dtb__130, mc0))
  | C_Expr_ELam (dtb__132, dtb__133, dtb__134) -> (C_Expr_ELam (dtb__132, dtb__133, mc0))
  | C_Expr_EFloat (dtb__135, dtb__136) -> (C_Expr_EFloat (dtb__135, mc0))
  | C_Expr_EStr (dtb__137, dtb__138) -> (C_Expr_EStr (dtb__137, mc0))
  | C_Expr_EInt (dtb__139, dtb__140) -> (C_Expr_EInt (dtb__139, mc0))
  | C_Expr_EVar (dtb__141, dtb__142) -> (C_Expr_EVar (dtb__141, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exprRef = (fun (mc0 : t_Expr) -> (match mc0 with
  | C_Expr_EInterp (dtb__143, dtb__144) -> dtb__144
  | C_Expr_EDo (dtb__145, dtb__146) -> dtb__146
  | C_Expr_ERecUpdate (dtb__147, dtb__148, dtb__149) -> dtb__149
  | C_Expr_ERecord (dtb__150, dtb__151, dtb__152) -> dtb__152
  | C_Expr_EField (dtb__153, dtb__154, dtb__155) -> dtb__155
  | C_Expr_EIf (dtb__156, dtb__157, dtb__158, dtb__159) -> dtb__159
  | C_Expr_ECase (dtb__160, dtb__161, dtb__162) -> dtb__162
  | C_Expr_ELet (dtb__163, dtb__164, dtb__165, dtb__166) -> dtb__166
  | C_Expr_EPi (dtb__167, dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> dtb__172
  | C_Expr_EApp (dtb__173, dtb__174, dtb__175) -> dtb__175
  | C_Expr_ELam (dtb__176, dtb__177, dtb__178) -> dtb__178
  | C_Expr_EFloat (dtb__179, dtb__180) -> dtb__180
  | C_Expr_EStr (dtb__181, dtb__182) -> dtb__182
  | C_Expr_EInt (dtb__183, dtb__184) -> dtb__184
  | C_Expr_EVar (dtb__185, dtb__186) -> dtb__186
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Frontend/Ast.vuna"
let v_doStmtRef = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__187, dtb__188) -> dtb__188
  | C_DoStmt_DExpr (dtb__189, dtb__190) -> dtb__190
  | C_DoStmt_DBind (dtb__191, dtb__192, dtb__193) -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declRef = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__194, dtb__195, dtb__196, dtb__197) -> dtb__197
  | C_Decl_DClass (dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> dtb__202
  | C_Decl_DRecord (dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208, dtb__209) -> dtb__209
  | C_Decl_DFun (dtb__210, dtb__211, dtb__212, dtb__213) -> dtb__213
  | C_Decl_DSig (dtb__214, dtb__215, dtb__216, dtb__217) -> dtb__217
  | C_Decl_DExtern (dtb__218, dtb__219, dtb__220, dtb__221) -> dtb__221
  | C_Decl_DAxiom (dtb__222, dtb__223, dtb__224) -> dtb__224
  | C_Decl_DData (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232, dtb__233, dtb__234) -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportItemRef = (fun (mc0 : t_ExportItem) -> (match mc0 with
  | C_ExportItem_XNamespace (dtb__235, dtb__236, dtb__237) -> dtb__237
  | C_ExportItem_XModule (dtb__238, dtb__239) -> dtb__239
  | C_ExportItem_XTypeSome (dtb__240, dtb__241, dtb__242) -> dtb__242
  | C_ExportItem_XTypeAll (dtb__243, dtb__244) -> dtb__244
  | C_ExportItem_XBare (dtb__245, dtb__246) -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withExportItemRef = (fun (mc0 : t_NodeRef) (mc1 : t_ExportItem) -> (match mc1 with
  | C_ExportItem_XNamespace (dtb__247, dtb__248, dtb__249) -> (C_ExportItem_XNamespace (dtb__247, dtb__248, mc0))
  | C_ExportItem_XModule (dtb__250, dtb__251) -> (C_ExportItem_XModule (dtb__250, mc0))
  | C_ExportItem_XTypeSome (dtb__252, dtb__253, dtb__254) -> (C_ExportItem_XTypeSome (dtb__252, dtb__253, mc0))
  | C_ExportItem_XTypeAll (dtb__255, dtb__256) -> (C_ExportItem_XTypeAll (dtb__255, mc0))
  | C_ExportItem_XBare (dtb__257, dtb__258) -> (C_ExportItem_XBare (dtb__257, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Frontend/Ast.vuna"
let[@tail_mod_cons] rec v_collectClauses = (fun (mc0 : t_Decl B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (match dtb__259 with
  | C_Decl_DFun (dtb__261, dtb__262, dtb__263, dtb__264) -> (if (dtb__261 = mc1) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 }, ((v_collectClauses dtb__260) mc1))) else ((v_collectClauses dtb__260) mc1))
  | _ -> ((v_collectClauses dtb__260) mc1)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Frontend/Ast.vuna"
let v_clausesFor = (fun (decls : t_Decl B_dData_dList.t_List) (name : string) -> ((v_collectClauses decls) name))

# 512 "Vuna/Compiler/Frontend/Ast.vuna"
let v_funArity = (fun (name : string) (decls : t_Decl B_dData_dList.t_List) -> (let nd_uscrut2 = ((v_clausesFor decls) name) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (match dtb__265 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__267)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 521 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorShortName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 527 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorDisplayName = (fun (name : string) -> (let nd_uscrut1 = (Base_dLoc.v_splitLastDot (Base_dLoc.v_splitOnDot name)) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__270 } -> (match dtb__269 with
  | B_dData_dList.C_List_Nil -> dtb__270
  | _ -> (match (B_dData_dList.v_reverse dtb__269) with
  | B_dData_dList.C_List_Nil -> dtb__270
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> (String.concat "" [dtb__271; "."; dtb__270])
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 536 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_typeArity = (fun (mc0 : t_Expr) -> (match mc0 with
  | C_Expr_EApp (dtb__273, dtb__274, dtb__275) -> (match dtb__273 with
  | C_Expr_EVar (dtb__276, dtb__277) -> (if (dtb__276 = "->") then (match dtb__274 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match dtb__279 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (match dtb__281 with
  | B_dData_dList.C_List_Nil -> (1 + (v_typeArity dtb__280))
  | _ -> 0
)
  | _ -> 0
)
  | _ -> 0
) else 0)
  | _ -> 0
)
  | _ -> 0
))

# 604 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declTypeNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__282, dtb__283, dtb__284, dtb__285) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__286, dtb__287, dtb__288, dtb__289) -> B_dData_dList.C_List_Nil
  | C_Decl_DExtern (dtb__290, dtb__291, dtb__292, dtb__293) -> B_dData_dList.C_List_Nil
  | C_Decl_DAxiom (dtb__294, dtb__295, dtb__296) -> B_dData_dList.C_List_Nil
  | C_Decl_DFun (dtb__297, dtb__298, dtb__299, dtb__300) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__301, dtb__302, dtb__303, dtb__304, dtb__305) -> (B_dData_dList.C_List__x58__x58_ (dtb__301, B_dData_dList.C_List_Nil))
  | C_Decl_DRecord (dtb__306, dtb__307, dtb__308, dtb__309, dtb__310, dtb__311, dtb__312) -> (B_dData_dList.C_List__x58__x58_ (dtb__306, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__313, dtb__314, dtb__315, dtb__316, dtb__317, dtb__318, dtb__319, dtb__320, dtb__321, dtb__322) -> (B_dData_dList.C_List__x58__x58_ (dtb__313, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Frontend/Ast.vuna"
let v_typeNamesOf = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_declTypeNames) decls))

# 617 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declDerivings = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__323, dtb__324, dtb__325, dtb__326) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__327, dtb__328, dtb__329, dtb__330, dtb__331) -> B_dData_dList.C_List_Nil
  | C_Decl_DFun (dtb__332, dtb__333, dtb__334, dtb__335) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__336, dtb__337, dtb__338, dtb__339) -> B_dData_dList.C_List_Nil
  | C_Decl_DExtern (dtb__340, dtb__341, dtb__342, dtb__343) -> B_dData_dList.C_List_Nil
  | C_Decl_DAxiom (dtb__344, dtb__345, dtb__346) -> B_dData_dList.C_List_Nil
  | C_Decl_DRecord (dtb__347, dtb__348, dtb__349, dtb__350, dtb__351, dtb__352, dtb__353) -> dtb__350
  | C_Decl_DData (dtb__354, dtb__355, dtb__356, dtb__357, dtb__358, dtb__359, dtb__360, dtb__361, dtb__362, dtb__363) -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 16 "Vuna/Compiler/Frontend/Ast.vuna"
let v_nodeRefId = (fun (p : t_NodeRef) -> (match p with
  | { f_NodeRef_nodeRefId = dtb__364; f_NodeRef_nodeRefSpan = dtb__365 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Frontend/Ast.vuna"
let v_isSynthNodeRef = (fun (r : t_NodeRef) -> ((v_nodeRefId r) >= v_synthNodeIdBase))

# 17 "Vuna/Compiler/Frontend/Ast.vuna"
let v_nodeRefSpan = (fun (p : t_NodeRef) -> (match p with
  | { f_NodeRef_nodeRefId = dtb__366; f_NodeRef_nodeRefSpan = dtb__367 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Ast.vuna"
let v_synthNodeRef = (fun (r : t_NodeRef) -> (v_synthRefAt (v_nodeRefSpan r)))

# 58 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fieldSpan = (fun (f : t_Field) -> (v_nodeRefSpan (f).f_Field_fieldRef))

# 68 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodSpan = (fun (m : t_ClassMethod) -> (v_nodeRefSpan (m).f_ClassMethod_classMethodRef))

# 196 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixitySpan = (fun (d : t_FixityDecl) -> (v_nodeRefSpan (d).f_FixityDecl_fixityRef))

# 210 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroDeclSpan = (fun (d : t_MacroDecl) -> (v_nodeRefSpan (d).f_MacroDecl_macroRef))

# 226 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorSpan = (fun (c : t_Ctor) -> (v_nodeRefSpan (c).f_Ctor_ctorRef))

# 309 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclSpan = (fun (m : t_ModDecl) -> (v_nodeRefSpan (m).f_ModDecl_modDeclRef))

# 325 "Vuna/Compiler/Frontend/Ast.vuna"
let v_patSpan = (fun (mc0 : t_Pat) -> (match mc0 with
  | C_Pat_PRecord (dtb__368, dtb__369, dtb__370) -> (v_nodeRefSpan dtb__370)
  | C_Pat_PStr (dtb__371, dtb__372) -> (v_nodeRefSpan dtb__372)
  | C_Pat_PInt (dtb__373, dtb__374) -> (v_nodeRefSpan dtb__374)
  | C_Pat_PCon (dtb__375, dtb__376, dtb__377) -> (v_nodeRefSpan dtb__377)
  | C_Pat_PWild (dtb__378) -> (v_nodeRefSpan dtb__378)
  | C_Pat_PAs (dtb__379, dtb__380, dtb__381) -> (v_nodeRefSpan dtb__381)
  | C_Pat_PVar (dtb__382, dtb__383) -> (v_nodeRefSpan dtb__383)
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withPatId = (fun (nid : int) (p : t_Pat) -> ((v_withPatRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_patRef p)) }) p))

# 400 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exprSpan = (fun (e : t_Expr) -> (v_nodeRefSpan (v_exprRef e)))

# 408 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withExprId = (fun (nid : int) (e : t_Expr) -> ((v_withExprRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_exprRef e)) }) e))

# 447 "Vuna/Compiler/Frontend/Ast.vuna"
let v_doStmtSpan = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__384, dtb__385) -> (v_nodeRefSpan dtb__385)
  | C_DoStmt_DExpr (dtb__386, dtb__387) -> (v_nodeRefSpan dtb__387)
  | C_DoStmt_DBind (dtb__388, dtb__389, dtb__390) -> (v_nodeRefSpan dtb__390)
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declSpan = (fun (d : t_Decl) -> (v_nodeRefSpan (v_declRef d)))

# 478 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importSpan = (fun (i : t_Import) -> (v_nodeRefSpan (i).f_Import_importRef))

# 498 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportItemSpan = (fun (item : t_ExportItem) -> (v_nodeRefSpan (v_exportItemRef item)))

# 53 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fieldName = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__391; f_Field_fieldType = dtb__392; f_Field_fieldRef = dtb__393 } -> dtb__391
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fieldType = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__394; f_Field_fieldType = dtb__395; f_Field_fieldRef = dtb__396 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fieldRef = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__397; f_Field_fieldType = dtb__398; f_Field_fieldRef = dtb__399 } -> dtb__399
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodName = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__400; f_ClassMethod_classMethodType = dtb__401; f_ClassMethod_classMethodRef = dtb__402 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodType = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__403; f_ClassMethod_classMethodType = dtb__404; f_ClassMethod_classMethodRef = dtb__405 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodRef = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__406; f_ClassMethod_classMethodType = dtb__407; f_ClassMethod_classMethodRef = dtb__408 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classParamName = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__409; f_ClassParam_classParamKind = dtb__410 } -> dtb__409
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classParamKind = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__411; f_ClassParam_classParamKind = dtb__412 } -> dtb__412
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcPats = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__413; f_LocalClause_lcBody = dtb__414; f_LocalClause_lcRef = dtb__415; f_LocalClause_lcHead = dtb__416 } -> dtb__413
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcBody = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__417; f_LocalClause_lcBody = dtb__418; f_LocalClause_lcRef = dtb__419; f_LocalClause_lcHead = dtb__420 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcRef = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__421; f_LocalClause_lcBody = dtb__422; f_LocalClause_lcRef = dtb__423; f_LocalClause_lcHead = dtb__424 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcHead = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__425; f_LocalClause_lcBody = dtb__426; f_LocalClause_lcRef = dtb__427; f_LocalClause_lcHead = dtb__428 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altPat = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__429; f_Alt_altBody = dtb__430; f_Alt_altRef = dtb__431 } -> dtb__429
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altBody = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__432; f_Alt_altBody = dtb__433; f_Alt_altRef = dtb__434 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altRef = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__435; f_Alt_altBody = dtb__436; f_Alt_altRef = dtb__437 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigCtx = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__438; f_BindingSig_sigType = dtb__439; f_BindingSig_sigRef = dtb__440 } -> dtb__438
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigType = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__441; f_BindingSig_sigType = dtb__442; f_BindingSig_sigRef = dtb__443 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigRef = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__444; f_BindingSig_sigType = dtb__445; f_BindingSig_sigRef = dtb__446 } -> dtb__446
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindPat = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__447; f_Binding_bindValue = dtb__448; f_Binding_bindSig = dtb__449; f_Binding_bindRef = dtb__450 } -> dtb__447
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindValue = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__451; f_Binding_bindValue = dtb__452; f_Binding_bindSig = dtb__453; f_Binding_bindRef = dtb__454 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindSig = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__455; f_Binding_bindValue = dtb__456; f_Binding_bindSig = dtb__457; f_Binding_bindRef = dtb__458 } -> dtb__457
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindRef = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__459; f_Binding_bindValue = dtb__460; f_Binding_bindSig = dtb__461; f_Binding_bindRef = dtb__462 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityOp = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__463; f_FixityDecl_fixityLevel = dtb__464; f_FixityDecl_fixityAssoc = dtb__465; f_FixityDecl_fixityRef = dtb__466 } -> dtb__463
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityLevel = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__467; f_FixityDecl_fixityLevel = dtb__468; f_FixityDecl_fixityAssoc = dtb__469; f_FixityDecl_fixityRef = dtb__470 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityAssoc = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__471; f_FixityDecl_fixityLevel = dtb__472; f_FixityDecl_fixityAssoc = dtb__473; f_FixityDecl_fixityRef = dtb__474 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityRef = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__475; f_FixityDecl_fixityLevel = dtb__476; f_FixityDecl_fixityAssoc = dtb__477; f_FixityDecl_fixityRef = dtb__478 } -> dtb__478
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroName = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__479; f_MacroDecl_macroParams = dtb__480; f_MacroDecl_macroBody = dtb__481; f_MacroDecl_macroRef = dtb__482 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroParams = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__483; f_MacroDecl_macroParams = dtb__484; f_MacroDecl_macroBody = dtb__485; f_MacroDecl_macroRef = dtb__486 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroBody = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__487; f_MacroDecl_macroParams = dtb__488; f_MacroDecl_macroBody = dtb__489; f_MacroDecl_macroRef = dtb__490 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroRef = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__491; f_MacroDecl_macroParams = dtb__492; f_MacroDecl_macroBody = dtb__493; f_MacroDecl_macroRef = dtb__494 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorName = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__495; f_Ctor_ctorType = dtb__496; f_Ctor_ctorArity = dtb__497; f_Ctor_ctorRef = dtb__498 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_lookupCtorArity = (fun (mc0 : string) (mc1 : t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__499, dtb__500) -> (if ((v_ctorName dtb__499) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((dtb__499).f_Ctor_ctorArity)) else ((v_lookupCtorArity mc0) dtb__500))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_declCtorArity = (fun (mc0 : string) (mc1 : t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__501, dtb__502) -> (match dtb__501 with
  | C_Decl_DData (dtb__503, dtb__504, dtb__505, dtb__506, dtb__507, dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> (match ((v_lookupCtorArity mc0) dtb__506) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__513) -> (B_dData_dMaybe.C_Maybe_Just (dtb__513))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_declCtorArity mc0) dtb__502)
  | _ -> failwith "DT: impossible branch"
)
  | C_Decl_DRecord (dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519, dtb__520) -> (if (mc0 = dtb__514) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__516))) else ((v_declCtorArity mc0) dtb__502))
  | C_Decl_DAxiom (dtb__521, dtb__522, dtb__523) -> ((v_declCtorArity dtb__521) dtb__502)
  | C_Decl_DExtern (dtb__524, dtb__525, dtb__526, dtb__527) -> ((v_declCtorArity dtb__524) dtb__502)
  | C_Decl_DSig (dtb__528, dtb__529, dtb__530, dtb__531) -> ((v_declCtorArity dtb__528) dtb__502)
  | C_Decl_DFun (dtb__532, dtb__533, dtb__534, dtb__535) -> ((v_declCtorArity dtb__532) dtb__502)
  | C_Decl_DClass (dtb__536, dtb__537, dtb__538, dtb__539, dtb__540) -> ((v_declCtorArity mc0) dtb__502)
  | C_Decl_DInstance (dtb__541, dtb__542, dtb__543, dtb__544) -> ((v_declCtorArity mc0) dtb__502)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 562 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__545, dtb__546, dtb__547, dtb__548) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__549, dtb__550, dtb__551, dtb__552, dtb__553) -> ((B_dData_dList.v_map v_classMethodName) dtb__552)
  | C_Decl_DRecord (dtb__554, dtb__555, dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> (B_dData_dList.C_List__x58__x58_ (dtb__554, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__561, dtb__562, dtb__563, dtb__564, dtb__565, dtb__566, dtb__567, dtb__568, dtb__569, dtb__570) -> ((B_dData_dList.v_map v_ctorName) dtb__564)
  | C_Decl_DSig (dtb__571, dtb__572, dtb__573, dtb__574) -> (B_dData_dList.C_List__x58__x58_ (dtb__571, B_dData_dList.C_List_Nil))
  | C_Decl_DExtern (dtb__575, dtb__576, dtb__577, dtb__578) -> (B_dData_dList.C_List__x58__x58_ (dtb__575, B_dData_dList.C_List_Nil))
  | C_Decl_DAxiom (dtb__579, dtb__580, dtb__581) -> (B_dData_dList.C_List__x58__x58_ (dtb__579, B_dData_dList.C_List_Nil))
  | C_Decl_DFun (dtb__582, dtb__583, dtb__584, dtb__585) -> (B_dData_dList.C_List__x58__x58_ (dtb__582, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Frontend/Ast.vuna"
let v_topNames = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_declNames) decls))

# 579 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declAllNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__586, dtb__587, dtb__588, dtb__589) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__590, dtb__591, dtb__592, dtb__593) -> (B_dData_dList.C_List__x58__x58_ (dtb__590, B_dData_dList.C_List_Nil))
  | C_Decl_DExtern (dtb__594, dtb__595, dtb__596, dtb__597) -> (B_dData_dList.C_List__x58__x58_ (dtb__594, B_dData_dList.C_List_Nil))
  | C_Decl_DAxiom (dtb__598, dtb__599, dtb__600) -> (B_dData_dList.C_List__x58__x58_ (dtb__598, B_dData_dList.C_List_Nil))
  | C_Decl_DFun (dtb__601, dtb__602, dtb__603, dtb__604) -> (B_dData_dList.C_List__x58__x58_ (dtb__601, B_dData_dList.C_List_Nil))
  | C_Decl_DClass (dtb__605, dtb__606, dtb__607, dtb__608, dtb__609) -> (B_dData_dList.C_List__x58__x58_ (dtb__605, ((B_dData_dList.v_map v_classMethodName) dtb__608)))
  | C_Decl_DRecord (dtb__610, dtb__611, dtb__612, dtb__613, dtb__614, dtb__615, dtb__616) -> (B_dData_dList.C_List__x58__x58_ (dtb__610, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__617, dtb__618, dtb__619, dtb__620, dtb__621, dtb__622, dtb__623, dtb__624, dtb__625, dtb__626) -> (B_dData_dList.C_List__x58__x58_ (dtb__617, ((B_dData_dList.v_map v_ctorName) dtb__620)))
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vuna/Compiler/Frontend/Ast.vuna"
let v__udeclCtors = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__627, dtb__628, dtb__629, dtb__630) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__631, dtb__632, dtb__633, dtb__634) -> B_dData_dList.C_List_Nil
  | C_Decl_DExtern (dtb__635, dtb__636, dtb__637, dtb__638) -> B_dData_dList.C_List_Nil
  | C_Decl_DAxiom (dtb__639, dtb__640, dtb__641) -> B_dData_dList.C_List_Nil
  | C_Decl_DFun (dtb__642, dtb__643, dtb__644, dtb__645) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__646, dtb__647, dtb__648, dtb__649, dtb__650) -> ((B_dData_dList.v_map v_classMethodName) dtb__649)
  | C_Decl_DRecord (dtb__651, dtb__652, dtb__653, dtb__654, dtb__655, dtb__656, dtb__657) -> (B_dData_dList.C_List__x58__x58_ (dtb__651, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__658, dtb__659, dtb__660, dtb__661, dtb__662, dtb__663, dtb__664, dtb__665, dtb__666, dtb__667) -> ((B_dData_dList.v_map v_ctorName) dtb__661)
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorsOf = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v__udeclCtors) decls))

# 221 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorType = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__668; f_Ctor_ctorType = dtb__669; f_Ctor_ctorArity = dtb__670; f_Ctor_ctorRef = dtb__671 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorArity = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__672; f_Ctor_ctorType = dtb__673; f_Ctor_ctorArity = dtb__674; f_Ctor_ctorRef = dtb__675 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorRef = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__676; f_Ctor_ctorType = dtb__677; f_Ctor_ctorArity = dtb__678; f_Ctor_ctorRef = dtb__679 } -> dtb__679
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacityName = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__680; f_OpacitySpec_opacityKind = dtb__681; f_OpacitySpec_opacitySpan = dtb__682 } -> dtb__680
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacityKind = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__683; f_OpacitySpec_opacityKind = dtb__684; f_OpacitySpec_opacitySpan = dtb__685 } -> dtb__684
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpan = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__686; f_OpacitySpec_opacityKind = dtb__687; f_OpacitySpec_opacitySpan = dtb__688 } -> dtb__688
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclName = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__689; f_ModDecl_modDeclHasExportList = dtb__690; f_ModDecl_modDeclExportItems = dtb__691; f_ModDecl_modDeclExports = dtb__692; f_ModDecl_modDeclReexports = dtb__693; f_ModDecl_modDeclOpacity = dtb__694; f_ModDecl_modDeclRef = dtb__695 } -> dtb__689
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclHasExportList = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__696; f_ModDecl_modDeclHasExportList = dtb__697; f_ModDecl_modDeclExportItems = dtb__698; f_ModDecl_modDeclExports = dtb__699; f_ModDecl_modDeclReexports = dtb__700; f_ModDecl_modDeclOpacity = dtb__701; f_ModDecl_modDeclRef = dtb__702 } -> dtb__697
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclExportItems = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__703; f_ModDecl_modDeclHasExportList = dtb__704; f_ModDecl_modDeclExportItems = dtb__705; f_ModDecl_modDeclExports = dtb__706; f_ModDecl_modDeclReexports = dtb__707; f_ModDecl_modDeclOpacity = dtb__708; f_ModDecl_modDeclRef = dtb__709 } -> dtb__705
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclExports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__710; f_ModDecl_modDeclHasExportList = dtb__711; f_ModDecl_modDeclExportItems = dtb__712; f_ModDecl_modDeclExports = dtb__713; f_ModDecl_modDeclReexports = dtb__714; f_ModDecl_modDeclOpacity = dtb__715; f_ModDecl_modDeclRef = dtb__716 } -> dtb__713
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclReexports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__717; f_ModDecl_modDeclHasExportList = dtb__718; f_ModDecl_modDeclExportItems = dtb__719; f_ModDecl_modDeclExports = dtb__720; f_ModDecl_modDeclReexports = dtb__721; f_ModDecl_modDeclOpacity = dtb__722; f_ModDecl_modDeclRef = dtb__723 } -> dtb__721
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclOpacity = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__724; f_ModDecl_modDeclHasExportList = dtb__725; f_ModDecl_modDeclExportItems = dtb__726; f_ModDecl_modDeclExports = dtb__727; f_ModDecl_modDeclReexports = dtb__728; f_ModDecl_modDeclOpacity = dtb__729; f_ModDecl_modDeclRef = dtb__730 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclRef = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__731; f_ModDecl_modDeclHasExportList = dtb__732; f_ModDecl_modDeclExportItems = dtb__733; f_ModDecl_modDeclExports = dtb__734; f_ModDecl_modDeclReexports = dtb__735; f_ModDecl_modDeclOpacity = dtb__736; f_ModDecl_modDeclRef = dtb__737 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileModDecl = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__738; f_SourceFile_sourceFileImports = dtb__739; f_SourceFile_sourceFileFixities = dtb__740; f_SourceFile_sourceFileMacros = dtb__741; f_SourceFile_sourceFileDecls = dtb__742; f_SourceFile_sourceFileExports = dtb__743; f_SourceFile_sourceFileReexports = dtb__744; f_SourceFile_sourceFileOpacity = dtb__745 } -> dtb__738
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileImports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__746; f_SourceFile_sourceFileImports = dtb__747; f_SourceFile_sourceFileFixities = dtb__748; f_SourceFile_sourceFileMacros = dtb__749; f_SourceFile_sourceFileDecls = dtb__750; f_SourceFile_sourceFileExports = dtb__751; f_SourceFile_sourceFileReexports = dtb__752; f_SourceFile_sourceFileOpacity = dtb__753 } -> dtb__747
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileFixities = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__754; f_SourceFile_sourceFileImports = dtb__755; f_SourceFile_sourceFileFixities = dtb__756; f_SourceFile_sourceFileMacros = dtb__757; f_SourceFile_sourceFileDecls = dtb__758; f_SourceFile_sourceFileExports = dtb__759; f_SourceFile_sourceFileReexports = dtb__760; f_SourceFile_sourceFileOpacity = dtb__761 } -> dtb__756
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileMacros = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__762; f_SourceFile_sourceFileImports = dtb__763; f_SourceFile_sourceFileFixities = dtb__764; f_SourceFile_sourceFileMacros = dtb__765; f_SourceFile_sourceFileDecls = dtb__766; f_SourceFile_sourceFileExports = dtb__767; f_SourceFile_sourceFileReexports = dtb__768; f_SourceFile_sourceFileOpacity = dtb__769 } -> dtb__765
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileDecls = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__770; f_SourceFile_sourceFileImports = dtb__771; f_SourceFile_sourceFileFixities = dtb__772; f_SourceFile_sourceFileMacros = dtb__773; f_SourceFile_sourceFileDecls = dtb__774; f_SourceFile_sourceFileExports = dtb__775; f_SourceFile_sourceFileReexports = dtb__776; f_SourceFile_sourceFileOpacity = dtb__777 } -> dtb__774
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileExports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__778; f_SourceFile_sourceFileImports = dtb__779; f_SourceFile_sourceFileFixities = dtb__780; f_SourceFile_sourceFileMacros = dtb__781; f_SourceFile_sourceFileDecls = dtb__782; f_SourceFile_sourceFileExports = dtb__783; f_SourceFile_sourceFileReexports = dtb__784; f_SourceFile_sourceFileOpacity = dtb__785 } -> dtb__783
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileReexports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__786; f_SourceFile_sourceFileImports = dtb__787; f_SourceFile_sourceFileFixities = dtb__788; f_SourceFile_sourceFileMacros = dtb__789; f_SourceFile_sourceFileDecls = dtb__790; f_SourceFile_sourceFileExports = dtb__791; f_SourceFile_sourceFileReexports = dtb__792; f_SourceFile_sourceFileOpacity = dtb__793 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileOpacity = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__794; f_SourceFile_sourceFileImports = dtb__795; f_SourceFile_sourceFileFixities = dtb__796; f_SourceFile_sourceFileMacros = dtb__797; f_SourceFile_sourceFileDecls = dtb__798; f_SourceFile_sourceFileExports = dtb__799; f_SourceFile_sourceFileReexports = dtb__800; f_SourceFile_sourceFileOpacity = dtb__801 } -> dtb__801
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importName = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__802; f_Import_importIsQualified = dtb__803; f_Import_importAlias = dtb__804; f_Import_importRef = dtb__805 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importIsQualified = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__806; f_Import_importIsQualified = dtb__807; f_Import_importAlias = dtb__808; f_Import_importRef = dtb__809 } -> dtb__807
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importAlias = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__810; f_Import_importIsQualified = dtb__811; f_Import_importAlias = dtb__812; f_Import_importRef = dtb__813 } -> dtb__812
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importRef = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__814; f_Import_importIsQualified = dtb__815; f_Import_importAlias = dtb__816; f_Import_importRef = dtb__817 } -> dtb__817
  | _ -> failwith "DT: impossible branch"
))
