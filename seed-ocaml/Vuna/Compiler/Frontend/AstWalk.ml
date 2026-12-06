open Vuna_runtime
type t_PatAlg = { f_PatAlg_paVar : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paWild : (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paInt : (int) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paStr : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paAs : (string) -> ((Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paCon : (string) -> ((Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check; f_PatAlg_paRecord : (string) -> (((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check }

# 66 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingSigExprs = (fun (s : Frontend_dAst.t_BindingSig) -> ((B_dData_dList.v_append (s).Frontend_dAst.f_BindingSig_sigCtx) (B_dData_dList.C_List__x58__x58_ ((s).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil))))

# 61 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingSigExprsOnto = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((B_dData_dList.v_append (v_bindingSigExprs dtb__0)) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_clauseExprsOnto = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1, dtb__2) -> (B_dData_dList.C_List__x58__x58_ ((dtb__1).Frontend_dAst.f_LocalClause_lcBody, ((v_clauseExprsOnto dtb__2) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingValueExprsOnto = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__3) -> ((v_clauseExprsOnto dtb__3) mc1)
  | Frontend_dAst.C_BindingValue_BVal (dtb__4) -> (B_dData_dList.C_List__x58__x58_ (dtb__4, mc1))
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_bindingExprsOnto = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> ((v_bindingValueExprsOnto (dtb__5).Frontend_dAst.f_Binding_bindValue) ((v_bindingSigExprsOnto (dtb__5).Frontend_dAst.f_Binding_bindSig) ((v_bindingExprsOnto dtb__6) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_altsExprsOnto = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (B_dData_dList.C_List__x58__x58_ ((dtb__7).Frontend_dAst.f_Alt_altBody, ((v_altsExprsOnto dtb__8) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldsExprsOnto = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__9), ((v_fieldsExprsOnto dtb__10) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_doStmtExprsOnto = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__11 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__13, dtb__14, dtb__15) -> (B_dData_dList.C_List__x58__x58_ (dtb__14, ((v_doStmtExprsOnto dtb__12) mc1)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__16, dtb__17) -> (B_dData_dList.C_List__x58__x58_ (dtb__16, ((v_doStmtExprsOnto dtb__12) mc1)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__18, dtb__19) -> ((v_bindingExprsOnto dtb__18) ((v_doStmtExprsOnto dtb__12) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_interpExprsOnto = (fun (mc0 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__22) -> ((v_interpExprsOnto dtb__21) mc1)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__23) -> (B_dData_dList.C_List__x58__x58_ (dtb__23, ((v_interpExprsOnto dtb__21) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprChildrenOnto = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInterp (dtb__24, dtb__25) -> ((v_interpExprsOnto dtb__24) mc1)
  | Frontend_dAst.C_Expr_EDo (dtb__26, dtb__27) -> ((v_doStmtExprsOnto dtb__26) mc1)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__28, dtb__29, dtb__30) -> (B_dData_dList.C_List__x58__x58_ (dtb__28, ((v_fieldsExprsOnto dtb__29) mc1)))
  | Frontend_dAst.C_Expr_ERecord (dtb__31, dtb__32, dtb__33) -> ((v_fieldsExprsOnto dtb__32) mc1)
  | Frontend_dAst.C_Expr_EField (dtb__34, dtb__35, dtb__36) -> (B_dData_dList.C_List__x58__x58_ (dtb__34, mc1))
  | Frontend_dAst.C_Expr_EIf (dtb__37, dtb__38, dtb__39, dtb__40) -> (B_dData_dList.C_List__x58__x58_ (dtb__37, (B_dData_dList.C_List__x58__x58_ (dtb__38, (B_dData_dList.C_List__x58__x58_ (dtb__39, mc1))))))
  | Frontend_dAst.C_Expr_ECase (dtb__41, dtb__42, dtb__43) -> (B_dData_dList.C_List__x58__x58_ (dtb__41, ((v_altsExprsOnto dtb__42) mc1)))
  | Frontend_dAst.C_Expr_ELet (dtb__44, dtb__45, dtb__46, dtb__47) -> ((v_bindingExprsOnto dtb__44) (B_dData_dList.C_List__x58__x58_ (dtb__45, mc1)))
  | Frontend_dAst.C_Expr_EPi (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53) -> (B_dData_dList.C_List__x58__x58_ (dtb__51, (B_dData_dList.C_List__x58__x58_ (dtb__52, mc1))))
  | Frontend_dAst.C_Expr_EApp (dtb__54, dtb__55, dtb__56) -> (B_dData_dList.C_List__x58__x58_ (dtb__54, ((B_dData_dList.v_append dtb__55) mc1)))
  | Frontend_dAst.C_Expr_ELam (dtb__57, dtb__58, dtb__59) -> (B_dData_dList.C_List__x58__x58_ (dtb__58, mc1))
  | Frontend_dAst.C_Expr_EFloat (dtb__60, dtb__61) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__62, dtb__63) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__64, dtb__65) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__66, dtb__67) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprChildren = (fun (e : Frontend_dAst.t_Expr) -> ((v_exprChildrenOnto e) B_dData_dList.C_List_Nil))

# 101 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_ctorTypes = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (B_dData_dList.C_List__x58__x58_ ((dtb__68).Frontend_dAst.f_Ctor_ctorType, (v_ctorTypes dtb__69)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldTypes = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (B_dData_dList.C_List__x58__x58_ ((dtb__70).Frontend_dAst.f_Field_fieldType, (v_fieldTypes dtb__71)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_classMethodTypes = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (dtb__72).Frontend_dAst.f_ClassMethod_classMethodCtx) (B_dData_dList.C_List__x58__x58_ ((dtb__72).Frontend_dAst.f_ClassMethod_classMethodType, B_dData_dList.C_List_Nil)))) (v_classMethodTypes dtb__73))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_paramKindExprs = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match (dtb__74).Frontend_dAst.f_ClassParam_classParamKind with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_paramKindExprs dtb__75)
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (B_dData_dList.C_List__x58__x58_ (dtb__76, (v_paramKindExprs dtb__75)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldsPatsOnto = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__77), ((v_fieldsPatsOnto dtb__78) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_patChildrenOnto = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__79, dtb__80, dtb__81) -> ((v_fieldsPatsOnto dtb__80) mc1)
  | Frontend_dAst.C_Pat_PStr (dtb__82, dtb__83) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__84, dtb__85) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__86, dtb__87, dtb__88) -> ((B_dData_dList.v_append dtb__87) mc1)
  | Frontend_dAst.C_Pat_PWild (dtb__89) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__90, dtb__91, dtb__92) -> (B_dData_dList.C_List__x58__x58_ (dtb__91, mc1))
  | Frontend_dAst.C_Pat_PVar (dtb__93, dtb__94) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_patChildren = (fun (p : Frontend_dAst.t_Pat) -> ((v_patChildrenOnto p) B_dData_dList.C_List_Nil))

# 174 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_clausePatsOnto = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> ((B_dData_dList.v_append (dtb__95).Frontend_dAst.f_LocalClause_lcPats) ((v_clausePatsOnto dtb__96) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingValuePatsOnto = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__97) -> ((v_clausePatsOnto dtb__97) mc1)
  | Frontend_dAst.C_BindingValue_BVal (dtb__98) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_bindingPatsOnto = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (B_dData_dList.C_List__x58__x58_ ((dtb__99).Frontend_dAst.f_Binding_bindPat, ((v_bindingValuePatsOnto (dtb__99).Frontend_dAst.f_Binding_bindValue) ((v_bindingPatsOnto dtb__100) mc1))))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_altsPatsOnto = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (B_dData_dList.C_List__x58__x58_ ((dtb__101).Frontend_dAst.f_Alt_altPat, ((v_altsPatsOnto dtb__102) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_doStmtPatsOnto = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__103 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__105, dtb__106, dtb__107) -> (B_dData_dList.C_List__x58__x58_ (dtb__105, ((v_doStmtPatsOnto dtb__104) mc1)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__108, dtb__109) -> ((v_doStmtPatsOnto dtb__104) mc1)
  | Frontend_dAst.C_DoStmt_DLet (dtb__110, dtb__111) -> ((v_bindingPatsOnto dtb__110) ((v_doStmtPatsOnto dtb__104) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprPatsOnto = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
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

# 141 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprPats = (fun (e : Frontend_dAst.t_Expr) -> ((v_exprPatsOnto e) B_dData_dList.C_List_Nil))

# 192 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_declExprs = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__156, dtb__157, dtb__158, dtb__159) -> ((B_dData_dList.v_append ((B_dData_dList.v_append dtb__156) (B_dData_dList.C_List__x58__x58_ (dtb__157, B_dData_dList.C_List_Nil)))) ((B_dData_dList.v_concatMap v_declExprs) dtb__158))
  | Frontend_dAst.C_Decl_DClass (dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (v_paramKindExprs dtb__161)) dtb__162)) (v_classMethodTypes dtb__163))
  | Frontend_dAst.C_Decl_DRecord (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171) -> (v_fieldTypes dtb__167)
  | Frontend_dAst.C_Decl_DFun (dtb__172, dtb__173, dtb__174, dtb__175) -> (B_dData_dList.C_List__x58__x58_ (dtb__174, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__176, dtb__177, dtb__178, dtb__179) -> ((B_dData_dList.v_append dtb__177) (B_dData_dList.C_List__x58__x58_ (dtb__178, B_dData_dList.C_List_Nil)))
  | Frontend_dAst.C_Decl_DExtern (dtb__180, dtb__181, dtb__182, dtb__183) -> (B_dData_dList.C_List__x58__x58_ (dtb__182, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__184, dtb__185, dtb__186) -> (B_dData_dList.C_List__x58__x58_ (dtb__185, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (B_dData_dList.C_List__x58__x58_ (dtb__189, (v_ctorTypes dtb__190)))
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_declPats = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__202, dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__209, dtb__210, dtb__211, dtb__212) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DExtern (dtb__213, dtb__214, dtb__215, dtb__216) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__217, dtb__218, dtb__219) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__220, dtb__221, dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DInstance (dtb__230, dtb__231, dtb__232, dtb__233) -> ((B_dData_dList.v_concatMap v_declPats) dtb__232)
  | Frontend_dAst.C_Decl_DFun (dtb__234, dtb__235, dtb__236, dtb__237) -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_walkFuel = 1000000

# 224 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldExprWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> ((((v_foldExprWork (fuel - 1)) f) ((f acc) dtb__238)) ((v_exprChildrenOnto dtb__238) dtb__239))
  | _ -> failwith "DT: impossible branch"
)))

# 221 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldExpr = (fun f acc (e : Frontend_dAst.t_Expr) -> ((((v_foldExprWork v_walkFuel) f) acc) (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil))))

# 236 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldPatWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> ((((v_foldPatWork (fuel - 1)) f) ((f acc) dtb__240)) ((v_patChildrenOnto dtb__240) dtb__241))
  | _ -> failwith "DT: impossible branch"
)))

# 233 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldPat = (fun f acc (p : Frontend_dAst.t_Pat) -> ((((v_foldPatWork v_walkFuel) f) acc) (B_dData_dList.C_List__x58__x58_ (p, B_dData_dList.C_List_Nil))))

# 252 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldExprPatWork = (fun (fuel : int) f g acc (work : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (let acc1 = ((f acc) dtb__242) in (let acc2 = ((((v_foldPatWork fuel) g) acc1) (v_exprPats dtb__242)) in (((((v_foldExprPatWork (fuel - 1)) f) g) acc2) ((v_exprChildrenOnto dtb__242) dtb__243))))
  | _ -> failwith "DT: impossible branch"
)))

# 245 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldDecl = (fun f g acc (d : Frontend_dAst.t_Decl) -> (let accPats = ((((v_foldPatWork v_walkFuel) g) acc) (v_declPats d)) in (((((v_foldExprPatWork v_walkFuel) f) g) accPats) (v_declExprs d))))

# 308 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapExprList = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> ((Base_dCheck.v_bind (mc0 dtb__244)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__245)) (fun (rest2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (e2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingSigExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse mc0) (dtb__246).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 (dtb__246).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ dtb__246 with Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClauseExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> ((Base_dCheck.v_bind (mc0 (dtb__247).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapClauseExpr mc0) dtb__248)) (fun (rest2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = (dtb__247).Frontend_dAst.f_LocalClause_lcPats; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (dtb__247).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (dtb__247).Frontend_dAst.f_LocalClause_lcHead }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingValueExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_BindingValue) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__249) -> ((Base_dCheck.v_bind ((v_mapClauseExpr mc0) dtb__249)) (fun (cls2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cls2))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__250) -> ((Base_dCheck.v_bind (mc0 dtb__250)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingOneExpr = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = (b).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))

# 315 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapBindingExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> ((Base_dCheck.v_bind ((v_mapBindingOneExpr mc0) dtb__251)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__252)) (fun (rest2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (b2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapAltExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> ((Base_dCheck.v_bind (mc0 (dtb__253).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapAltExpr mc0) dtb__254)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__253).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__253).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapFieldExprs = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> ((Base_dCheck.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__255))) (fun (v2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__256)) (fun (rest2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__255); B_dData_dTuple.f_Tuple2_t2_u1 = v2 }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_DoStmt) -> (match mc1 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__257, dtb__258) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__257)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__258))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__259, dtb__260) -> ((Base_dCheck.v_bind (mc0 dtb__259)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__260))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__261, dtb__262, dtb__263) -> ((Base_dCheck.v_bind (mc0 dtb__262)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__261, e2, dtb__263))))))
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> ((Base_dCheck.v_bind ((v_mapOneDoStmtExpr mc0) dtb__264)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCheck.v_bind ((v_mapDoStmtExpr mc0) dtb__265)) (fun (rest2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (s2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_InterpPart) -> (match mc1 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__266) -> ((Base_dCheck.v_bind (mc0 dtb__266)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPHole (e2))))))
  | Frontend_dAst.C_InterpPart_IPText (dtb__267) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPText (dtb__267))))
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> ((Base_dCheck.v_bind ((v_mapOneInterpExpr mc0) dtb__268)) (fun (p2 : Frontend_dAst.t_InterpPart) -> ((Base_dCheck.v_bind ((v_mapInterpExpr mc0) dtb__269)) (fun (rest2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__270, dtb__271) -> ((Base_dCheck.v_bind ((v_mapInterpExpr mc0) dtb__270)) (fun (parts2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (parts2, dtb__271))))))
  | Frontend_dAst.C_Expr_EDo (dtb__272, dtb__273) -> ((Base_dCheck.v_bind ((v_mapDoStmtExpr mc0) dtb__272)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__273))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__274, dtb__275, dtb__276) -> ((Base_dCheck.v_bind (mc0 dtb__274)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__275)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__276))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__277, dtb__278, dtb__279) -> ((Base_dCheck.v_bind ((v_mapFieldExprs mc0) dtb__278)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__277, fields2, dtb__279))))))
  | Frontend_dAst.C_Expr_EField (dtb__280, dtb__281, dtb__282) -> ((Base_dCheck.v_bind (mc0 dtb__280)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__281, dtb__282))))))
  | Frontend_dAst.C_Expr_EIf (dtb__283, dtb__284, dtb__285, dtb__286) -> ((Base_dCheck.v_bind (mc0 dtb__283)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__284)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__285)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__286))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__287, dtb__288, dtb__289) -> ((Base_dCheck.v_bind (mc0 dtb__287)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapAltExpr mc0) dtb__288)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__289))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__290, dtb__291, dtb__292, dtb__293) -> ((Base_dCheck.v_bind ((v_mapBindingExpr mc0) dtb__290)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__291)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__292, dtb__293))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__294, dtb__295, dtb__296, dtb__297, dtb__298, dtb__299) -> ((Base_dCheck.v_bind (mc0 dtb__297)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (mc0 dtb__298)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__294, dtb__295, dtb__296, dom2, cod2, dtb__299))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__300, dtb__301, dtb__302) -> ((Base_dCheck.v_bind (mc0 dtb__300)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__301)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__302))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__303, dtb__304, dtb__305) -> ((Base_dCheck.v_bind (mc0 dtb__304)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__303, body2, dtb__305))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__306, dtb__307) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EStr (dtb__308, dtb__309) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EInt (dtb__310, dtb__311) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EVar (dtb__312, dtb__313) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingOneExprPat = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (g : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (g (b).Frontend_dAst.f_Binding_bindPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = pat2; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))))

