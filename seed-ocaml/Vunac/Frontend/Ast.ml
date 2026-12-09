open Vuna_runtime
type t_NodeRef = { f_NodeRef_nodeRefId : int; f_NodeRef_nodeRefSpan : Base_dLoc.t_Span }
and t_Field = { f_Field_fieldName : string; f_Field_fieldType : t_Expr; f_Field_fieldRef : t_NodeRef }
and t_ClassMethod = { f_ClassMethod_classMethodName : string; f_ClassMethod_classMethodCtx : t_Expr Core.t_List; f_ClassMethod_classMethodType : t_Expr; f_ClassMethod_classMethodRef : t_NodeRef }
and t_ClassParam = { f_ClassParam_classParamName : string; f_ClassParam_classParamKind : t_Expr B_dData_dMaybe.t_Maybe }
and t_Pat = C_Pat_PVar of (string) * (t_NodeRef) | C_Pat_PAs of (string) * (t_Pat) * (t_NodeRef) | C_Pat_PWild of (t_NodeRef) | C_Pat_PCon of (string) * (t_Pat Core.t_List) * (t_NodeRef) | C_Pat_PInt of (int) * (t_NodeRef) | C_Pat_PStr of (string) * (t_NodeRef) | C_Pat_PRecord of (string) * ((string, t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_NodeRef)
and t_InterpPart = C_InterpPart_IPText of (string) | C_InterpPart_IPHole of (t_Expr)
and t_Qty = C_Qty_Q0 | C_Qty_Q1 | C_Qty_QAtMost1
and t_DataKind = C_DataKind_DataPlain | C_DataKind_DataNewtype
and t_DataStyle = C_DataStyle_DataFull | C_DataStyle_DataCompact
and t_LocalClause = { f_LocalClause_lcPats : t_Pat Core.t_List; f_LocalClause_lcBody : t_Expr; f_LocalClause_lcRef : t_NodeRef; f_LocalClause_lcHead : t_NodeRef }
and t_Alt = { f_Alt_altPat : t_Pat; f_Alt_altBody : t_Expr; f_Alt_altRef : t_NodeRef }
and t_BindingSig = { f_BindingSig_sigCtx : t_Expr Core.t_List; f_BindingSig_sigType : t_Expr; f_BindingSig_sigRef : t_NodeRef }
and t_BindingValue = C_BindingValue_BVal of (t_Expr) | C_BindingValue_BClauses of (t_LocalClause Core.t_List)
and t_Binding = { f_Binding_bindPat : t_Pat; f_Binding_bindValue : t_BindingValue; f_Binding_bindSig : t_BindingSig B_dData_dMaybe.t_Maybe; f_Binding_bindRef : t_NodeRef }
and t_Expr = C_Expr_EVar of (string) * (t_NodeRef) | C_Expr_EInt of (int) * (t_NodeRef) | C_Expr_EStr of (string) * (t_NodeRef) | C_Expr_ELam of ((string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_Expr) * (t_NodeRef) | C_Expr_EApp of (t_Expr) * (t_Expr Core.t_List) * (t_NodeRef) | C_Expr_EPi of (string) * (bool) * (t_Qty B_dData_dMaybe.t_Maybe) * (t_Expr) * (t_Expr) * (t_NodeRef) | C_Expr_ELet of (t_Binding Core.t_List) * (t_Expr) * (bool) * (t_NodeRef) | C_Expr_ECase of (t_Expr) * (t_Alt Core.t_List) * (t_NodeRef) | C_Expr_EIf of (t_Expr) * (t_Expr) * (t_Expr) * (t_NodeRef) | C_Expr_EField of (t_Expr) * (string) * (t_NodeRef) | C_Expr_ERecord of (string) * ((string, t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_NodeRef) | C_Expr_ERecUpdate of (t_Expr) * ((string, t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_NodeRef) | C_Expr_EDo of (t_DoStmt Core.t_List) * (t_NodeRef) | C_Expr_EInterp of (t_InterpPart Core.t_List) * (t_NodeRef) | C_Expr_EFloat of (string) * (t_NodeRef)
and t_FixityDecl = { f_FixityDecl_fixityOp : string; f_FixityDecl_fixityLevel : int; f_FixityDecl_fixityAssoc : int; f_FixityDecl_fixityRef : t_NodeRef }
and t_MacroDecl = { f_MacroDecl_macroName : string; f_MacroDecl_macroParams : string Core.t_List; f_MacroDecl_macroBody : t_Expr; f_MacroDecl_macroRef : t_NodeRef }
and t_DoStmt = C_DoStmt_DBind of (t_Pat) * (t_Expr) * (t_NodeRef) | C_DoStmt_DExpr of (t_Expr) * (t_NodeRef) | C_DoStmt_DLet of (t_Binding Core.t_List) * (t_NodeRef)
and t_Ctor = { f_Ctor_ctorName : string; f_Ctor_ctorType : t_Expr; f_Ctor_ctorArity : int; f_Ctor_ctorRef : t_NodeRef }
and t_Decl = C_Decl_DData of (string) * (string Core.t_List) * (t_Expr) * (t_Ctor Core.t_List) * (string Core.t_List) * (bool) * (t_DataKind) * (t_DataStyle) * (bool) * (t_NodeRef) | C_Decl_DAxiom of (string) * (t_Expr) * (t_NodeRef) | C_Decl_DSig of (string) * (t_Expr Core.t_List) * (t_Expr) * (t_NodeRef) | C_Decl_DFun of (string) * (t_Pat Core.t_List) * (t_Expr) * (t_NodeRef) | C_Decl_DRecord of (string) * (string Core.t_List) * (t_Field Core.t_List) * (string Core.t_List) * (bool) * (bool) * (t_NodeRef) | C_Decl_DClass of (string) * (t_ClassParam Core.t_List) * (t_Expr Core.t_List) * (t_ClassMethod Core.t_List) * (t_NodeRef) | C_Decl_DInstance of (t_Expr Core.t_List) * (t_Expr) * (t_Decl Core.t_List) * (t_NodeRef)
and t_ExportItem = C_ExportItem_XBare of (string) * (t_NodeRef) | C_ExportItem_XTypeAll of (string) * (t_NodeRef) | C_ExportItem_XTypeSome of (string) * (string Core.t_List) * (t_NodeRef) | C_ExportItem_XModule of (string) * (t_NodeRef) | C_ExportItem_XNamespace of (string) * (string B_dData_dMaybe.t_Maybe) * (t_NodeRef)
and t_ExportMembers = C_ExportMembers_EMNone | C_ExportMembers_EMAll | C_ExportMembers_EMOnly of (string Core.t_List)
and t_ExportSpec = C_ExportSpec_ESValue of (string) * (Base_dLoc.t_Span) | C_ExportSpec_ESType of (string) * (t_ExportMembers) * (Base_dLoc.t_Span)
and t_Opacity = C_Opacity_OpacityOpaque | C_Opacity_OpacityTransparent | C_Opacity_OpacityAbstract
and t_OpacitySpec = { f_OpacitySpec_opacityName : string; f_OpacitySpec_opacityKind : t_Opacity; f_OpacitySpec_opacitySpan : Base_dLoc.t_Span }
and t_ModDecl = { f_ModDecl_modDeclName : string; f_ModDecl_modDeclHasExportList : bool; f_ModDecl_modDeclExportItems : t_ExportItem Core.t_List; f_ModDecl_modDeclExports : t_ExportSpec Core.t_List; f_ModDecl_modDeclReexports : t_ExportItem Core.t_List; f_ModDecl_modDeclOpacity : t_OpacitySpec Core.t_List; f_ModDecl_modDeclRef : t_NodeRef }
and t_SourceFile = { f_SourceFile_sourceFileModDecl : t_ModDecl B_dData_dMaybe.t_Maybe; f_SourceFile_sourceFileImports : t_Import Core.t_List; f_SourceFile_sourceFileFixities : t_FixityDecl Core.t_List; f_SourceFile_sourceFileMacros : t_MacroDecl Core.t_List; f_SourceFile_sourceFileDecls : t_Decl Core.t_List; f_SourceFile_sourceFileExports : t_ExportSpec Core.t_List; f_SourceFile_sourceFileReexports : t_ExportItem Core.t_List; f_SourceFile_sourceFileOpacity : t_OpacitySpec Core.t_List }
and t_Import = { f_Import_importName : string; f_Import_importIsQualified : bool; f_Import_importAlias : string B_dData_dMaybe.t_Maybe; f_Import_importRef : t_NodeRef }

# 22 "Vunac/Frontend/Ast.vuna"
let v_noNodeRef = { f_NodeRef_nodeRefId = (0 - 1); f_NodeRef_nodeRefSpan = Base_dLoc.v_spanEmpty }

# 26 "Vunac/Frontend/Ast.vuna"
let v_detachedNodeRef = (fun (sp : Base_dLoc.t_Span) -> { f_NodeRef_nodeRefId = (0 - 1); f_NodeRef_nodeRefSpan = sp })

# 38 "Vunac/Frontend/Ast.vuna"
let v_synthNodeIdBase = 1099511627776

# 46 "Vunac/Frontend/Ast.vuna"
let v_synthRefAt = (fun (sp : Base_dLoc.t_Span) -> { f_NodeRef_nodeRefId = (v_synthNodeIdBase + (Base_dLoc.v_spanStartOffset sp)); f_NodeRef_nodeRefSpan = sp })

# 100 "Vunac/Frontend/Ast.vuna"
let v_qtyIsZero = (fun (mc0 : t_Qty) -> (match mc0 with
  | C_Qty_QAtMost1 -> false
  | C_Qty_Q1 -> false
  | C_Qty_Q0 -> true
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vunac/Frontend/Ast.vuna"
let v_qtyIsAtMost1 = (fun (mc0 : t_Qty) -> (match mc0 with
  | C_Qty_Q1 -> false
  | C_Qty_Q0 -> false
  | C_Qty_QAtMost1 -> true
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vunac/Frontend/Ast.vuna"
let v_dataKindWord = (fun (mc0 : t_DataKind) -> (match mc0 with
  | C_DataKind_DataPlain -> "data"
  | C_DataKind_DataNewtype -> "newtype"
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vunac/Frontend/Ast.vuna"
let v_exportSpecName = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__0, dtb__1, dtb__2) -> dtb__0
  | C_ExportSpec_ESValue (dtb__3, dtb__4) -> dtb__3
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vunac/Frontend/Ast.vuna"
let v_exportSpecSpan = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__5, dtb__6, dtb__7) -> dtb__7
  | C_ExportSpec_ESValue (dtb__8, dtb__9) -> dtb__9
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vunac/Frontend/Ast.vuna"
let v_opacitySpecName = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__10; f_OpacitySpec_opacityKind = dtb__11; f_OpacitySpec_opacitySpan = dtb__12 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vunac/Frontend/Ast.vuna"
let v_opacitySpecSpan = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__13; f_OpacitySpec_opacityKind = dtb__14; f_OpacitySpec_opacitySpan = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vunac/Frontend/Ast.vuna"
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

# 360 "Vunac/Frontend/Ast.vuna"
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

# 400 "Vunac/Frontend/Ast.vuna"
let rec v_fieldPatOf = (fun (mc0 : string) (mc1 : (string, t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (if (dtb__50 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__51)) else ((v_fieldPatOf mc0) dtb__49))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vunac/Frontend/Ast.vuna"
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
# 387 "Vunac/Frontend/Ast.vuna"
and v_subsumePatList = (fun (mc0 : t_Pat Core.t_List) (mc1 : t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__90, dtb__91) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((v_patSubsumes dtb__90) dtb__92) then ((v_subsumePatList dtb__91) dtb__93) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
# 393 "Vunac/Frontend/Ast.vuna"
and v_subsumePatFields = (fun (mc0 : (string, t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 } -> (match ((v_fieldPatOf dtb__96) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (if ((v_patSubsumes dtb__97) dtb__98) then ((v_subsumePatFields dtb__95) mc1) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_subsumePatFields dtb__95) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vunac/Frontend/Ast.vuna"
let v_clauseSubsumedBy = (fun (ps : t_Pat Core.t_List) (qs : t_Pat Core.t_List) -> ((v_subsumePatList ps) qs))

# 422 "Vunac/Frontend/Ast.vuna"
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

# 440 "Vunac/Frontend/Ast.vuna"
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

# 463 "Vunac/Frontend/Ast.vuna"
let v_doStmtRef = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__187, dtb__188) -> dtb__188
  | C_DoStmt_DExpr (dtb__189, dtb__190) -> dtb__190
  | C_DoStmt_DBind (dtb__191, dtb__192, dtb__193) -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vunac/Frontend/Ast.vuna"
let v_declRef = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__194, dtb__195, dtb__196, dtb__197) -> dtb__197
  | C_Decl_DClass (dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> dtb__202
  | C_Decl_DRecord (dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208, dtb__209) -> dtb__209
  | C_Decl_DFun (dtb__210, dtb__211, dtb__212, dtb__213) -> dtb__213
  | C_Decl_DSig (dtb__214, dtb__215, dtb__216, dtb__217) -> dtb__217
  | C_Decl_DAxiom (dtb__218, dtb__219, dtb__220) -> dtb__220
  | C_Decl_DData (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vunac/Frontend/Ast.vuna"
let v_exportItemRef = (fun (mc0 : t_ExportItem) -> (match mc0 with
  | C_ExportItem_XNamespace (dtb__231, dtb__232, dtb__233) -> dtb__233
  | C_ExportItem_XModule (dtb__234, dtb__235) -> dtb__235
  | C_ExportItem_XTypeSome (dtb__236, dtb__237, dtb__238) -> dtb__238
  | C_ExportItem_XTypeAll (dtb__239, dtb__240) -> dtb__240
  | C_ExportItem_XBare (dtb__241, dtb__242) -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vunac/Frontend/Ast.vuna"
let v_withExportItemRef = (fun (mc0 : t_NodeRef) (mc1 : t_ExportItem) -> (match mc1 with
  | C_ExportItem_XNamespace (dtb__243, dtb__244, dtb__245) -> (C_ExportItem_XNamespace (dtb__243, dtb__244, mc0))
  | C_ExportItem_XModule (dtb__246, dtb__247) -> (C_ExportItem_XModule (dtb__246, mc0))
  | C_ExportItem_XTypeSome (dtb__248, dtb__249, dtb__250) -> (C_ExportItem_XTypeSome (dtb__248, dtb__249, mc0))
  | C_ExportItem_XTypeAll (dtb__251, dtb__252) -> (C_ExportItem_XTypeAll (dtb__251, mc0))
  | C_ExportItem_XBare (dtb__253, dtb__254) -> (C_ExportItem_XBare (dtb__253, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vunac/Frontend/Ast.vuna"
let[@tail_mod_cons] rec v_collectClauses = (fun (mc0 : t_Decl Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__255, dtb__256) -> (match dtb__255 with
  | C_Decl_DFun (dtb__257, dtb__258, dtb__259, dtb__260) -> (if (dtb__257 = mc1) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__258; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__259 }, ((v_collectClauses dtb__256) mc1))) else ((v_collectClauses dtb__256) mc1))
  | _ -> ((v_collectClauses dtb__256) mc1)
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 518 "Vunac/Frontend/Ast.vuna"
let v_clausesFor = (fun (decls : t_Decl Core.t_List) (name : string) -> ((v_collectClauses decls) name))

# 521 "Vunac/Frontend/Ast.vuna"
let v_funArity = (fun (name : string) (decls : t_Decl Core.t_List) -> (let nd_uscrut2 = ((v_clausesFor decls) name) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__261, dtb__262) -> (match dtb__261 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__263; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__264 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__263)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 530 "Vunac/Frontend/Ast.vuna"
let v_ctorShortName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 536 "Vunac/Frontend/Ast.vuna"
let v_ctorDisplayName = (fun (name : string) -> (let nd_uscrut1 = (Base_dLoc.v_splitLastDot (Base_dLoc.v_splitOnDot name)) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> (match dtb__265 with
  | Core.C_List_Nil -> dtb__266
  | _ -> (match (B_dData_dList.v_reverse dtb__265) with
  | Core.C_List_Nil -> dtb__266
  | Core.C_List__x58__x58_ (dtb__267, dtb__268) -> (String.concat "" [dtb__267; "."; dtb__266])
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 545 "Vunac/Frontend/Ast.vuna"
let rec v_typeArity = (fun (mc0 : t_Expr) -> (match mc0 with
  | C_Expr_EApp (dtb__269, dtb__270, dtb__271) -> (match dtb__269 with
  | C_Expr_EVar (dtb__272, dtb__273) -> (if (dtb__272 = "->") then (match dtb__270 with
  | Core.C_List__x58__x58_ (dtb__274, dtb__275) -> (match dtb__275 with
  | Core.C_List__x58__x58_ (dtb__276, dtb__277) -> (match dtb__277 with
  | Core.C_List_Nil -> (1 + (v_typeArity dtb__276))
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

# 609 "Vunac/Frontend/Ast.vuna"
let v_declTypeNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__278, dtb__279, dtb__280, dtb__281) -> Core.C_List_Nil
  | C_Decl_DSig (dtb__282, dtb__283, dtb__284, dtb__285) -> Core.C_List_Nil
  | C_Decl_DAxiom (dtb__286, dtb__287, dtb__288) -> Core.C_List_Nil
  | C_Decl_DFun (dtb__289, dtb__290, dtb__291, dtb__292) -> Core.C_List_Nil
  | C_Decl_DClass (dtb__293, dtb__294, dtb__295, dtb__296, dtb__297) -> (Core.C_List__x58__x58_ (dtb__293, Core.C_List_Nil))
  | C_Decl_DRecord (dtb__298, dtb__299, dtb__300, dtb__301, dtb__302, dtb__303, dtb__304) -> (Core.C_List__x58__x58_ (dtb__298, Core.C_List_Nil))
  | C_Decl_DData (dtb__305, dtb__306, dtb__307, dtb__308, dtb__309, dtb__310, dtb__311, dtb__312, dtb__313, dtb__314) -> (Core.C_List__x58__x58_ (dtb__305, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vunac/Frontend/Ast.vuna"
let v_typeNamesOf = (fun (decls : t_Decl Core.t_List) -> ((B_dData_dList.v_concatMap v_declTypeNames) decls))

# 621 "Vunac/Frontend/Ast.vuna"
let v_declDerivings = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__315, dtb__316, dtb__317, dtb__318) -> Core.C_List_Nil
  | C_Decl_DClass (dtb__319, dtb__320, dtb__321, dtb__322, dtb__323) -> Core.C_List_Nil
  | C_Decl_DFun (dtb__324, dtb__325, dtb__326, dtb__327) -> Core.C_List_Nil
  | C_Decl_DSig (dtb__328, dtb__329, dtb__330, dtb__331) -> Core.C_List_Nil
  | C_Decl_DAxiom (dtb__332, dtb__333, dtb__334) -> Core.C_List_Nil
  | C_Decl_DRecord (dtb__335, dtb__336, dtb__337, dtb__338, dtb__339, dtb__340, dtb__341) -> dtb__338
  | C_Decl_DData (dtb__342, dtb__343, dtb__344, dtb__345, dtb__346, dtb__347, dtb__348, dtb__349, dtb__350, dtb__351) -> dtb__346
  | _ -> failwith "DT: impossible branch"
))

# 17 "Vunac/Frontend/Ast.vuna"
let v_nodeRefId = (fun (p : t_NodeRef) -> (match p with
  | { f_NodeRef_nodeRefId = dtb__352; f_NodeRef_nodeRefSpan = dtb__353 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vunac/Frontend/Ast.vuna"
let v_isSynthNodeRef = (fun (r : t_NodeRef) -> ((v_nodeRefId r) >= v_synthNodeIdBase))

# 18 "Vunac/Frontend/Ast.vuna"
let v_nodeRefSpan = (fun (p : t_NodeRef) -> (match p with
  | { f_NodeRef_nodeRefId = dtb__354; f_NodeRef_nodeRefSpan = dtb__355 } -> dtb__355
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Frontend/Ast.vuna"
let v_synthNodeRef = (fun (r : t_NodeRef) -> (v_synthRefAt (v_nodeRefSpan r)))

# 59 "Vunac/Frontend/Ast.vuna"
let v_fieldSpan = (fun (f : t_Field) -> (v_nodeRefSpan (f).f_Field_fieldRef))

# 70 "Vunac/Frontend/Ast.vuna"
let v_classMethodSpan = (fun (m : t_ClassMethod) -> (v_nodeRefSpan (m).f_ClassMethod_classMethodRef))

# 207 "Vunac/Frontend/Ast.vuna"
let v_fixitySpan = (fun (d : t_FixityDecl) -> (v_nodeRefSpan (d).f_FixityDecl_fixityRef))

# 221 "Vunac/Frontend/Ast.vuna"
let v_macroDeclSpan = (fun (d : t_MacroDecl) -> (v_nodeRefSpan (d).f_MacroDecl_macroRef))

# 237 "Vunac/Frontend/Ast.vuna"
let v_ctorSpan = (fun (c : t_Ctor) -> (v_nodeRefSpan (c).f_Ctor_ctorRef))

# 319 "Vunac/Frontend/Ast.vuna"
let v_modDeclSpan = (fun (m : t_ModDecl) -> (v_nodeRefSpan (m).f_ModDecl_modDeclRef))

# 335 "Vunac/Frontend/Ast.vuna"
let v_patSpan = (fun (mc0 : t_Pat) -> (match mc0 with
  | C_Pat_PRecord (dtb__356, dtb__357, dtb__358) -> (v_nodeRefSpan dtb__358)
  | C_Pat_PStr (dtb__359, dtb__360) -> (v_nodeRefSpan dtb__360)
  | C_Pat_PInt (dtb__361, dtb__362) -> (v_nodeRefSpan dtb__362)
  | C_Pat_PCon (dtb__363, dtb__364, dtb__365) -> (v_nodeRefSpan dtb__365)
  | C_Pat_PWild (dtb__366) -> (v_nodeRefSpan dtb__366)
  | C_Pat_PAs (dtb__367, dtb__368, dtb__369) -> (v_nodeRefSpan dtb__369)
  | C_Pat_PVar (dtb__370, dtb__371) -> (v_nodeRefSpan dtb__371)
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vunac/Frontend/Ast.vuna"
let v_withPatId = (fun (nid : int) (p : t_Pat) -> ((v_withPatRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_patRef p)) }) p))

# 410 "Vunac/Frontend/Ast.vuna"
let v_exprSpan = (fun (e : t_Expr) -> (v_nodeRefSpan (v_exprRef e)))

# 418 "Vunac/Frontend/Ast.vuna"
let v_withExprId = (fun (nid : int) (e : t_Expr) -> ((v_withExprRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_exprRef e)) }) e))

# 457 "Vunac/Frontend/Ast.vuna"
let v_doStmtSpan = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__372, dtb__373) -> (v_nodeRefSpan dtb__373)
  | C_DoStmt_DExpr (dtb__374, dtb__375) -> (v_nodeRefSpan dtb__375)
  | C_DoStmt_DBind (dtb__376, dtb__377, dtb__378) -> (v_nodeRefSpan dtb__378)
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vunac/Frontend/Ast.vuna"
let v_declSpan = (fun (d : t_Decl) -> (v_nodeRefSpan (v_declRef d)))

# 487 "Vunac/Frontend/Ast.vuna"
let v_importSpan = (fun (i : t_Import) -> (v_nodeRefSpan (i).f_Import_importRef))

# 507 "Vunac/Frontend/Ast.vuna"
let v_exportItemSpan = (fun (item : t_ExportItem) -> (v_nodeRefSpan (v_exportItemRef item)))

# 54 "Vunac/Frontend/Ast.vuna"
let v_fieldName = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__379; f_Field_fieldType = dtb__380; f_Field_fieldRef = dtb__381 } -> dtb__379
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vunac/Frontend/Ast.vuna"
let v_fieldType = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__382; f_Field_fieldType = dtb__383; f_Field_fieldRef = dtb__384 } -> dtb__383
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vunac/Frontend/Ast.vuna"
let v_fieldRef = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldName = dtb__385; f_Field_fieldType = dtb__386; f_Field_fieldRef = dtb__387 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vunac/Frontend/Ast.vuna"
let v_classMethodName = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__388; f_ClassMethod_classMethodCtx = dtb__389; f_ClassMethod_classMethodType = dtb__390; f_ClassMethod_classMethodRef = dtb__391 } -> dtb__388
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vunac/Frontend/Ast.vuna"
let v_classMethodCtx = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__392; f_ClassMethod_classMethodCtx = dtb__393; f_ClassMethod_classMethodType = dtb__394; f_ClassMethod_classMethodRef = dtb__395 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Frontend/Ast.vuna"
let v_classMethodType = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__396; f_ClassMethod_classMethodCtx = dtb__397; f_ClassMethod_classMethodType = dtb__398; f_ClassMethod_classMethodRef = dtb__399 } -> dtb__398
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Frontend/Ast.vuna"
let v_classMethodRef = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__400; f_ClassMethod_classMethodCtx = dtb__401; f_ClassMethod_classMethodType = dtb__402; f_ClassMethod_classMethodRef = dtb__403 } -> dtb__403
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Frontend/Ast.vuna"
let v_classParamName = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__404; f_ClassParam_classParamKind = dtb__405 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Frontend/Ast.vuna"
let v_classParamKind = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__406; f_ClassParam_classParamKind = dtb__407 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vunac/Frontend/Ast.vuna"
let v_lcPats = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__408; f_LocalClause_lcBody = dtb__409; f_LocalClause_lcRef = dtb__410; f_LocalClause_lcHead = dtb__411 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vunac/Frontend/Ast.vuna"
let v_lcBody = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__412; f_LocalClause_lcBody = dtb__413; f_LocalClause_lcRef = dtb__414; f_LocalClause_lcHead = dtb__415 } -> dtb__413
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vunac/Frontend/Ast.vuna"
let v_lcRef = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__416; f_LocalClause_lcBody = dtb__417; f_LocalClause_lcRef = dtb__418; f_LocalClause_lcHead = dtb__419 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vunac/Frontend/Ast.vuna"
let v_lcHead = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__420; f_LocalClause_lcBody = dtb__421; f_LocalClause_lcRef = dtb__422; f_LocalClause_lcHead = dtb__423 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vunac/Frontend/Ast.vuna"
let v_altPat = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__424; f_Alt_altBody = dtb__425; f_Alt_altRef = dtb__426 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vunac/Frontend/Ast.vuna"
let v_altBody = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__427; f_Alt_altBody = dtb__428; f_Alt_altRef = dtb__429 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vunac/Frontend/Ast.vuna"
let v_altRef = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__430; f_Alt_altBody = dtb__431; f_Alt_altRef = dtb__432 } -> dtb__432
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vunac/Frontend/Ast.vuna"
let v_sigCtx = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__433; f_BindingSig_sigType = dtb__434; f_BindingSig_sigRef = dtb__435 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vunac/Frontend/Ast.vuna"
let v_sigType = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__436; f_BindingSig_sigType = dtb__437; f_BindingSig_sigRef = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vunac/Frontend/Ast.vuna"
let v_sigRef = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__439; f_BindingSig_sigType = dtb__440; f_BindingSig_sigRef = dtb__441 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vunac/Frontend/Ast.vuna"
let v_bindPat = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__442; f_Binding_bindValue = dtb__443; f_Binding_bindSig = dtb__444; f_Binding_bindRef = dtb__445 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vunac/Frontend/Ast.vuna"
let v_bindValue = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__446; f_Binding_bindValue = dtb__447; f_Binding_bindSig = dtb__448; f_Binding_bindRef = dtb__449 } -> dtb__447
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vunac/Frontend/Ast.vuna"
let v_bindSig = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__450; f_Binding_bindValue = dtb__451; f_Binding_bindSig = dtb__452; f_Binding_bindRef = dtb__453 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vunac/Frontend/Ast.vuna"
let v_bindRef = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__454; f_Binding_bindValue = dtb__455; f_Binding_bindSig = dtb__456; f_Binding_bindRef = dtb__457 } -> dtb__457
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vunac/Frontend/Ast.vuna"
let v_fixityOp = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__458; f_FixityDecl_fixityLevel = dtb__459; f_FixityDecl_fixityAssoc = dtb__460; f_FixityDecl_fixityRef = dtb__461 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vunac/Frontend/Ast.vuna"
let v_fixityLevel = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__462; f_FixityDecl_fixityLevel = dtb__463; f_FixityDecl_fixityAssoc = dtb__464; f_FixityDecl_fixityRef = dtb__465 } -> dtb__463
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vunac/Frontend/Ast.vuna"
let v_fixityAssoc = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__466; f_FixityDecl_fixityLevel = dtb__467; f_FixityDecl_fixityAssoc = dtb__468; f_FixityDecl_fixityRef = dtb__469 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vunac/Frontend/Ast.vuna"
let v_fixityRef = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__470; f_FixityDecl_fixityLevel = dtb__471; f_FixityDecl_fixityAssoc = dtb__472; f_FixityDecl_fixityRef = dtb__473 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vunac/Frontend/Ast.vuna"
let v_macroName = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__474; f_MacroDecl_macroParams = dtb__475; f_MacroDecl_macroBody = dtb__476; f_MacroDecl_macroRef = dtb__477 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Frontend/Ast.vuna"
let v_macroParams = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__478; f_MacroDecl_macroParams = dtb__479; f_MacroDecl_macroBody = dtb__480; f_MacroDecl_macroRef = dtb__481 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vunac/Frontend/Ast.vuna"
let v_macroBody = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__482; f_MacroDecl_macroParams = dtb__483; f_MacroDecl_macroBody = dtb__484; f_MacroDecl_macroRef = dtb__485 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Frontend/Ast.vuna"
let v_macroRef = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__486; f_MacroDecl_macroParams = dtb__487; f_MacroDecl_macroBody = dtb__488; f_MacroDecl_macroRef = dtb__489 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vunac/Frontend/Ast.vuna"
let v_ctorName = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__490; f_Ctor_ctorType = dtb__491; f_Ctor_ctorArity = dtb__492; f_Ctor_ctorRef = dtb__493 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vunac/Frontend/Ast.vuna"
let rec v_lookupCtorArity = (fun (mc0 : string) (mc1 : t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__494, dtb__495) -> (if ((v_ctorName dtb__494) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((dtb__494).f_Ctor_ctorArity)) else ((v_lookupCtorArity mc0) dtb__495))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vunac/Frontend/Ast.vuna"
let rec v_declCtorArity = (fun (mc0 : string) (mc1 : t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__496, dtb__497) -> (match dtb__496 with
  | C_Decl_DData (dtb__498, dtb__499, dtb__500, dtb__501, dtb__502, dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> (match ((v_lookupCtorArity mc0) dtb__501) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (B_dData_dMaybe.C_Maybe_Just (dtb__508))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_declCtorArity mc0) dtb__497)
  | _ -> failwith "DT: impossible branch"
)
  | C_Decl_DRecord (dtb__509, dtb__510, dtb__511, dtb__512, dtb__513, dtb__514, dtb__515) -> (if (mc0 = dtb__509) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__511))) else ((v_declCtorArity mc0) dtb__497))
  | C_Decl_DAxiom (dtb__516, dtb__517, dtb__518) -> ((v_declCtorArity dtb__516) dtb__497)
  | C_Decl_DSig (dtb__519, dtb__520, dtb__521, dtb__522) -> ((v_declCtorArity dtb__519) dtb__497)
  | C_Decl_DFun (dtb__523, dtb__524, dtb__525, dtb__526) -> ((v_declCtorArity dtb__523) dtb__497)
  | C_Decl_DClass (dtb__527, dtb__528, dtb__529, dtb__530, dtb__531) -> ((v_declCtorArity mc0) dtb__497)
  | C_Decl_DInstance (dtb__532, dtb__533, dtb__534, dtb__535) -> ((v_declCtorArity mc0) dtb__497)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vunac/Frontend/Ast.vuna"
let v_declNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__536, dtb__537, dtb__538, dtb__539) -> Core.C_List_Nil
  | C_Decl_DClass (dtb__540, dtb__541, dtb__542, dtb__543, dtb__544) -> ((B_dData_dList.v_map v_classMethodName) dtb__543)
  | C_Decl_DRecord (dtb__545, dtb__546, dtb__547, dtb__548, dtb__549, dtb__550, dtb__551) -> (Core.C_List__x58__x58_ (dtb__545, Core.C_List_Nil))
  | C_Decl_DData (dtb__552, dtb__553, dtb__554, dtb__555, dtb__556, dtb__557, dtb__558, dtb__559, dtb__560, dtb__561) -> ((B_dData_dList.v_map v_ctorName) dtb__555)
  | C_Decl_DSig (dtb__562, dtb__563, dtb__564, dtb__565) -> (Core.C_List__x58__x58_ (dtb__562, Core.C_List_Nil))
  | C_Decl_DAxiom (dtb__566, dtb__567, dtb__568) -> (Core.C_List__x58__x58_ (dtb__566, Core.C_List_Nil))
  | C_Decl_DFun (dtb__569, dtb__570, dtb__571, dtb__572) -> (Core.C_List__x58__x58_ (dtb__569, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vunac/Frontend/Ast.vuna"
let v_topNames = (fun (decls : t_Decl Core.t_List) -> ((B_dData_dList.v_concatMap v_declNames) decls))

# 586 "Vunac/Frontend/Ast.vuna"
let v_declAllNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__573, dtb__574, dtb__575, dtb__576) -> Core.C_List_Nil
  | C_Decl_DSig (dtb__577, dtb__578, dtb__579, dtb__580) -> (Core.C_List__x58__x58_ (dtb__577, Core.C_List_Nil))
  | C_Decl_DAxiom (dtb__581, dtb__582, dtb__583) -> (Core.C_List__x58__x58_ (dtb__581, Core.C_List_Nil))
  | C_Decl_DFun (dtb__584, dtb__585, dtb__586, dtb__587) -> (Core.C_List__x58__x58_ (dtb__584, Core.C_List_Nil))
  | C_Decl_DClass (dtb__588, dtb__589, dtb__590, dtb__591, dtb__592) -> (Core.C_List__x58__x58_ (dtb__588, ((B_dData_dList.v_map v_classMethodName) dtb__591)))
  | C_Decl_DRecord (dtb__593, dtb__594, dtb__595, dtb__596, dtb__597, dtb__598, dtb__599) -> (Core.C_List__x58__x58_ (dtb__593, Core.C_List_Nil))
  | C_Decl_DData (dtb__600, dtb__601, dtb__602, dtb__603, dtb__604, dtb__605, dtb__606, dtb__607, dtb__608, dtb__609) -> (Core.C_List__x58__x58_ (dtb__600, ((B_dData_dList.v_map v_ctorName) dtb__603)))
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vunac/Frontend/Ast.vuna"
let v__udeclCtors = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__610, dtb__611, dtb__612, dtb__613) -> Core.C_List_Nil
  | C_Decl_DSig (dtb__614, dtb__615, dtb__616, dtb__617) -> Core.C_List_Nil
  | C_Decl_DAxiom (dtb__618, dtb__619, dtb__620) -> Core.C_List_Nil
  | C_Decl_DFun (dtb__621, dtb__622, dtb__623, dtb__624) -> Core.C_List_Nil
  | C_Decl_DClass (dtb__625, dtb__626, dtb__627, dtb__628, dtb__629) -> ((B_dData_dList.v_map v_classMethodName) dtb__628)
  | C_Decl_DRecord (dtb__630, dtb__631, dtb__632, dtb__633, dtb__634, dtb__635, dtb__636) -> (Core.C_List__x58__x58_ (dtb__630, Core.C_List_Nil))
  | C_Decl_DData (dtb__637, dtb__638, dtb__639, dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645, dtb__646) -> ((B_dData_dList.v_map v_ctorName) dtb__640)
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vunac/Frontend/Ast.vuna"
let v_ctorsOf = (fun (decls : t_Decl Core.t_List) -> ((B_dData_dList.v_concatMap v__udeclCtors) decls))

# 232 "Vunac/Frontend/Ast.vuna"
let v_ctorType = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__647; f_Ctor_ctorType = dtb__648; f_Ctor_ctorArity = dtb__649; f_Ctor_ctorRef = dtb__650 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vunac/Frontend/Ast.vuna"
let v_ctorArity = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__651; f_Ctor_ctorType = dtb__652; f_Ctor_ctorArity = dtb__653; f_Ctor_ctorRef = dtb__654 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vunac/Frontend/Ast.vuna"
let v_ctorRef = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__655; f_Ctor_ctorType = dtb__656; f_Ctor_ctorArity = dtb__657; f_Ctor_ctorRef = dtb__658 } -> dtb__658
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vunac/Frontend/Ast.vuna"
let v_opacityName = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__659; f_OpacitySpec_opacityKind = dtb__660; f_OpacitySpec_opacitySpan = dtb__661 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vunac/Frontend/Ast.vuna"
let v_opacityKind = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__662; f_OpacitySpec_opacityKind = dtb__663; f_OpacitySpec_opacitySpan = dtb__664 } -> dtb__663
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vunac/Frontend/Ast.vuna"
let v_opacitySpan = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__665; f_OpacitySpec_opacityKind = dtb__666; f_OpacitySpec_opacitySpan = dtb__667 } -> dtb__667
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vunac/Frontend/Ast.vuna"
let v_modDeclName = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__668; f_ModDecl_modDeclHasExportList = dtb__669; f_ModDecl_modDeclExportItems = dtb__670; f_ModDecl_modDeclExports = dtb__671; f_ModDecl_modDeclReexports = dtb__672; f_ModDecl_modDeclOpacity = dtb__673; f_ModDecl_modDeclRef = dtb__674 } -> dtb__668
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vunac/Frontend/Ast.vuna"
let v_modDeclHasExportList = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__675; f_ModDecl_modDeclHasExportList = dtb__676; f_ModDecl_modDeclExportItems = dtb__677; f_ModDecl_modDeclExports = dtb__678; f_ModDecl_modDeclReexports = dtb__679; f_ModDecl_modDeclOpacity = dtb__680; f_ModDecl_modDeclRef = dtb__681 } -> dtb__676
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vunac/Frontend/Ast.vuna"
let v_modDeclExportItems = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__682; f_ModDecl_modDeclHasExportList = dtb__683; f_ModDecl_modDeclExportItems = dtb__684; f_ModDecl_modDeclExports = dtb__685; f_ModDecl_modDeclReexports = dtb__686; f_ModDecl_modDeclOpacity = dtb__687; f_ModDecl_modDeclRef = dtb__688 } -> dtb__684
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vunac/Frontend/Ast.vuna"
let v_modDeclExports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__689; f_ModDecl_modDeclHasExportList = dtb__690; f_ModDecl_modDeclExportItems = dtb__691; f_ModDecl_modDeclExports = dtb__692; f_ModDecl_modDeclReexports = dtb__693; f_ModDecl_modDeclOpacity = dtb__694; f_ModDecl_modDeclRef = dtb__695 } -> dtb__692
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vunac/Frontend/Ast.vuna"
let v_modDeclReexports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__696; f_ModDecl_modDeclHasExportList = dtb__697; f_ModDecl_modDeclExportItems = dtb__698; f_ModDecl_modDeclExports = dtb__699; f_ModDecl_modDeclReexports = dtb__700; f_ModDecl_modDeclOpacity = dtb__701; f_ModDecl_modDeclRef = dtb__702 } -> dtb__700
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vunac/Frontend/Ast.vuna"
let v_modDeclOpacity = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__703; f_ModDecl_modDeclHasExportList = dtb__704; f_ModDecl_modDeclExportItems = dtb__705; f_ModDecl_modDeclExports = dtb__706; f_ModDecl_modDeclReexports = dtb__707; f_ModDecl_modDeclOpacity = dtb__708; f_ModDecl_modDeclRef = dtb__709 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vunac/Frontend/Ast.vuna"
let v_modDeclRef = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__710; f_ModDecl_modDeclHasExportList = dtb__711; f_ModDecl_modDeclExportItems = dtb__712; f_ModDecl_modDeclExports = dtb__713; f_ModDecl_modDeclReexports = dtb__714; f_ModDecl_modDeclOpacity = dtb__715; f_ModDecl_modDeclRef = dtb__716 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vunac/Frontend/Ast.vuna"
let v_sourceFileModDecl = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__717; f_SourceFile_sourceFileImports = dtb__718; f_SourceFile_sourceFileFixities = dtb__719; f_SourceFile_sourceFileMacros = dtb__720; f_SourceFile_sourceFileDecls = dtb__721; f_SourceFile_sourceFileExports = dtb__722; f_SourceFile_sourceFileReexports = dtb__723; f_SourceFile_sourceFileOpacity = dtb__724 } -> dtb__717
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vunac/Frontend/Ast.vuna"
let v_sourceFileImports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__725; f_SourceFile_sourceFileImports = dtb__726; f_SourceFile_sourceFileFixities = dtb__727; f_SourceFile_sourceFileMacros = dtb__728; f_SourceFile_sourceFileDecls = dtb__729; f_SourceFile_sourceFileExports = dtb__730; f_SourceFile_sourceFileReexports = dtb__731; f_SourceFile_sourceFileOpacity = dtb__732 } -> dtb__726
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vunac/Frontend/Ast.vuna"
let v_sourceFileFixities = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__733; f_SourceFile_sourceFileImports = dtb__734; f_SourceFile_sourceFileFixities = dtb__735; f_SourceFile_sourceFileMacros = dtb__736; f_SourceFile_sourceFileDecls = dtb__737; f_SourceFile_sourceFileExports = dtb__738; f_SourceFile_sourceFileReexports = dtb__739; f_SourceFile_sourceFileOpacity = dtb__740 } -> dtb__735
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Frontend/Ast.vuna"
let v_sourceFileMacros = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__741; f_SourceFile_sourceFileImports = dtb__742; f_SourceFile_sourceFileFixities = dtb__743; f_SourceFile_sourceFileMacros = dtb__744; f_SourceFile_sourceFileDecls = dtb__745; f_SourceFile_sourceFileExports = dtb__746; f_SourceFile_sourceFileReexports = dtb__747; f_SourceFile_sourceFileOpacity = dtb__748 } -> dtb__744
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vunac/Frontend/Ast.vuna"
let v_sourceFileDecls = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__749; f_SourceFile_sourceFileImports = dtb__750; f_SourceFile_sourceFileFixities = dtb__751; f_SourceFile_sourceFileMacros = dtb__752; f_SourceFile_sourceFileDecls = dtb__753; f_SourceFile_sourceFileExports = dtb__754; f_SourceFile_sourceFileReexports = dtb__755; f_SourceFile_sourceFileOpacity = dtb__756 } -> dtb__753
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vunac/Frontend/Ast.vuna"
let v_sourceFileExports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__757; f_SourceFile_sourceFileImports = dtb__758; f_SourceFile_sourceFileFixities = dtb__759; f_SourceFile_sourceFileMacros = dtb__760; f_SourceFile_sourceFileDecls = dtb__761; f_SourceFile_sourceFileExports = dtb__762; f_SourceFile_sourceFileReexports = dtb__763; f_SourceFile_sourceFileOpacity = dtb__764 } -> dtb__762
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vunac/Frontend/Ast.vuna"
let v_sourceFileReexports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__765; f_SourceFile_sourceFileImports = dtb__766; f_SourceFile_sourceFileFixities = dtb__767; f_SourceFile_sourceFileMacros = dtb__768; f_SourceFile_sourceFileDecls = dtb__769; f_SourceFile_sourceFileExports = dtb__770; f_SourceFile_sourceFileReexports = dtb__771; f_SourceFile_sourceFileOpacity = dtb__772 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vunac/Frontend/Ast.vuna"
let v_sourceFileOpacity = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__773; f_SourceFile_sourceFileImports = dtb__774; f_SourceFile_sourceFileFixities = dtb__775; f_SourceFile_sourceFileMacros = dtb__776; f_SourceFile_sourceFileDecls = dtb__777; f_SourceFile_sourceFileExports = dtb__778; f_SourceFile_sourceFileReexports = dtb__779; f_SourceFile_sourceFileOpacity = dtb__780 } -> dtb__780
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vunac/Frontend/Ast.vuna"
let v_importName = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__781; f_Import_importIsQualified = dtb__782; f_Import_importAlias = dtb__783; f_Import_importRef = dtb__784 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vunac/Frontend/Ast.vuna"
let v_importIsQualified = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__785; f_Import_importIsQualified = dtb__786; f_Import_importAlias = dtb__787; f_Import_importRef = dtb__788 } -> dtb__786
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vunac/Frontend/Ast.vuna"
let v_importAlias = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__789; f_Import_importIsQualified = dtb__790; f_Import_importAlias = dtb__791; f_Import_importRef = dtb__792 } -> dtb__791
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vunac/Frontend/Ast.vuna"
let v_importRef = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__793; f_Import_importIsQualified = dtb__794; f_Import_importAlias = dtb__795; f_Import_importRef = dtb__796 } -> dtb__796
  | _ -> failwith "DT: impossible branch"
))
