open Vuna_runtime
type t_PatAlg = { f_PatAlg_paVar : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paWild : (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paInt : (int) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paStr : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paAs : (string) -> ((Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paCon : (string) -> ((Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paRecord : (string) -> (((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check }

# 67 "Vunac/Frontend/AstWalk.vuna"
let v_bindingSigExprs = (fun (s : Frontend_dAst.t_BindingSig) -> ((B_dData_dList.v_append (s).Frontend_dAst.f_BindingSig_sigCtx) (Core.C_List__x58__x58_ ((s).Frontend_dAst.f_BindingSig_sigType, Core.C_List_Nil))))

# 62 "Vunac/Frontend/AstWalk.vuna"
let v_bindingSigExprsOnto = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((B_dData_dList.v_append (v_bindingSigExprs dtb__0)) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_clauseExprsOnto = (fun (mc0 : Frontend_dAst.t_LocalClause Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1, dtb__2) -> (Core.C_List__x58__x58_ ((dtb__1).Frontend_dAst.f_LocalClause_lcBody, ((v_clauseExprsOnto dtb__2) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vunac/Frontend/AstWalk.vuna"
let v_bindingValueExprsOnto = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__3) -> ((v_clauseExprsOnto dtb__3) mc1)
  | Frontend_dAst.C_BindingValue_BVal (dtb__4) -> (Core.C_List__x58__x58_ (dtb__4, mc1))
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vunac/Frontend/AstWalk.vuna"
let rec v_bindingExprsOnto = (fun (mc0 : Frontend_dAst.t_Binding Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> ((v_bindingValueExprsOnto (dtb__5).Frontend_dAst.f_Binding_bindValue) ((v_bindingSigExprsOnto (dtb__5).Frontend_dAst.f_Binding_bindSig) ((v_bindingExprsOnto dtb__6) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_altsExprsOnto = (fun (mc0 : Frontend_dAst.t_Alt Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (Core.C_List__x58__x58_ ((dtb__7).Frontend_dAst.f_Alt_altBody, ((v_altsExprsOnto dtb__8) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldsExprsOnto = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__9), ((v_fieldsExprsOnto dtb__10) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Frontend/AstWalk.vuna"
let rec v_doStmtExprsOnto = (fun (mc0 : Frontend_dAst.t_DoStmt Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__11 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__13, dtb__14, dtb__15) -> (Core.C_List__x58__x58_ (dtb__14, ((v_doStmtExprsOnto dtb__12) mc1)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__16, dtb__17) -> (Core.C_List__x58__x58_ (dtb__16, ((v_doStmtExprsOnto dtb__12) mc1)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__18, dtb__19) -> ((v_bindingExprsOnto dtb__18) ((v_doStmtExprsOnto dtb__12) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_interpExprsOnto = (fun (mc0 : Frontend_dAst.t_InterpPart Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__22) -> ((v_interpExprsOnto dtb__21) mc1)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__23) -> (Core.C_List__x58__x58_ (dtb__23, ((v_interpExprsOnto dtb__21) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vunac/Frontend/AstWalk.vuna"
let v_exprChildrenOnto = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInterp (dtb__24, dtb__25) -> ((v_interpExprsOnto dtb__24) mc1)
  | Frontend_dAst.C_Expr_EDo (dtb__26, dtb__27) -> ((v_doStmtExprsOnto dtb__26) mc1)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__28, dtb__29, dtb__30) -> (Core.C_List__x58__x58_ (dtb__28, ((v_fieldsExprsOnto dtb__29) mc1)))
  | Frontend_dAst.C_Expr_ERecord (dtb__31, dtb__32, dtb__33) -> ((v_fieldsExprsOnto dtb__32) mc1)
  | Frontend_dAst.C_Expr_EField (dtb__34, dtb__35, dtb__36) -> (Core.C_List__x58__x58_ (dtb__34, mc1))
  | Frontend_dAst.C_Expr_EIf (dtb__37, dtb__38, dtb__39, dtb__40) -> (Core.C_List__x58__x58_ (dtb__37, (Core.C_List__x58__x58_ (dtb__38, (Core.C_List__x58__x58_ (dtb__39, mc1))))))
  | Frontend_dAst.C_Expr_ECase (dtb__41, dtb__42, dtb__43) -> (Core.C_List__x58__x58_ (dtb__41, ((v_altsExprsOnto dtb__42) mc1)))
  | Frontend_dAst.C_Expr_ELet (dtb__44, dtb__45, dtb__46, dtb__47) -> ((v_bindingExprsOnto dtb__44) (Core.C_List__x58__x58_ (dtb__45, mc1)))
  | Frontend_dAst.C_Expr_EPi (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53) -> (Core.C_List__x58__x58_ (dtb__51, (Core.C_List__x58__x58_ (dtb__52, mc1))))
  | Frontend_dAst.C_Expr_EApp (dtb__54, dtb__55, dtb__56) -> (Core.C_List__x58__x58_ (dtb__54, ((B_dData_dList.v_append dtb__55) mc1)))
  | Frontend_dAst.C_Expr_ELam (dtb__57, dtb__58, dtb__59) -> (Core.C_List__x58__x58_ (dtb__58, mc1))
  | Frontend_dAst.C_Expr_EFloat (dtb__60, dtb__61) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__62, dtb__63) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__64, dtb__65) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__66, dtb__67) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vunac/Frontend/AstWalk.vuna"
let v_exprChildren = (fun (e : Frontend_dAst.t_Expr) -> ((v_exprChildrenOnto e) Core.C_List_Nil))

# 102 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_ctorTypes = (fun (mc0 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (Core.C_List__x58__x58_ ((dtb__68).Frontend_dAst.f_Ctor_ctorType, (v_ctorTypes dtb__69)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldTypes = (fun (mc0 : Frontend_dAst.t_Field Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (Core.C_List__x58__x58_ ((dtb__70).Frontend_dAst.f_Field_fieldType, (v_fieldTypes dtb__71)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vunac/Frontend/AstWalk.vuna"
let rec v_classMethodTypes = (fun (mc0 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (dtb__72).Frontend_dAst.f_ClassMethod_classMethodCtx) (Core.C_List__x58__x58_ ((dtb__72).Frontend_dAst.f_ClassMethod_classMethodType, Core.C_List_Nil)))) (v_classMethodTypes dtb__73))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_paramKindExprs = (fun (mc0 : Frontend_dAst.t_ClassParam Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (match (dtb__74).Frontend_dAst.f_ClassParam_classParamKind with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_paramKindExprs dtb__75)
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (Core.C_List__x58__x58_ (dtb__76, (v_paramKindExprs dtb__75)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldsPatsOnto = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__77), ((v_fieldsPatsOnto dtb__78) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vunac/Frontend/AstWalk.vuna"
let v_patChildrenOnto = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__79, dtb__80, dtb__81) -> ((v_fieldsPatsOnto dtb__80) mc1)
  | Frontend_dAst.C_Pat_PStr (dtb__82, dtb__83) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__84, dtb__85) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__86, dtb__87, dtb__88) -> ((B_dData_dList.v_append dtb__87) mc1)
  | Frontend_dAst.C_Pat_PWild (dtb__89) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__90, dtb__91, dtb__92) -> (Core.C_List__x58__x58_ (dtb__91, mc1))
  | Frontend_dAst.C_Pat_PVar (dtb__93, dtb__94) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vunac/Frontend/AstWalk.vuna"
let v_patChildren = (fun (p : Frontend_dAst.t_Pat) -> ((v_patChildrenOnto p) Core.C_List_Nil))

# 175 "Vunac/Frontend/AstWalk.vuna"
let rec v_clausePatsOnto = (fun (mc0 : Frontend_dAst.t_LocalClause Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> ((B_dData_dList.v_append (dtb__95).Frontend_dAst.f_LocalClause_lcPats) ((v_clausePatsOnto dtb__96) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vunac/Frontend/AstWalk.vuna"
let v_bindingValuePatsOnto = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__97) -> ((v_clausePatsOnto dtb__97) mc1)
  | Frontend_dAst.C_BindingValue_BVal (dtb__98) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vunac/Frontend/AstWalk.vuna"
let rec v_bindingPatsOnto = (fun (mc0 : Frontend_dAst.t_Binding Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> (Core.C_List__x58__x58_ ((dtb__99).Frontend_dAst.f_Binding_bindPat, ((v_bindingValuePatsOnto (dtb__99).Frontend_dAst.f_Binding_bindValue) ((v_bindingPatsOnto dtb__100) mc1))))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_altsPatsOnto = (fun (mc0 : Frontend_dAst.t_Alt Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__101, dtb__102) -> (Core.C_List__x58__x58_ ((dtb__101).Frontend_dAst.f_Alt_altPat, ((v_altsPatsOnto dtb__102) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vunac/Frontend/AstWalk.vuna"
let rec v_doStmtPatsOnto = (fun (mc0 : Frontend_dAst.t_DoStmt Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__103 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__105, dtb__106, dtb__107) -> (Core.C_List__x58__x58_ (dtb__105, ((v_doStmtPatsOnto dtb__104) mc1)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__108, dtb__109) -> ((v_doStmtPatsOnto dtb__104) mc1)
  | Frontend_dAst.C_DoStmt_DLet (dtb__110, dtb__111) -> ((v_bindingPatsOnto dtb__110) ((v_doStmtPatsOnto dtb__104) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vunac/Frontend/AstWalk.vuna"
let v_exprPatsOnto = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInterp (dtb__112, dtb__113) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__114, dtb__115) -> ((v_doStmtPatsOnto dtb__114) mc1)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__116, dtb__117, dtb__118) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__119, dtb__120, dtb__121) -> mc1
  | Frontend_dAst.C_Expr_EField (dtb__122, dtb__123, dtb__124) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__125, dtb__126, dtb__127, dtb__128) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__129, dtb__130, dtb__131) -> ((v_altsPatsOnto dtb__130) mc1)
  | Frontend_dAst.C_Expr_ELet (dtb__132, dtb__133, dtb__134, dtb__135) -> ((v_bindingPatsOnto dtb__132) mc1)
  | Frontend_dAst.C_Expr_EPi (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__142, dtb__143, dtb__144) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__145, dtb__146, dtb__147) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__148, dtb__149) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__150, dtb__151) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__152, dtb__153) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__154, dtb__155) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vunac/Frontend/AstWalk.vuna"
let v_exprPats = (fun (e : Frontend_dAst.t_Expr) -> ((v_exprPatsOnto e) Core.C_List_Nil))

# 193 "Vunac/Frontend/AstWalk.vuna"
let rec v_declExprs = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__156, dtb__157, dtb__158, dtb__159) -> ((B_dData_dList.v_append ((B_dData_dList.v_append dtb__156) (Core.C_List__x58__x58_ (dtb__157, Core.C_List_Nil)))) ((B_dData_dList.v_concatMap v_declExprs) dtb__158))
  | Frontend_dAst.C_Decl_DClass (dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (v_paramKindExprs dtb__161)) dtb__162)) (v_classMethodTypes dtb__163))
  | Frontend_dAst.C_Decl_DRecord (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171) -> (v_fieldTypes dtb__167)
  | Frontend_dAst.C_Decl_DFun (dtb__172, dtb__173, dtb__174, dtb__175) -> (Core.C_List__x58__x58_ (dtb__174, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__176, dtb__177, dtb__178, dtb__179) -> ((B_dData_dList.v_append dtb__177) (Core.C_List__x58__x58_ (dtb__178, Core.C_List_Nil)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__180, dtb__181, dtb__182) -> (Core.C_List__x58__x58_ (dtb__181, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> (Core.C_List__x58__x58_ (dtb__185, (v_ctorTypes dtb__186)))
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vunac/Frontend/AstWalk.vuna"
let rec v_declPats = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__198, dtb__199, dtb__200, dtb__201, dtb__202, dtb__203, dtb__204) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__205, dtb__206, dtb__207, dtb__208) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__209, dtb__210, dtb__211) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, dtb__219, dtb__220, dtb__221) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DInstance (dtb__222, dtb__223, dtb__224, dtb__225) -> ((B_dData_dList.v_concatMap v_declPats) dtb__224)
  | Frontend_dAst.C_Decl_DFun (dtb__226, dtb__227, dtb__228, dtb__229) -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Frontend/AstWalk.vuna"
let v_walkFuel = 1000000

# 223 "Vunac/Frontend/AstWalk.vuna"
let rec v_foldExprWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Expr Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> ((((v_foldExprWork (fuel - 1)) f) ((f acc) dtb__230)) ((v_exprChildrenOnto dtb__230) dtb__231))
  | _ -> failwith "DT: impossible branch"
)))

# 220 "Vunac/Frontend/AstWalk.vuna"
let v_foldExpr = (fun f acc (e : Frontend_dAst.t_Expr) -> ((((v_foldExprWork v_walkFuel) f) acc) (Core.C_List__x58__x58_ (e, Core.C_List_Nil))))

# 235 "Vunac/Frontend/AstWalk.vuna"
let rec v_foldPatWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Pat Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__232, dtb__233) -> ((((v_foldPatWork (fuel - 1)) f) ((f acc) dtb__232)) ((v_patChildrenOnto dtb__232) dtb__233))
  | _ -> failwith "DT: impossible branch"
)))

# 232 "Vunac/Frontend/AstWalk.vuna"
let v_foldPat = (fun f acc (p : Frontend_dAst.t_Pat) -> ((((v_foldPatWork v_walkFuel) f) acc) (Core.C_List__x58__x58_ (p, Core.C_List_Nil))))

# 251 "Vunac/Frontend/AstWalk.vuna"
let rec v_foldExprPatWork = (fun (fuel : int) f g acc (work : Frontend_dAst.t_Expr Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (let acc1 = ((f acc) dtb__234) in (let acc2 = ((((v_foldPatWork fuel) g) acc1) (v_exprPats dtb__234)) in (((((v_foldExprPatWork (fuel - 1)) f) g) acc2) ((v_exprChildrenOnto dtb__234) dtb__235))))
  | _ -> failwith "DT: impossible branch"
)))

# 244 "Vunac/Frontend/AstWalk.vuna"
let v_foldDecl = (fun f g acc (d : Frontend_dAst.t_Decl) -> (let accPats = ((((v_foldPatWork v_walkFuel) g) acc) (v_declPats d)) in (((((v_foldExprPatWork v_walkFuel) f) g) accPats) (v_declExprs d))))

# 306 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapExprList = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__236, dtb__237) -> ((Base_dCheck.v_bind (mc0 dtb__236)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__237)) (fun (rest2 : Frontend_dAst.t_Expr Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (e2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vunac/Frontend/AstWalk.vuna"
let v_mapBindingSigExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse mc0) (dtb__238).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (mc0 (dtb__238).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ dtb__238 with Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapClauseExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_LocalClause Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__239, dtb__240) -> ((Base_dCheck.v_bind (mc0 (dtb__239).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapClauseExpr mc0) dtb__240)) (fun (rest2 : Frontend_dAst.t_LocalClause Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = (dtb__239).Frontend_dAst.f_LocalClause_lcPats; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (dtb__239).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (dtb__239).Frontend_dAst.f_LocalClause_lcHead }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Frontend/AstWalk.vuna"
let v_mapBindingValueExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_BindingValue) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__241) -> ((Base_dCheck.v_bind ((v_mapClauseExpr mc0) dtb__241)) (fun (cls2 : Frontend_dAst.t_LocalClause Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cls2))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__242) -> ((Base_dCheck.v_bind (mc0 dtb__242)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vunac/Frontend/AstWalk.vuna"
let v_mapBindingOneExpr = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = (b).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))

# 313 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapBindingExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Binding Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__243, dtb__244) -> ((Base_dCheck.v_bind ((v_mapBindingOneExpr mc0) dtb__243)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__244)) (fun (rest2 : Frontend_dAst.t_Binding Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (b2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapAltExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Alt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__245, dtb__246) -> ((Base_dCheck.v_bind (mc0 (dtb__245).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapAltExpr mc0) dtb__246)) (fun (rest2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__245).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__245).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapFieldExprs = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__247, dtb__248) -> ((Base_dCheck.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__247))) (fun (v2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__248)) (fun (rest2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__247); B_dData_dTuple.f_Tuple2_t2_u1 = v2 }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vunac/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_DoStmt) -> (match mc1 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__249, dtb__250) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__249)) (fun (binds2 : Frontend_dAst.t_Binding Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__250))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__251, dtb__252) -> ((Base_dCheck.v_bind (mc0 dtb__251)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__252))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__253, dtb__254, dtb__255) -> ((Base_dCheck.v_bind (mc0 dtb__254)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__253, e2, dtb__255))))))
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_DoStmt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__256, dtb__257) -> ((Base_dCheck.v_bind ((v_mapOneDoStmtExpr mc0) dtb__256)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCheck.v_bind ((v_mapDoStmtExpr mc0) dtb__257)) (fun (rest2 : Frontend_dAst.t_DoStmt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (s2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vunac/Frontend/AstWalk.vuna"
let v_mapOneInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_InterpPart) -> (match mc1 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__258) -> ((Base_dCheck.v_bind (mc0 dtb__258)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPHole (e2))))))
  | Frontend_dAst.C_InterpPart_IPText (dtb__259) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPText (dtb__259))))
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_InterpPart Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__260, dtb__261) -> ((Base_dCheck.v_bind ((v_mapOneInterpExpr mc0) dtb__260)) (fun (p2 : Frontend_dAst.t_InterpPart) -> ((Base_dCheck.v_bind ((v_mapInterpExpr mc0) dtb__261)) (fun (rest2 : Frontend_dAst.t_InterpPart Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (p2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vunac/Frontend/AstWalk.vuna"
let v_mapExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__262, dtb__263) -> ((Base_dCheck.v_bind ((v_mapInterpExpr mc0) dtb__262)) (fun (parts2 : Frontend_dAst.t_InterpPart Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (parts2, dtb__263))))))
  | Frontend_dAst.C_Expr_EDo (dtb__264, dtb__265) -> ((Base_dCheck.v_bind ((v_mapDoStmtExpr mc0) dtb__264)) (fun (stmts2 : Frontend_dAst.t_DoStmt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__265))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__266, dtb__267, dtb__268) -> ((Base_dCheck.v_bind (mc0 dtb__266)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__267)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__268))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__269, dtb__270, dtb__271) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__270)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__269, fields2, dtb__271))))))
  | Frontend_dAst.C_Expr_EField (dtb__272, dtb__273, dtb__274) -> ((Base_dCheck.v_bind (mc0 dtb__272)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__273, dtb__274))))))
  | Frontend_dAst.C_Expr_EIf (dtb__275, dtb__276, dtb__277, dtb__278) -> ((Base_dCheck.v_bind (mc0 dtb__275)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__276)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__277)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__278))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__279, dtb__280, dtb__281) -> ((Base_dCheck.v_bind (mc0 dtb__279)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapAltExpr mc0) dtb__280)) (fun (alts2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__281))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__282, dtb__283, dtb__284, dtb__285) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__282)) (fun (binds2 : Frontend_dAst.t_Binding Core.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__283)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__284, dtb__285))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, dtb__289, dtb__290, dtb__291) -> ((Base_dCheck.v_bind (mc0 dtb__289)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__290)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, dom2, cod2, dtb__291))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__292, dtb__293, dtb__294) -> ((Base_dCheck.v_bind (mc0 dtb__292)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__293)) (fun (args2 : Frontend_dAst.t_Expr Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__294))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__295, dtb__296, dtb__297) -> ((Base_dCheck.v_bind (mc0 dtb__296)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__295, body2, dtb__297))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__298, dtb__299) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EStr (dtb__300, dtb__301) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EInt (dtb__302, dtb__303) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EVar (dtb__304, dtb__305) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vunac/Frontend/AstWalk.vuna"