# 400 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapBindingExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> ((Base_dCheck.v_bind (((v_mapBindingOneExprPat mc0) mc1) dtb__314)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__315)) (fun (rest2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (b2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapAltExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> ((Base_dCheck.v_bind (mc1 (dtb__316).Frontend_dAst.f_Alt_altPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (mc0 (dtb__316).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapAltExprPat mc0) mc1) dtb__317)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat2; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__316).Frontend_dAst.f_Alt_altRef }, rest2))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__318, dtb__319) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__318)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__319))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__320, dtb__321) -> ((Base_dCheck.v_bind (mc0 dtb__320)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__321))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__322, dtb__323, dtb__324) -> ((Base_dCheck.v_bind (mc1 dtb__322)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (mc0 dtb__323)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (pat2, e2, dtb__324))))))))
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__325, dtb__326) -> ((Base_dCheck.v_bind (((v_mapOneDoStmtExprPat mc0) mc1) dtb__325)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCheck.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__326)) (fun (rest2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (s2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__327, dtb__328) -> ((Base_dCheck.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__327)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__328))))))
  | Frontend_dAst.C_Expr_ECase (dtb__329, dtb__330, dtb__331) -> ((Base_dCheck.v_bind (mc0 dtb__329)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapAltExprPat mc0) mc1) dtb__330)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__331))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__332, dtb__333, dtb__334, dtb__335) -> ((Base_dCheck.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__332)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__333)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__334, dtb__335))))))))
  | _ -> ((v_mapExpr mc0) mc2)
))

