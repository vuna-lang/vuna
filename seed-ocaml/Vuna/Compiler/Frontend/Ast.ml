open Vuna_runtime
type t_NodeRef = { f_NodeRef_nodeRefId : int; f_NodeRef_nodeRefSpan : Base_dLoc.t_Span }
and t_Field = { f_Field_fieldName : string; f_Field_fieldType : t_Expr; f_Field_fieldRef : t_NodeRef }
and t_ClassMethod = { f_ClassMethod_classMethodName : string; f_ClassMethod_classMethodCtx : t_Expr B_dData_dList.t_List; f_ClassMethod_classMethodType : t_Expr; f_ClassMethod_classMethodRef : t_NodeRef }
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

# 97 "Vuna/Compiler/Frontend/Ast.vuna"
let v_qtyIsZero = (fun (mc0 : t_Qty) -> (match mc0 with
  | C_Qty_Q1 -> false
  | C_Qty_Q0 -> true
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Frontend/Ast.vuna"
let v_dataKindWord = (fun (mc0 : t_DataKind) -> (match mc0 with
  | C_DataKind_DataPlain -> "data"
  | C_DataKind_DataNewtype -> "newtype"
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportSpecName = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__0, dtb__1, dtb__2) -> dtb__0
  | C_ExportSpec_ESValue (dtb__3, dtb__4) -> dtb__3
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportSpecSpan = (fun (mc0 : t_ExportSpec) -> (match mc0 with
  | C_ExportSpec_ESType (dtb__5, dtb__6, dtb__7) -> dtb__7
  | C_ExportSpec_ESValue (dtb__8, dtb__9) -> dtb__9
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpecName = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__10; f_OpacitySpec_opacityKind = dtb__11; f_OpacitySpec_opacitySpan = dtb__12 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpecSpan = (fun (mc0 : t_OpacitySpec) -> (match mc0 with
  | { f_OpacitySpec_opacityName = dtb__13; f_OpacitySpec_opacityKind = dtb__14; f_OpacitySpec_opacitySpan = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 351 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 391 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_fieldPatOf = (fun (mc0 : string) (mc1 : (string, t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (if (dtb__50 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__51)) else ((v_fieldPatOf mc0) dtb__49))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Frontend/Ast.vuna"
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
# 378 "Vuna/Compiler/Frontend/Ast.vuna"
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
# 384 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 397 "Vuna/Compiler/Frontend/Ast.vuna"
let v_clauseSubsumedBy = (fun (ps : t_Pat B_dData_dList.t_List) (qs : t_Pat B_dData_dList.t_List) -> ((v_subsumePatList ps) qs))

# 413 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 431 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 454 "Vuna/Compiler/Frontend/Ast.vuna"
let v_doStmtRef = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__187, dtb__188) -> dtb__188
  | C_DoStmt_DExpr (dtb__189, dtb__190) -> dtb__190
  | C_DoStmt_DBind (dtb__191, dtb__192, dtb__193) -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 483 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exportItemRef = (fun (mc0 : t_ExportItem) -> (match mc0 with
  | C_ExportItem_XNamespace (dtb__235, dtb__236, dtb__237) -> dtb__237
  | C_ExportItem_XModule (dtb__238, dtb__239) -> dtb__239
  | C_ExportItem_XTypeSome (dtb__240, dtb__241, dtb__242) -> dtb__242
  | C_ExportItem_XTypeAll (dtb__243, dtb__244) -> dtb__244
  | C_ExportItem_XBare (dtb__245, dtb__246) -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 492 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withExportItemRef = (fun (mc0 : t_NodeRef) (mc1 : t_ExportItem) -> (match mc1 with
  | C_ExportItem_XNamespace (dtb__247, dtb__248, dtb__249) -> (C_ExportItem_XNamespace (dtb__247, dtb__248, mc0))
  | C_ExportItem_XModule (dtb__250, dtb__251) -> (C_ExportItem_XModule (dtb__250, mc0))
  | C_ExportItem_XTypeSome (dtb__252, dtb__253, dtb__254) -> (C_ExportItem_XTypeSome (dtb__252, dtb__253, mc0))
  | C_ExportItem_XTypeAll (dtb__255, dtb__256) -> (C_ExportItem_XTypeAll (dtb__255, mc0))
  | C_ExportItem_XBare (dtb__257, dtb__258) -> (C_ExportItem_XBare (dtb__257, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Frontend/Ast.vuna"
let[@tail_mod_cons] rec v_collectClauses = (fun (mc0 : t_Decl B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (match dtb__259 with
  | C_Decl_DFun (dtb__261, dtb__262, dtb__263, dtb__264) -> (if (dtb__261 = mc1) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 }, ((v_collectClauses dtb__260) mc1))) else ((v_collectClauses dtb__260) mc1))
  | _ -> ((v_collectClauses dtb__260) mc1)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Frontend/Ast.vuna"
let v_clausesFor = (fun (decls : t_Decl B_dData_dList.t_List) (name : string) -> ((v_collectClauses decls) name))

# 513 "Vuna/Compiler/Frontend/Ast.vuna"
let v_funArity = (fun (name : string) (decls : t_Decl B_dData_dList.t_List) -> (let nd_uscrut2 = ((v_clausesFor decls) name) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (match dtb__265 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__267)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 522 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorShortName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 528 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 537 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 605 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 615 "Vuna/Compiler/Frontend/Ast.vuna"
let v_typeNamesOf = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_declTypeNames) decls))

# 618 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 69 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodSpan = (fun (m : t_ClassMethod) -> (v_nodeRefSpan (m).f_ClassMethod_classMethodRef))

# 197 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixitySpan = (fun (d : t_FixityDecl) -> (v_nodeRefSpan (d).f_FixityDecl_fixityRef))

# 211 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroDeclSpan = (fun (d : t_MacroDecl) -> (v_nodeRefSpan (d).f_MacroDecl_macroRef))

# 227 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorSpan = (fun (c : t_Ctor) -> (v_nodeRefSpan (c).f_Ctor_ctorRef))

# 310 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclSpan = (fun (m : t_ModDecl) -> (v_nodeRefSpan (m).f_ModDecl_modDeclRef))

# 326 "Vuna/Compiler/Frontend/Ast.vuna"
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

# 337 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withPatId = (fun (nid : int) (p : t_Pat) -> ((v_withPatRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_patRef p)) }) p))

# 401 "Vuna/Compiler/Frontend/Ast.vuna"
let v_exprSpan = (fun (e : t_Expr) -> (v_nodeRefSpan (v_exprRef e)))

# 409 "Vuna/Compiler/Frontend/Ast.vuna"
let v_withExprId = (fun (nid : int) (e : t_Expr) -> ((v_withExprRef { f_NodeRef_nodeRefId = nid; f_NodeRef_nodeRefSpan = (v_nodeRefSpan (v_exprRef e)) }) e))

# 448 "Vuna/Compiler/Frontend/Ast.vuna"
let v_doStmtSpan = (fun (mc0 : t_DoStmt) -> (match mc0 with
  | C_DoStmt_DLet (dtb__384, dtb__385) -> (v_nodeRefSpan dtb__385)
  | C_DoStmt_DExpr (dtb__386, dtb__387) -> (v_nodeRefSpan dtb__387)
  | C_DoStmt_DBind (dtb__388, dtb__389, dtb__390) -> (v_nodeRefSpan dtb__390)
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declSpan = (fun (d : t_Decl) -> (v_nodeRefSpan (v_declRef d)))

# 479 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importSpan = (fun (i : t_Import) -> (v_nodeRefSpan (i).f_Import_importRef))

# 499 "Vuna/Compiler/Frontend/Ast.vuna"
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
  | { f_ClassMethod_classMethodName = dtb__400; f_ClassMethod_classMethodCtx = dtb__401; f_ClassMethod_classMethodType = dtb__402; f_ClassMethod_classMethodRef = dtb__403 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodCtx = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__404; f_ClassMethod_classMethodCtx = dtb__405; f_ClassMethod_classMethodType = dtb__406; f_ClassMethod_classMethodRef = dtb__407 } -> dtb__405
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodType = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__408; f_ClassMethod_classMethodCtx = dtb__409; f_ClassMethod_classMethodType = dtb__410; f_ClassMethod_classMethodRef = dtb__411 } -> dtb__410
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classMethodRef = (fun (p : t_ClassMethod) -> (match p with
  | { f_ClassMethod_classMethodName = dtb__412; f_ClassMethod_classMethodCtx = dtb__413; f_ClassMethod_classMethodType = dtb__414; f_ClassMethod_classMethodRef = dtb__415 } -> dtb__415
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classParamName = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__416; f_ClassParam_classParamKind = dtb__417 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Ast.vuna"
let v_classParamKind = (fun (p : t_ClassParam) -> (match p with
  | { f_ClassParam_classParamName = dtb__418; f_ClassParam_classParamKind = dtb__419 } -> dtb__419
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcPats = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__420; f_LocalClause_lcBody = dtb__421; f_LocalClause_lcRef = dtb__422; f_LocalClause_lcHead = dtb__423 } -> dtb__420
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcBody = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__424; f_LocalClause_lcBody = dtb__425; f_LocalClause_lcRef = dtb__426; f_LocalClause_lcHead = dtb__427 } -> dtb__425
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcRef = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__428; f_LocalClause_lcBody = dtb__429; f_LocalClause_lcRef = dtb__430; f_LocalClause_lcHead = dtb__431 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Frontend/Ast.vuna"
let v_lcHead = (fun (p : t_LocalClause) -> (match p with
  | { f_LocalClause_lcPats = dtb__432; f_LocalClause_lcBody = dtb__433; f_LocalClause_lcRef = dtb__434; f_LocalClause_lcHead = dtb__435 } -> dtb__435
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altPat = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__436; f_Alt_altBody = dtb__437; f_Alt_altRef = dtb__438 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altBody = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__439; f_Alt_altBody = dtb__440; f_Alt_altRef = dtb__441 } -> dtb__440
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Frontend/Ast.vuna"
let v_altRef = (fun (p : t_Alt) -> (match p with
  | { f_Alt_altPat = dtb__442; f_Alt_altBody = dtb__443; f_Alt_altRef = dtb__444 } -> dtb__444
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigCtx = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__445; f_BindingSig_sigType = dtb__446; f_BindingSig_sigRef = dtb__447 } -> dtb__445
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigType = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__448; f_BindingSig_sigType = dtb__449; f_BindingSig_sigRef = dtb__450 } -> dtb__449
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sigRef = (fun (p : t_BindingSig) -> (match p with
  | { f_BindingSig_sigCtx = dtb__451; f_BindingSig_sigType = dtb__452; f_BindingSig_sigRef = dtb__453 } -> dtb__453
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindPat = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__454; f_Binding_bindValue = dtb__455; f_Binding_bindSig = dtb__456; f_Binding_bindRef = dtb__457 } -> dtb__454
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindValue = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__458; f_Binding_bindValue = dtb__459; f_Binding_bindSig = dtb__460; f_Binding_bindRef = dtb__461 } -> dtb__459
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindSig = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__462; f_Binding_bindValue = dtb__463; f_Binding_bindSig = dtb__464; f_Binding_bindRef = dtb__465 } -> dtb__464
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Frontend/Ast.vuna"
let v_bindRef = (fun (p : t_Binding) -> (match p with
  | { f_Binding_bindPat = dtb__466; f_Binding_bindValue = dtb__467; f_Binding_bindSig = dtb__468; f_Binding_bindRef = dtb__469 } -> dtb__469
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityOp = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__470; f_FixityDecl_fixityLevel = dtb__471; f_FixityDecl_fixityAssoc = dtb__472; f_FixityDecl_fixityRef = dtb__473 } -> dtb__470
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityLevel = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__474; f_FixityDecl_fixityLevel = dtb__475; f_FixityDecl_fixityAssoc = dtb__476; f_FixityDecl_fixityRef = dtb__477 } -> dtb__475
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityAssoc = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__478; f_FixityDecl_fixityLevel = dtb__479; f_FixityDecl_fixityAssoc = dtb__480; f_FixityDecl_fixityRef = dtb__481 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Frontend/Ast.vuna"
let v_fixityRef = (fun (p : t_FixityDecl) -> (match p with
  | { f_FixityDecl_fixityOp = dtb__482; f_FixityDecl_fixityLevel = dtb__483; f_FixityDecl_fixityAssoc = dtb__484; f_FixityDecl_fixityRef = dtb__485 } -> dtb__485
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroName = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__486; f_MacroDecl_macroParams = dtb__487; f_MacroDecl_macroBody = dtb__488; f_MacroDecl_macroRef = dtb__489 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroParams = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__490; f_MacroDecl_macroParams = dtb__491; f_MacroDecl_macroBody = dtb__492; f_MacroDecl_macroRef = dtb__493 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroBody = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__494; f_MacroDecl_macroParams = dtb__495; f_MacroDecl_macroBody = dtb__496; f_MacroDecl_macroRef = dtb__497 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Frontend/Ast.vuna"
let v_macroRef = (fun (p : t_MacroDecl) -> (match p with
  | { f_MacroDecl_macroName = dtb__498; f_MacroDecl_macroParams = dtb__499; f_MacroDecl_macroBody = dtb__500; f_MacroDecl_macroRef = dtb__501 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorName = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__502; f_Ctor_ctorType = dtb__503; f_Ctor_ctorArity = dtb__504; f_Ctor_ctorRef = dtb__505 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 541 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_lookupCtorArity = (fun (mc0 : string) (mc1 : t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__506, dtb__507) -> (if ((v_ctorName dtb__506) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((dtb__506).f_Ctor_ctorArity)) else ((v_lookupCtorArity mc0) dtb__507))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 546 "Vuna/Compiler/Frontend/Ast.vuna"
let rec v_declCtorArity = (fun (mc0 : string) (mc1 : t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__508, dtb__509) -> (match dtb__508 with
  | C_Decl_DData (dtb__510, dtb__511, dtb__512, dtb__513, dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519) -> (match ((v_lookupCtorArity mc0) dtb__513) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (B_dData_dMaybe.C_Maybe_Just (dtb__520))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_declCtorArity mc0) dtb__509)
  | _ -> failwith "DT: impossible branch"
)
  | C_Decl_DRecord (dtb__521, dtb__522, dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> (if (mc0 = dtb__521) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__523))) else ((v_declCtorArity mc0) dtb__509))
  | C_Decl_DAxiom (dtb__528, dtb__529, dtb__530) -> ((v_declCtorArity dtb__528) dtb__509)
  | C_Decl_DExtern (dtb__531, dtb__532, dtb__533, dtb__534) -> ((v_declCtorArity dtb__531) dtb__509)
  | C_Decl_DSig (dtb__535, dtb__536, dtb__537, dtb__538) -> ((v_declCtorArity dtb__535) dtb__509)
  | C_Decl_DFun (dtb__539, dtb__540, dtb__541, dtb__542) -> ((v_declCtorArity dtb__539) dtb__509)
  | C_Decl_DClass (dtb__543, dtb__544, dtb__545, dtb__546, dtb__547) -> ((v_declCtorArity mc0) dtb__509)
  | C_Decl_DInstance (dtb__548, dtb__549, dtb__550, dtb__551) -> ((v_declCtorArity mc0) dtb__509)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__552, dtb__553, dtb__554, dtb__555) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> ((B_dData_dList.v_map v_classMethodName) dtb__559)
  | C_Decl_DRecord (dtb__561, dtb__562, dtb__563, dtb__564, dtb__565, dtb__566, dtb__567) -> (B_dData_dList.C_List__x58__x58_ (dtb__561, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__568, dtb__569, dtb__570, dtb__571, dtb__572, dtb__573, dtb__574, dtb__575, dtb__576, dtb__577) -> ((B_dData_dList.v_map v_ctorName) dtb__571)
  | C_Decl_DSig (dtb__578, dtb__579, dtb__580, dtb__581) -> (B_dData_dList.C_List__x58__x58_ (dtb__578, B_dData_dList.C_List_Nil))
  | C_Decl_DExtern (dtb__582, dtb__583, dtb__584, dtb__585) -> (B_dData_dList.C_List__x58__x58_ (dtb__582, B_dData_dList.C_List_Nil))
  | C_Decl_DAxiom (dtb__586, dtb__587, dtb__588) -> (B_dData_dList.C_List__x58__x58_ (dtb__586, B_dData_dList.C_List_Nil))
  | C_Decl_DFun (dtb__589, dtb__590, dtb__591, dtb__592) -> (B_dData_dList.C_List__x58__x58_ (dtb__589, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Frontend/Ast.vuna"
let v_topNames = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_declNames) decls))

# 580 "Vuna/Compiler/Frontend/Ast.vuna"
let v_declAllNames = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__593, dtb__594, dtb__595, dtb__596) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__597, dtb__598, dtb__599, dtb__600) -> (B_dData_dList.C_List__x58__x58_ (dtb__597, B_dData_dList.C_List_Nil))
  | C_Decl_DExtern (dtb__601, dtb__602, dtb__603, dtb__604) -> (B_dData_dList.C_List__x58__x58_ (dtb__601, B_dData_dList.C_List_Nil))
  | C_Decl_DAxiom (dtb__605, dtb__606, dtb__607) -> (B_dData_dList.C_List__x58__x58_ (dtb__605, B_dData_dList.C_List_Nil))
  | C_Decl_DFun (dtb__608, dtb__609, dtb__610, dtb__611) -> (B_dData_dList.C_List__x58__x58_ (dtb__608, B_dData_dList.C_List_Nil))
  | C_Decl_DClass (dtb__612, dtb__613, dtb__614, dtb__615, dtb__616) -> (B_dData_dList.C_List__x58__x58_ (dtb__612, ((B_dData_dList.v_map v_classMethodName) dtb__615)))
  | C_Decl_DRecord (dtb__617, dtb__618, dtb__619, dtb__620, dtb__621, dtb__622, dtb__623) -> (B_dData_dList.C_List__x58__x58_ (dtb__617, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__624, dtb__625, dtb__626, dtb__627, dtb__628, dtb__629, dtb__630, dtb__631, dtb__632, dtb__633) -> (B_dData_dList.C_List__x58__x58_ (dtb__624, ((B_dData_dList.v_map v_ctorName) dtb__627)))
  | _ -> failwith "DT: impossible branch"
))

# 591 "Vuna/Compiler/Frontend/Ast.vuna"
let v__udeclCtors = (fun (mc0 : t_Decl) -> (match mc0 with
  | C_Decl_DInstance (dtb__634, dtb__635, dtb__636, dtb__637) -> B_dData_dList.C_List_Nil
  | C_Decl_DSig (dtb__638, dtb__639, dtb__640, dtb__641) -> B_dData_dList.C_List_Nil
  | C_Decl_DExtern (dtb__642, dtb__643, dtb__644, dtb__645) -> B_dData_dList.C_List_Nil
  | C_Decl_DAxiom (dtb__646, dtb__647, dtb__648) -> B_dData_dList.C_List_Nil
  | C_Decl_DFun (dtb__649, dtb__650, dtb__651, dtb__652) -> B_dData_dList.C_List_Nil
  | C_Decl_DClass (dtb__653, dtb__654, dtb__655, dtb__656, dtb__657) -> ((B_dData_dList.v_map v_classMethodName) dtb__656)
  | C_Decl_DRecord (dtb__658, dtb__659, dtb__660, dtb__661, dtb__662, dtb__663, dtb__664) -> (B_dData_dList.C_List__x58__x58_ (dtb__658, B_dData_dList.C_List_Nil))
  | C_Decl_DData (dtb__665, dtb__666, dtb__667, dtb__668, dtb__669, dtb__670, dtb__671, dtb__672, dtb__673, dtb__674) -> ((B_dData_dList.v_map v_ctorName) dtb__668)
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorsOf = (fun (decls : t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v__udeclCtors) decls))

# 222 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorType = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__675; f_Ctor_ctorType = dtb__676; f_Ctor_ctorArity = dtb__677; f_Ctor_ctorRef = dtb__678 } -> dtb__676
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorArity = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__679; f_Ctor_ctorType = dtb__680; f_Ctor_ctorArity = dtb__681; f_Ctor_ctorRef = dtb__682 } -> dtb__681
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Frontend/Ast.vuna"
let v_ctorRef = (fun (p : t_Ctor) -> (match p with
  | { f_Ctor_ctorName = dtb__683; f_Ctor_ctorType = dtb__684; f_Ctor_ctorArity = dtb__685; f_Ctor_ctorRef = dtb__686 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacityName = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__687; f_OpacitySpec_opacityKind = dtb__688; f_OpacitySpec_opacitySpan = dtb__689 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacityKind = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__690; f_OpacitySpec_opacityKind = dtb__691; f_OpacitySpec_opacitySpan = dtb__692 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Frontend/Ast.vuna"
let v_opacitySpan = (fun (p : t_OpacitySpec) -> (match p with
  | { f_OpacitySpec_opacityName = dtb__693; f_OpacitySpec_opacityKind = dtb__694; f_OpacitySpec_opacitySpan = dtb__695 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclName = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__696; f_ModDecl_modDeclHasExportList = dtb__697; f_ModDecl_modDeclExportItems = dtb__698; f_ModDecl_modDeclExports = dtb__699; f_ModDecl_modDeclReexports = dtb__700; f_ModDecl_modDeclOpacity = dtb__701; f_ModDecl_modDeclRef = dtb__702 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclHasExportList = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__703; f_ModDecl_modDeclHasExportList = dtb__704; f_ModDecl_modDeclExportItems = dtb__705; f_ModDecl_modDeclExports = dtb__706; f_ModDecl_modDeclReexports = dtb__707; f_ModDecl_modDeclOpacity = dtb__708; f_ModDecl_modDeclRef = dtb__709 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclExportItems = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__710; f_ModDecl_modDeclHasExportList = dtb__711; f_ModDecl_modDeclExportItems = dtb__712; f_ModDecl_modDeclExports = dtb__713; f_ModDecl_modDeclReexports = dtb__714; f_ModDecl_modDeclOpacity = dtb__715; f_ModDecl_modDeclRef = dtb__716 } -> dtb__712
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclExports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__717; f_ModDecl_modDeclHasExportList = dtb__718; f_ModDecl_modDeclExportItems = dtb__719; f_ModDecl_modDeclExports = dtb__720; f_ModDecl_modDeclReexports = dtb__721; f_ModDecl_modDeclOpacity = dtb__722; f_ModDecl_modDeclRef = dtb__723 } -> dtb__720
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclReexports = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__724; f_ModDecl_modDeclHasExportList = dtb__725; f_ModDecl_modDeclExportItems = dtb__726; f_ModDecl_modDeclExports = dtb__727; f_ModDecl_modDeclReexports = dtb__728; f_ModDecl_modDeclOpacity = dtb__729; f_ModDecl_modDeclRef = dtb__730 } -> dtb__728
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclOpacity = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__731; f_ModDecl_modDeclHasExportList = dtb__732; f_ModDecl_modDeclExportItems = dtb__733; f_ModDecl_modDeclExports = dtb__734; f_ModDecl_modDeclReexports = dtb__735; f_ModDecl_modDeclOpacity = dtb__736; f_ModDecl_modDeclRef = dtb__737 } -> dtb__736
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/Ast.vuna"
let v_modDeclRef = (fun (p : t_ModDecl) -> (match p with
  | { f_ModDecl_modDeclName = dtb__738; f_ModDecl_modDeclHasExportList = dtb__739; f_ModDecl_modDeclExportItems = dtb__740; f_ModDecl_modDeclExports = dtb__741; f_ModDecl_modDeclReexports = dtb__742; f_ModDecl_modDeclOpacity = dtb__743; f_ModDecl_modDeclRef = dtb__744 } -> dtb__744
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileModDecl = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__745; f_SourceFile_sourceFileImports = dtb__746; f_SourceFile_sourceFileFixities = dtb__747; f_SourceFile_sourceFileMacros = dtb__748; f_SourceFile_sourceFileDecls = dtb__749; f_SourceFile_sourceFileExports = dtb__750; f_SourceFile_sourceFileReexports = dtb__751; f_SourceFile_sourceFileOpacity = dtb__752 } -> dtb__745
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileImports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__753; f_SourceFile_sourceFileImports = dtb__754; f_SourceFile_sourceFileFixities = dtb__755; f_SourceFile_sourceFileMacros = dtb__756; f_SourceFile_sourceFileDecls = dtb__757; f_SourceFile_sourceFileExports = dtb__758; f_SourceFile_sourceFileReexports = dtb__759; f_SourceFile_sourceFileOpacity = dtb__760 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileFixities = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__761; f_SourceFile_sourceFileImports = dtb__762; f_SourceFile_sourceFileFixities = dtb__763; f_SourceFile_sourceFileMacros = dtb__764; f_SourceFile_sourceFileDecls = dtb__765; f_SourceFile_sourceFileExports = dtb__766; f_SourceFile_sourceFileReexports = dtb__767; f_SourceFile_sourceFileOpacity = dtb__768 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileMacros = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__769; f_SourceFile_sourceFileImports = dtb__770; f_SourceFile_sourceFileFixities = dtb__771; f_SourceFile_sourceFileMacros = dtb__772; f_SourceFile_sourceFileDecls = dtb__773; f_SourceFile_sourceFileExports = dtb__774; f_SourceFile_sourceFileReexports = dtb__775; f_SourceFile_sourceFileOpacity = dtb__776 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileDecls = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__777; f_SourceFile_sourceFileImports = dtb__778; f_SourceFile_sourceFileFixities = dtb__779; f_SourceFile_sourceFileMacros = dtb__780; f_SourceFile_sourceFileDecls = dtb__781; f_SourceFile_sourceFileExports = dtb__782; f_SourceFile_sourceFileReexports = dtb__783; f_SourceFile_sourceFileOpacity = dtb__784 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileExports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__785; f_SourceFile_sourceFileImports = dtb__786; f_SourceFile_sourceFileFixities = dtb__787; f_SourceFile_sourceFileMacros = dtb__788; f_SourceFile_sourceFileDecls = dtb__789; f_SourceFile_sourceFileExports = dtb__790; f_SourceFile_sourceFileReexports = dtb__791; f_SourceFile_sourceFileOpacity = dtb__792 } -> dtb__790
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileReexports = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__793; f_SourceFile_sourceFileImports = dtb__794; f_SourceFile_sourceFileFixities = dtb__795; f_SourceFile_sourceFileMacros = dtb__796; f_SourceFile_sourceFileDecls = dtb__797; f_SourceFile_sourceFileExports = dtb__798; f_SourceFile_sourceFileReexports = dtb__799; f_SourceFile_sourceFileOpacity = dtb__800 } -> dtb__799
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Frontend/Ast.vuna"
let v_sourceFileOpacity = (fun (p : t_SourceFile) -> (match p with
  | { f_SourceFile_sourceFileModDecl = dtb__801; f_SourceFile_sourceFileImports = dtb__802; f_SourceFile_sourceFileFixities = dtb__803; f_SourceFile_sourceFileMacros = dtb__804; f_SourceFile_sourceFileDecls = dtb__805; f_SourceFile_sourceFileExports = dtb__806; f_SourceFile_sourceFileReexports = dtb__807; f_SourceFile_sourceFileOpacity = dtb__808 } -> dtb__808
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importName = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__809; f_Import_importIsQualified = dtb__810; f_Import_importAlias = dtb__811; f_Import_importRef = dtb__812 } -> dtb__809
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importIsQualified = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__813; f_Import_importIsQualified = dtb__814; f_Import_importAlias = dtb__815; f_Import_importRef = dtb__816 } -> dtb__814
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importAlias = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__817; f_Import_importIsQualified = dtb__818; f_Import_importAlias = dtb__819; f_Import_importRef = dtb__820 } -> dtb__819
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Frontend/Ast.vuna"
let v_importRef = (fun (p : t_Import) -> (match p with
  | { f_Import_importName = dtb__821; f_Import_importIsQualified = dtb__822; f_Import_importAlias = dtb__823; f_Import_importRef = dtb__824 } -> dtb__824
  | _ -> failwith "DT: impossible branch"
))