let v_mapBindingOneExprPat = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (g : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (g (b).Frontend_dAst.f_Binding_bindPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = pat2; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))))

# 397 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapBindingExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Binding Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__306, dtb__307) -> ((Base_dCheck.v_bind (((v_mapBindingOneExprPat mc0) mc1) dtb__306)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__307)) (fun (rest2 : Frontend_dAst.t_Binding Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (b2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapAltExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Alt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__308, dtb__309) -> ((Base_dCheck.v_bind (mc1 (dtb__308).Frontend_dAst.f_Alt_altPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (mc0 (dtb__308).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapAltExprPat mc0) mc1) dtb__309)) (fun (rest2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat2; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__308).Frontend_dAst.f_Alt_altRef }, rest2))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vunac/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__310, dtb__311) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__310)) (fun (binds2 : Frontend_dAst.t_Binding Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__311))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__312, dtb__313) -> ((Base_dCheck.v_bind (mc0 dtb__312)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__313))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__314, dtb__315, dtb__316) -> ((Base_dCheck.v_bind (mc1 dtb__314)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (mc0 dtb__315)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (pat2, e2, dtb__316))))))))
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_DoStmt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__317, dtb__318) -> ((Base_dCheck.v_bind (((v_mapOneDoStmtExprPat mc0) mc1) dtb__317)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCheck.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__318)) (fun (rest2 : Frontend_dAst.t_DoStmt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (s2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vunac/Frontend/AstWalk.vuna"
let v_mapExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__319, dtb__320) -> ((Base_dCheck.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__319)) (fun (stmts2 : Frontend_dAst.t_DoStmt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__320))))))
  | Frontend_dAst.C_Expr_ECase (dtb__321, dtb__322, dtb__323) -> ((Base_dCheck.v_bind (mc0 dtb__321)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapAltExprPat mc0) mc1) dtb__322)) (fun (alts2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__323))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__324, dtb__325, dtb__326, dtb__327) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__324)) (fun (binds2 : Frontend_dAst.t_Binding Core.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__325)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__326, dtb__327))))))))
  | _ -> ((v_mapExpr mc0) mc2)
))