# 449 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldPatAlg = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__336, dtb__337, dtb__338) -> ((Base_dCheck.v_bind ((v_foldPatAlgFields mc0) dtb__337)) (fun (fs : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((mc0).f_PatAlg_paRecord dtb__336) fs) dtb__338)))
  | Frontend_dAst.C_Pat_PCon (dtb__339, dtb__340, dtb__341) -> ((Base_dCheck.v_bind ((v_foldPatAlgList mc0) dtb__340)) (fun (ps : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((mc0).f_PatAlg_paCon dtb__339) ps) dtb__341)))
  | Frontend_dAst.C_Pat_PAs (dtb__342, dtb__343, dtb__344) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) dtb__343)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((((mc0).f_PatAlg_paAs dtb__342) p) dtb__344)))
  | Frontend_dAst.C_Pat_PStr (dtb__345, dtb__346) -> (((mc0).f_PatAlg_paStr dtb__345) dtb__346)
  | Frontend_dAst.C_Pat_PInt (dtb__347, dtb__348) -> (((mc0).f_PatAlg_paInt dtb__347) dtb__348)
  | Frontend_dAst.C_Pat_PWild (dtb__349) -> ((mc0).f_PatAlg_paWild dtb__349)
  | Frontend_dAst.C_Pat_PVar (dtb__350, dtb__351) -> (((mc0).f_PatAlg_paVar dtb__350) dtb__351)
  | _ -> failwith "DT: impossible branch"
))
# 461 "Vuna/Compiler/Frontend/AstWalk.vuna"
and v_foldPatAlgList = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__352, dtb__353) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) dtb__352)) (fun (p2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((v_foldPatAlgList mc0) dtb__353)) (fun (rest2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 468 "Vuna/Compiler/Frontend/AstWalk.vuna"
and v_foldPatAlgFields = (fun (mc0 : t_PatAlg) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__354, dtb__355) -> ((Base_dCheck.v_bind ((v_foldPatAlg mc0) (B_dData_dTuple_dOps.v_secondOf dtb__354))) (fun (p2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((v_foldPatAlgFields mc0) dtb__355)) (fun (rest2 : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__354); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf p2) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapPatList = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__356, dtb__357) -> ((Base_dCheck.v_bind (mc0 dtb__356)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapPatList mc0) dtb__357)) (fun (rest2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapPatFields = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> ((Base_dCheck.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__358))) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind ((v_mapPatFields mc0) dtb__359)) (fun (rest2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__358); B_dData_dTuple.f_Tuple2_t2_u1 = p2 }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapPat = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__360, dtb__361, dtb__362) -> ((Base_dCheck.v_bind ((v_mapPatFields mc0) dtb__361)) (fun (fields2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PRecord (dtb__360, fields2, dtb__362))))))
  | Frontend_dAst.C_Pat_PCon (dtb__363, dtb__364, dtb__365) -> ((Base_dCheck.v_bind ((v_mapPatList mc0) dtb__364)) (fun (pats2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon (dtb__363, pats2, dtb__365))))))
  | Frontend_dAst.C_Pat_PAs (dtb__366, dtb__367, dtb__368) -> ((Base_dCheck.v_bind (mc0 dtb__367)) (fun (inner2 : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PAs (dtb__366, inner2, dtb__368))))))
  | Frontend_dAst.C_Pat_PStr (dtb__369, dtb__370) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__371, dtb__372) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PWild (dtb__373) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PVar (dtb__374, dtb__375) -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 533 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapCtors = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> ((Base_dCheck.v_bind (mc0 (dtb__376).Frontend_dAst.f_Ctor_ctorType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapCtors mc0) dtb__377)) (fun (rest2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Ctor_ctorName = (dtb__376).Frontend_dAst.f_Ctor_ctorName; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = (dtb__376).Frontend_dAst.f_Ctor_ctorArity; Frontend_dAst.f_Ctor_ctorRef = (dtb__376).Frontend_dAst.f_Ctor_ctorRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapFields = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> ((Base_dCheck.v_bind (mc0 (dtb__378).Frontend_dAst.f_Field_fieldType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFields mc0) dtb__379)) (fun (rest2 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Field_fieldName = (dtb__378).Frontend_dAst.f_Field_fieldName; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = (dtb__378).Frontend_dAst.f_Field_fieldRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClassMethods = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse mc0) (dtb__380).Frontend_dAst.f_ClassMethod_classMethodCtx)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 (dtb__380).Frontend_dAst.f_ClassMethod_classMethodType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapClassMethods mc0) dtb__381)) (fun (rest2 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_ClassMethod_classMethodName = (dtb__380).Frontend_dAst.f_ClassMethod_classMethodName; Frontend_dAst.f_ClassMethod_classMethodCtx = ctx2; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = (dtb__380).Frontend_dAst.f_ClassMethod_classMethodRef }, rest2))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClassParams = (fun (mc0 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> ((Base_dCheck.v_bind (mc0 dtb__382)) (fun (p2 : Frontend_dAst.t_ClassParam) -> ((Base_dCheck.v_bind ((v_mapClassParams mc0) dtb__383)) (fun (rest2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDeclsWith = (fun (mc0 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiagnostic.t_Check) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> ((Base_dCheck.v_bind (mc0 dtb__384)) (fun (d2 : Frontend_dAst.t_Decl) -> ((Base_dCheck.v_bind ((v_mapDeclsWith mc0) dtb__385)) (fun (rest2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (d2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 503 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapDeclWith = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiagnostic.t_Check) (mc2 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiagnostic.t_Check) (mc3 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiagnostic.t_Check) (mc4 : Frontend_dAst.t_Decl) -> (match mc4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__386, dtb__387, dtb__388, dtb__389) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__386)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__387)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapDeclsWith mc2) dtb__388)) (fun (methods2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, methods2, dtb__389))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__390, dtb__391, dtb__392, dtb__393, dtb__394) -> ((Base_dCheck.v_bind ((v_mapClassParams mc3) dtb__391)) (fun (params2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__392)) (fun (supers2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((v_mapClassMethods mc0) dtb__393)) (fun (methods2 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (dtb__390, params2, supers2, methods2, dtb__394))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__395, dtb__396, dtb__397, dtb__398, dtb__399, dtb__400, dtb__401) -> ((Base_dCheck.v_bind ((v_mapFields mc0) dtb__397)) (fun (fields2 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dtb__395, dtb__396, fields2, dtb__398, dtb__399, dtb__400, dtb__401))))))
  | Frontend_dAst.C_Decl_DFun (dtb__402, dtb__403, dtb__404, dtb__405) -> ((Base_dCheck.v_bind ((v_mapPatList mc1) dtb__403)) (fun (pats2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__404)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__402, pats2, body2, dtb__405))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__406, dtb__407, dtb__408, dtb__409) -> ((Base_dCheck.v_bind ((v_mapExprList mc0) dtb__407)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (mc0 dtb__408)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__406, ctx2, ty2, dtb__409))))))))
  | Frontend_dAst.C_Decl_DExtern (dtb__410, dtb__411, dtb__412, dtb__413) -> ((Base_dCheck.v_bind (mc0 dtb__412)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DExtern (dtb__410, dtb__411, ty2, dtb__413))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__414, dtb__415, dtb__416) -> ((Base_dCheck.v_bind (mc0 dtb__415)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (dtb__414, ty2, dtb__416))))))
  | Frontend_dAst.C_Decl_DData (dtb__417, dtb__418, dtb__419, dtb__420, dtb__421, dtb__422, dtb__423, dtb__424, dtb__425, dtb__426) -> ((Base_dCheck.v_bind (mc0 dtb__419)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapCtors mc0) dtb__420)) (fun (ctors2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dtb__417, dtb__418, kind2, ctors2, dtb__421, dtb__422, dtb__423, dtb__424, dtb__425, dtb__426))))))))
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapScopedAltsPat = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__427, dtb__428) -> ((Base_dCheck.v_bind (mc1 (dtb__427).Frontend_dAst.f_Alt_altPat)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__429; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__430 } -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append dtb__430) mc2)) (dtb__427).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__428)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__429; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__427).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExprList = (fun (f : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (scope : string B_dData_dList.t_List) (es : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((v_mapExprList (f scope)) es))

# 668 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_sameScope = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__431, dtb__432) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__431 }, ((v_sameScope mc0) dtb__432)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_patBinders = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__433, dtb__434, dtb__435) -> ((B_dData_dList.v_concatMap (fun (field : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinders (B_dData_dTuple_dOps.v_secondOf (Obj.magic field))))) dtb__434)
  | Frontend_dAst.C_Pat_PStr (dtb__436, dtb__437) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__438, dtb__439) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__440, dtb__441, dtb__442) -> ((B_dData_dList.v_concatMap v_patBinders) dtb__441)
  | Frontend_dAst.C_Pat_PWild (dtb__443) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__444, dtb__445, dtb__446) -> (B_dData_dList.C_List__x58__x58_ (dtb__444, (v_patBinders dtb__445)))
  | Frontend_dAst.C_Pat_PVar (dtb__447, dtb__448) -> (B_dData_dList.C_List__x58__x58_ (dtb__447, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapScopedAlts = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__449, dtb__450) -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append (v_patBinders (dtb__449).Frontend_dAst.f_Alt_altPat)) mc1)) (dtb__449).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedAlts mc0) mc1) dtb__450)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__449).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__449).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExpr = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__451, dtb__452) -> (Base_dDiagnostic.v_icInternal "mapScopedExpr: caller must handle EDo")
  | Frontend_dAst.C_Expr_ELet (dtb__453, dtb__454, dtb__455, dtb__456) -> (Base_dDiagnostic.v_icInternal "mapScopedExpr: caller must handle ELet")
  | Frontend_dAst.C_Expr_EInterp (dtb__457, dtb__458) -> ((Base_dCheck.v_bind ((v_mapInterpExpr (mc0 mc1)) dtb__457)) (fun (ps : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (ps, dtb__458))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__459, dtb__460, dtb__461) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__459)) (fun (b : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__460)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (b, fs, dtb__461))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__462, dtb__463, dtb__464) -> ((Base_dCheck.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__463)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__462, fs, dtb__464))))))
  | Frontend_dAst.C_Expr_EField (dtb__465, dtb__466, dtb__467) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__465)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (b, dtb__466, dtb__467))))))
  | Frontend_dAst.C_Expr_EIf (dtb__468, dtb__469, dtb__470, dtb__471) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__468)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__469)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__470)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__471))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__472, dtb__473, dtb__474) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__472)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedAlts mc0) mc1) dtb__473)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__474))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__475, dtb__476, dtb__477, dtb__478, dtb__479, dtb__480) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__478)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((mc0 (B_dData_dList.C_List__x58__x58_ (dtb__475, mc1))) dtb__479)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__475, dtb__476, dtb__477, dom2, cod2, dtb__480))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__481, dtb__482, dtb__483) -> ((Base_dCheck.v_bind ((mc0 mc1) dtb__481)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_mapScopedExprList mc0) mc1) dtb__482)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__483))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__484, dtb__485, dtb__486) -> ((Base_dCheck.v_bind ((mc0 ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__484)) mc1)) dtb__485)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__484, b, dtb__486))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__487, dtb__488) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__487, dtb__488))))
  | Frontend_dAst.C_Expr_EStr (dtb__489, dtb__490) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__489, dtb__490))))
  | Frontend_dAst.C_Expr_EInt (dtb__491, dtb__492) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__491, dtb__492))))
  | Frontend_dAst.C_Expr_EVar (dtb__493, dtb__494) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__493, dtb__494))))
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExprPat = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiagnostic.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) -> (match mc3 with
  | Frontend_dAst.C_Expr_ECase (dtb__495, dtb__496, dtb__497) -> ((Base_dCheck.v_bind ((mc0 mc2) dtb__495)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__496)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__497))))))))
  | _ -> (((v_mapScopedExpr mc0) mc2) mc3)
))