# 445 "Vunac/Frontend/AstWalk.vuna"
let rec v_foldPatAlg = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__328, dtb__329, dtb__330) -> ((Base_dCheck.v_bind ((v_foldPatAlgFields mc0) dtb__329)) (fun (fs : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((mc0).f_PatAlg_paRecord dtb__328) fs) dtb__330)))
  | Frontend_dAst.C_Pat_PCon (dtb__331, dtb__332, dtb__333) -> ((Base_dCheck.v_bind ((v_foldPatAlgList mc0) dtb__332)) (fun (ps : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((mc0).f_PatAlg_paCon dtb__331) ps) dtb__333)))
  | Frontend_dAst.C_Pat_PAs (dtb__334, dtb__335, dtb__336) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) dtb__335)) (fun (p : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((((mc0).f_PatAlg_paAs dtb__334) p) dtb__336)))
  | Frontend_dAst.C_Pat_PStr (dtb__337, dtb__338) -> (((mc0).f_PatAlg_paStr dtb__337) dtb__338)
  | Frontend_dAst.C_Pat_PInt (dtb__339, dtb__340) -> (((mc0).f_PatAlg_paInt dtb__339) dtb__340)
  | Frontend_dAst.C_Pat_PWild (dtb__341) -> ((mc0).f_PatAlg_paWild dtb__341)
  | Frontend_dAst.C_Pat_PVar (dtb__342, dtb__343) -> (((mc0).f_PatAlg_paVar dtb__342) dtb__343)
  | _ -> failwith "DT: impossible branch"
))
# 457 "Vunac/Frontend/AstWalk.vuna"
and v_foldPatAlgList = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__344, dtb__345) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) dtb__344)) (fun (p2 : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((v_foldPatAlgList mc0) dtb__345)) (fun (rest2 : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (p2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 464 "Vunac/Frontend/AstWalk.vuna"
and v_foldPatAlgFields = (fun (mc0 : t_PatAlg) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) (B_dData_dTuple_dOps.v_secondOf dtb__346))) (fun (p2 : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((v_foldPatAlgFields mc0) dtb__347)) (fun (rest2 : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__346); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf p2) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapPatList = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Pat Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> ((Base_dCheck.v_bind (mc0 dtb__348)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapPatList mc0) dtb__349)) (fun (rest2 : Frontend_dAst.t_Pat Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (p2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 489 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapPatFields = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> ((Base_dCheck.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__350))) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapPatFields mc0) dtb__351)) (fun (rest2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__350); B_dData_dTuple.f_Tuple2_t2_u1 = p2 }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vunac/Frontend/AstWalk.vuna"
let v_mapPat = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__352, dtb__353, dtb__354) -> ((Base_dCheck.v_bind ((v_mapPatFields mc0) dtb__353)) (fun (fields2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PRecord (dtb__352, fields2, dtb__354))))))
  | Frontend_dAst.C_Pat_PCon (dtb__355, dtb__356, dtb__357) -> ((Base_dCheck.v_bind ((v_mapPatList mc0) dtb__356)) (fun (pats2 : Frontend_dAst.t_Pat Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon (dtb__355, pats2, dtb__357))))))
  | Frontend_dAst.C_Pat_PAs (dtb__358, dtb__359, dtb__360) -> ((Base_dCheck.v_bind (mc0 dtb__359)) (fun (inner2 : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PAs (dtb__358, inner2, dtb__360))))))
  | Frontend_dAst.C_Pat_PStr (dtb__361, dtb__362) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__363, dtb__364) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PWild (dtb__365) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PVar (dtb__366, dtb__367) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapCtors = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__368, dtb__369) -> ((Base_dCheck.v_bind (mc0 (dtb__368).Frontend_dAst.f_Ctor_ctorType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapCtors mc0) dtb__369)) (fun (rest2 : Frontend_dAst.t_Ctor Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Ctor_ctorName = (dtb__368).Frontend_dAst.f_Ctor_ctorName; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = (dtb__368).Frontend_dAst.f_Ctor_ctorArity; Frontend_dAst.f_Ctor_ctorRef = (dtb__368).Frontend_dAst.f_Ctor_ctorRef }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 533 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapFields = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Field Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__370, dtb__371) -> ((Base_dCheck.v_bind (mc0 (dtb__370).Frontend_dAst.f_Field_fieldType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFields mc0) dtb__371)) (fun (rest2 : Frontend_dAst.t_Field Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Field_fieldName = (dtb__370).Frontend_dAst.f_Field_fieldName; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = (dtb__370).Frontend_dAst.f_Field_fieldRef }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapClassMethods = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__372, dtb__373) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse mc0) (dtb__372).Frontend_dAst.f_ClassMethod_classMethodCtx)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (mc0 (dtb__372).Frontend_dAst.f_ClassMethod_classMethodType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapClassMethods mc0) dtb__373)) (fun (rest2 : Frontend_dAst.t_ClassMethod Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_ClassMethod_classMethodName = (dtb__372).Frontend_dAst.f_ClassMethod_classMethodName; Frontend_dAst.f_ClassMethod_classMethodCtx = ctx2; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = (dtb__372).Frontend_dAst.f_ClassMethod_classMethodRef }, rest2))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapClassParams = (fun (mc0 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_ClassParam Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__374, dtb__375) -> ((Base_dCheck.v_bind (mc0 dtb__374)) (fun (p2 : Frontend_dAst.t_ClassParam) -> ((Base_dCheck.v_bind ((v_mapClassParams mc0) dtb__375)) (fun (rest2 : Frontend_dAst.t_ClassParam Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (p2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapDeclsWith = (fun (mc0 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__376, dtb__377) -> ((Base_dCheck.v_bind (mc0 dtb__376)) (fun (d2 : Frontend_dAst.t_Decl) -> ((Base_dCheck.v_bind ((v_mapDeclsWith mc0) dtb__377)) (fun (rest2 : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (d2, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vunac/Frontend/AstWalk.vuna"
let v_mapDeclWith = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiagnostic.t_Check) (mc3 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiagnostic.t_Check) (mc4 : Frontend_dAst.t_Decl) -> (match mc4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__378, dtb__379, dtb__380, dtb__381) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__378)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__379)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapDeclsWith mc2) dtb__380)) (fun (methods2 : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, methods2, dtb__381))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__382, dtb__383, dtb__384, dtb__385, dtb__386) -> ((Base_dCheck.v_bind ((v_mapClassParams mc3) dtb__383)) (fun (params2 : Frontend_dAst.t_ClassParam Core.t_List) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__384)) (fun (supers2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind ((v_mapClassMethods mc0) dtb__385)) (fun (methods2 : Frontend_dAst.t_ClassMethod Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (dtb__382, params2, supers2, methods2, dtb__386))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__387, dtb__388, dtb__389, dtb__390, dtb__391, dtb__392, dtb__393) -> ((Base_dCheck.v_bind ((v_mapFields mc0) dtb__389)) (fun (fields2 : Frontend_dAst.t_Field Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dtb__387, dtb__388, fields2, dtb__390, dtb__391, dtb__392, dtb__393))))))
  | Frontend_dAst.C_Decl_DFun (dtb__394, dtb__395, dtb__396, dtb__397) -> ((Base_dCheck.v_bind ((v_mapPatList mc1) dtb__395)) (fun (pats2 : Frontend_dAst.t_Pat Core.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__396)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__394, pats2, body2, dtb__397))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__398, dtb__399, dtb__400, dtb__401) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__399)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__400)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__398, ctx2, ty2, dtb__401))))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__402, dtb__403, dtb__404) -> ((Base_dCheck.v_bind (mc0 dtb__403)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (dtb__402, ty2, dtb__404))))))
  | Frontend_dAst.C_Decl_DData (dtb__405, dtb__406, dtb__407, dtb__408, dtb__409, dtb__410, dtb__411, dtb__412, dtb__413, dtb__414) -> ((Base_dCheck.v_bind (mc0 dtb__407)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapCtors mc0) dtb__408)) (fun (ctors2 : Frontend_dAst.t_Ctor Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dtb__405, dtb__406, kind2, ctors2, dtb__409, dtb__410, dtb__411, dtb__412, dtb__413, dtb__414))))))))
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapScopedAltsPat = (fun (mc0 : (string Core.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc2 : string Core.t_List) (mc3 : Frontend_dAst.t_Alt Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> ((Base_dCheck.v_bind (mc1 (dtb__415).Frontend_dAst.f_Alt_altPat)) (fun (p : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__417; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__418 } -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append dtb__418) mc2)) (dtb__415).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__416)) (fun (rest2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__417; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__415).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vunac/Frontend/AstWalk.vuna"
let v_mapScopedExprList = (fun (f : (string Core.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (scope : string Core.t_List) (es : Frontend_dAst.t_Expr Core.t_List) -> ((v_mapExprList (f scope)) es))

# 659 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_sameScope = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__419, dtb__420) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__419 }, ((v_sameScope mc0) dtb__420)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vunac/Frontend/AstWalk.vuna"
let rec v_patBinders = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__421, dtb__422, dtb__423) -> ((B_dData_dList.v_concatMap (fun (field : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinders (B_dData_dTuple_dOps.v_secondOf (Obj.magic field))))) dtb__422)
  | Frontend_dAst.C_Pat_PStr (dtb__424, dtb__425) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__426, dtb__427) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__428, dtb__429, dtb__430) -> ((B_dData_dList.v_concatMap v_patBinders) dtb__429)
  | Frontend_dAst.C_Pat_PWild (dtb__431) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__432, dtb__433, dtb__434) -> (Core.C_List__x58__x58_ (dtb__432, (v_patBinders dtb__433)))
  | Frontend_dAst.C_Pat_PVar (dtb__435, dtb__436) -> (Core.C_List__x58__x58_ (dtb__435, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vunac/Frontend/AstWalk.vuna"
let rec v_mapScopedAlts = (fun (mc0 : (string Core.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Alt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__437, dtb__438) -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append (v_patBinders (dtb__437).Frontend_dAst.f_Alt_altPat)) mc1)) (dtb__437).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedAlts mc0) mc1) dtb__438)) (fun (rest2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__437).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__437).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vunac/Frontend/AstWalk.vuna"
let v_mapScopedExpr = (fun (mc0 : (string Core.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__439, dtb__440) -> (Base_dDiagnostic.v_icInternal "mapScopedExpr: caller must handle EDo")
  | Frontend_dAst.C_Expr_ELet (dtb__441, dtb__442, dtb__443, dtb__444) -> (Base_dDiagnostic.v_icInternal "mapScopedExpr: caller must handle ELet")
  | Frontend_dAst.C_Expr_EInterp (dtb__445, dtb__446) -> ((Base_dCheck.v_bind ((v_mapInterpExpr (mc0 mc1)) dtb__445)) (fun (ps : Frontend_dAst.t_InterpPart Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (ps, dtb__446))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__447, dtb__448, dtb__449) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__447)) (fun (b : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__448)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (b, fs, dtb__449))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__450, dtb__451, dtb__452) -> ((Base_dCheck.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__451)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__450, fs, dtb__452))))))
  | Frontend_dAst.C_Expr_EField (dtb__453, dtb__454, dtb__455) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__453)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (b, dtb__454, dtb__455))))))
  | Frontend_dAst.C_Expr_EIf (dtb__456, dtb__457, dtb__458, dtb__459) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__456)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__457)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__458)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__459))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__460, dtb__461, dtb__462) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__460)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedAlts mc0) mc1) dtb__461)) (fun (alts2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__462))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__463, dtb__464, dtb__465, dtb__466, dtb__467, dtb__468) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__466)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 (Core.C_List__x58__x58_ (dtb__463, mc1))) dtb__467)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__463, dtb__464, dtb__465, dom2, cod2, dtb__468))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__469, dtb__470, dtb__471) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__469)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedExprList mc0) mc1) dtb__470)) (fun (args2 : Frontend_dAst.t_Expr Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__471))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__472, dtb__473, dtb__474) -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__472)) mc1)) dtb__473)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__472, b, dtb__474))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__475, dtb__476) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__475, dtb__476))))
  | Frontend_dAst.C_Expr_EStr (dtb__477, dtb__478) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__477, dtb__478))))
  | Frontend_dAst.C_Expr_EInt (dtb__479, dtb__480) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__479, dtb__480))))
  | Frontend_dAst.C_Expr_EVar (dtb__481, dtb__482) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__481, dtb__482))))
  | _ -> failwith "DT: impossible branch"
))

# 605 "Vunac/Frontend/AstWalk.vuna"
let v_mapScopedExprPat = (fun (mc0 : (string Core.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc2 : string Core.t_List) (mc3 : Frontend_dAst.t_Expr) -> (match mc3 with
  | Frontend_dAst.C_Expr_ECase (dtb__483, dtb__484, dtb__485) -> ((Base_dCheck.v_bind ((mc0 mc2) dtb__483)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__484)) (fun (alts2 : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__485))))))))
  | _ -> (((v_mapScopedExpr mc0) mc2) mc3)
))

# 654 "Vunac/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_scopedAlts = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Alt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__486, dtb__487) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (v_patBinders (dtb__486).Frontend_dAst.f_Alt_altPat)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__486).Frontend_dAst.f_Alt_altBody }, ((v_scopedAlts mc0) dtb__487)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vunac/Frontend/AstWalk.vuna"
let v_scopedExprChildren = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__488, dtb__489) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) ((v_interpExprsOnto dtb__488) Core.C_List_Nil))))
  | Frontend_dAst.C_Expr_EDo (dtb__490, dtb__491) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__492, dtb__493, dtb__494) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (Core.C_List__x58__x58_ (dtb__492, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__493))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__495, dtb__496, dtb__497) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__496))))
  | Frontend_dAst.C_Expr_EField (dtb__498, dtb__499, dtb__500) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (Core.C_List__x58__x58_ (dtb__498, Core.C_List_Nil)))))
  | Frontend_dAst.C_Expr_EIf (dtb__501, dtb__502, dtb__503, dtb__504) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (Core.C_List__x58__x58_ (dtb__501, (Core.C_List__x58__x58_ (dtb__502, (Core.C_List__x58__x58_ (dtb__503, Core.C_List_Nil)))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__505, dtb__506, dtb__507) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__505 }, ((v_scopedAlts mc0) dtb__506)))))
  | Frontend_dAst.C_Expr_ELet (dtb__508, dtb__509, dtb__510, dtb__511) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__512, dtb__513, dtb__514, dtb__515, dtb__516, dtb__517) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__515 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__512, mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__516 }, Core.C_List_Nil))))))
  | Frontend_dAst.C_Expr_EApp (dtb__518, dtb__519, dtb__520) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (Core.C_List__x58__x58_ (dtb__518, dtb__519)))))
  | Frontend_dAst.C_Expr_ELam (dtb__521, dtb__522, dtb__523) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__521)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 }, Core.C_List_Nil))))
  | Frontend_dAst.C_Expr_EFloat (dtb__524, dtb__525) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Frontend_dAst.C_Expr_EStr (dtb__526, dtb__527) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Frontend_dAst.C_Expr_EInt (dtb__528, dtb__529) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Frontend_dAst.C_Expr_EVar (dtb__530, dtb__531) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vunac/Frontend/AstWalk.vuna"