# 663 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_scopedAlts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__498, dtb__499) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (v_patBinders (dtb__498).Frontend_dAst.f_Alt_altPat)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__498).Frontend_dAst.f_Alt_altBody }, ((v_scopedAlts mc0) dtb__499)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_scopedExprChildren = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__500, dtb__501) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) ((v_interpExprsOnto dtb__500) B_dData_dList.C_List_Nil))))
  | Frontend_dAst.C_Expr_EDo (dtb__502, dtb__503) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__504, dtb__505, dtb__506) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__504, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__505))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__507, dtb__508, dtb__509) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__508))))
  | Frontend_dAst.C_Expr_EField (dtb__510, dtb__511, dtb__512) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__510, B_dData_dList.C_List_Nil)))))
  | Frontend_dAst.C_Expr_EIf (dtb__513, dtb__514, dtb__515, dtb__516) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__513, (B_dData_dList.C_List__x58__x58_ (dtb__514, (B_dData_dList.C_List__x58__x58_ (dtb__515, B_dData_dList.C_List_Nil)))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__517, dtb__518, dtb__519) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__517 }, ((v_scopedAlts mc0) dtb__518)))))
  | Frontend_dAst.C_Expr_ELet (dtb__520, dtb__521, dtb__522, dtb__523) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__524, dtb__525, dtb__526, dtb__527, dtb__528, dtb__529) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__527 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__524, mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__528 }, B_dData_dList.C_List_Nil))))))
  | Frontend_dAst.C_Expr_EApp (dtb__530, dtb__531, dtb__532) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__530, dtb__531)))))
  | Frontend_dAst.C_Expr_ELam (dtb__533, dtb__534, dtb__535) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__533)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__534 }, B_dData_dList.C_List_Nil))))
  | Frontend_dAst.C_Expr_EFloat (dtb__536, dtb__537) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EStr (dtb__538, dtb__539) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EInt (dtb__540, dtb__541) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EVar (dtb__542, dtb__543) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paVar = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__544; f_PatAlg_paWild = dtb__545; f_PatAlg_paInt = dtb__546; f_PatAlg_paStr = dtb__547; f_PatAlg_paAs = dtb__548; f_PatAlg_paCon = dtb__549; f_PatAlg_paRecord = dtb__550 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paWild = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__551; f_PatAlg_paWild = dtb__552; f_PatAlg_paInt = dtb__553; f_PatAlg_paStr = dtb__554; f_PatAlg_paAs = dtb__555; f_PatAlg_paCon = dtb__556; f_PatAlg_paRecord = dtb__557 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paInt = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__558; f_PatAlg_paWild = dtb__559; f_PatAlg_paInt = dtb__560; f_PatAlg_paStr = dtb__561; f_PatAlg_paAs = dtb__562; f_PatAlg_paCon = dtb__563; f_PatAlg_paRecord = dtb__564 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paStr = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__565; f_PatAlg_paWild = dtb__566; f_PatAlg_paInt = dtb__567; f_PatAlg_paStr = dtb__568; f_PatAlg_paAs = dtb__569; f_PatAlg_paCon = dtb__570; f_PatAlg_paRecord = dtb__571 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paAs = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__572; f_PatAlg_paWild = dtb__573; f_PatAlg_paInt = dtb__574; f_PatAlg_paStr = dtb__575; f_PatAlg_paAs = dtb__576; f_PatAlg_paCon = dtb__577; f_PatAlg_paRecord = dtb__578 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paCon = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__579; f_PatAlg_paWild = dtb__580; f_PatAlg_paInt = dtb__581; f_PatAlg_paStr = dtb__582; f_PatAlg_paAs = dtb__583; f_PatAlg_paCon = dtb__584; f_PatAlg_paRecord = dtb__585 } -> dtb__584
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paRecord = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__586; f_PatAlg_paWild = dtb__587; f_PatAlg_paInt = dtb__588; f_PatAlg_paStr = dtb__589; f_PatAlg_paAs = dtb__590; f_PatAlg_paCon = dtb__591; f_PatAlg_paRecord = dtb__592 } -> dtb__592
  | _ -> failwith "DT: impossible branch"
))