let v_paVar = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__532; f_PatAlg_paWild = dtb__533; f_PatAlg_paInt = dtb__534; f_PatAlg_paStr = dtb__535; f_PatAlg_paAs = dtb__536; f_PatAlg_paCon = dtb__537; f_PatAlg_paRecord = dtb__538 } -> dtb__532
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vunac/Frontend/AstWalk.vuna"
let v_paWild = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__539; f_PatAlg_paWild = dtb__540; f_PatAlg_paInt = dtb__541; f_PatAlg_paStr = dtb__542; f_PatAlg_paAs = dtb__543; f_PatAlg_paCon = dtb__544; f_PatAlg_paRecord = dtb__545 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vunac/Frontend/AstWalk.vuna"
let v_paInt = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__546; f_PatAlg_paWild = dtb__547; f_PatAlg_paInt = dtb__548; f_PatAlg_paStr = dtb__549; f_PatAlg_paAs = dtb__550; f_PatAlg_paCon = dtb__551; f_PatAlg_paRecord = dtb__552 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vunac/Frontend/AstWalk.vuna"
let v_paStr = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__553; f_PatAlg_paWild = dtb__554; f_PatAlg_paInt = dtb__555; f_PatAlg_paStr = dtb__556; f_PatAlg_paAs = dtb__557; f_PatAlg_paCon = dtb__558; f_PatAlg_paRecord = dtb__559 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vunac/Frontend/AstWalk.vuna"
let v_paAs = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__560; f_PatAlg_paWild = dtb__561; f_PatAlg_paInt = dtb__562; f_PatAlg_paStr = dtb__563; f_PatAlg_paAs = dtb__564; f_PatAlg_paCon = dtb__565; f_PatAlg_paRecord = dtb__566 } -> dtb__564
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vunac/Frontend/AstWalk.vuna"
let v_paCon = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__567; f_PatAlg_paWild = dtb__568; f_PatAlg_paInt = dtb__569; f_PatAlg_paStr = dtb__570; f_PatAlg_paAs = dtb__571; f_PatAlg_paCon = dtb__572; f_PatAlg_paRecord = dtb__573 } -> dtb__572
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vunac/Frontend/AstWalk.vuna"
let v_paRecord = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__574; f_PatAlg_paWild = dtb__575; f_PatAlg_paInt = dtb__576; f_PatAlg_paStr = dtb__577; f_PatAlg_paAs = dtb__578; f_PatAlg_paCon = dtb__579; f_PatAlg_paRecord = dtb__580 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))
