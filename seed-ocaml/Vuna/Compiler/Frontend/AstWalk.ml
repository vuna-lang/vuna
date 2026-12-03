open Vuna_runtime
type t_PatAlg = { f_PatAlg_paVar : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paWild : (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paInt : (int) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paStr : (string) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paAs : (string) -> ((Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paCon : (string) -> ((Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check; f_PatAlg_paRecord : (string) -> (((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Frontend_dAst.t_NodeRef) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check }

# 52 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingSigExprs = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (B_dData_dList.C_List__x58__x58_ ((dtb__0).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_clauseExprs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1, dtb__2) -> (B_dData_dList.C_List__x58__x58_ ((dtb__1).Frontend_dAst.f_LocalClause_lcBody, (v_clauseExprs dtb__2)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingValueExprs = (fun (mc0 : Frontend_dAst.t_BindingValue) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__3) -> (v_clauseExprs dtb__3)
  | Frontend_dAst.C_BindingValue_BVal (dtb__4) -> (B_dData_dList.C_List__x58__x58_ (dtb__4, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_bindingExprs = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> ((B_dData_dList.v_append (v_bindingValueExprs (dtb__5).Frontend_dAst.f_Binding_bindValue)) ((B_dData_dList.v_append (v_bindingSigExprs (dtb__5).Frontend_dAst.f_Binding_bindSig)) (v_bindingExprs dtb__6)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_doStmtExprs = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__7 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__9, dtb__10, dtb__11) -> (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_doStmtExprs dtb__8)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__12, dtb__13) -> (B_dData_dList.C_List__x58__x58_ (dtb__12, (v_doStmtExprs dtb__8)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__14, dtb__15) -> ((B_dData_dList.v_append (v_bindingExprs dtb__14)) (v_doStmtExprs dtb__8))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_interpExprs = (fun (mc0 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (match dtb__16 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__18) -> (v_interpExprs dtb__17)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__19) -> (B_dData_dList.C_List__x58__x58_ (dtb__19, (v_interpExprs dtb__17)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprChildren = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInterp (dtb__20, dtb__21) -> (v_interpExprs dtb__20)
  | Frontend_dAst.C_Expr_EDo (dtb__22, dtb__23) -> (v_doStmtExprs dtb__22)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__24, dtb__25, dtb__26) -> (B_dData_dList.C_List__x58__x58_ (dtb__24, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__25)))
  | Frontend_dAst.C_Expr_ERecord (dtb__27, dtb__28, dtb__29) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__28)
  | Frontend_dAst.C_Expr_EField (dtb__30, dtb__31, dtb__32) -> (B_dData_dList.C_List__x58__x58_ (dtb__30, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EIf (dtb__33, dtb__34, dtb__35, dtb__36) -> (B_dData_dList.C_List__x58__x58_ (dtb__33, (B_dData_dList.C_List__x58__x58_ (dtb__34, (B_dData_dList.C_List__x58__x58_ (dtb__35, B_dData_dList.C_List_Nil))))))
  | Frontend_dAst.C_Expr_ECase (dtb__37, dtb__38, dtb__39) -> (B_dData_dList.C_List__x58__x58_ (dtb__37, ((B_dData_dList.v_map Frontend_dAst.v_altBody) dtb__38)))
  | Frontend_dAst.C_Expr_ELet (dtb__40, dtb__41, dtb__42, dtb__43) -> ((B_dData_dList.v_append (v_bindingExprs dtb__40)) (B_dData_dList.C_List__x58__x58_ (dtb__41, B_dData_dList.C_List_Nil)))
  | Frontend_dAst.C_Expr_EPi (dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49) -> (B_dData_dList.C_List__x58__x58_ (dtb__47, (B_dData_dList.C_List__x58__x58_ (dtb__48, B_dData_dList.C_List_Nil))))
  | Frontend_dAst.C_Expr_EApp (dtb__50, dtb__51, dtb__52) -> (B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51))
  | Frontend_dAst.C_Expr_ELam (dtb__53, dtb__54, dtb__55) -> (B_dData_dList.C_List__x58__x58_ (dtb__54, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EFloat (dtb__56, dtb__57) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__58, dtb__59) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EInt (dtb__60, dtb__61) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EVar (dtb__62, dtb__63) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_ctorTypes = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (B_dData_dList.C_List__x58__x58_ ((dtb__64).Frontend_dAst.f_Ctor_ctorType, (v_ctorTypes dtb__65)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_fieldTypes = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (B_dData_dList.C_List__x58__x58_ ((dtb__66).Frontend_dAst.f_Field_fieldType, (v_fieldTypes dtb__67)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_classMethodTypes = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (B_dData_dList.C_List__x58__x58_ ((dtb__68).Frontend_dAst.f_ClassMethod_classMethodType, (v_classMethodTypes dtb__69)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_paramKindExprs = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match (dtb__70).Frontend_dAst.f_ClassParam_classParamKind with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_paramKindExprs dtb__71)
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (B_dData_dList.C_List__x58__x58_ (dtb__72, (v_paramKindExprs dtb__71)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_patChildren = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__73, dtb__74, dtb__75) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__74)
  | Frontend_dAst.C_Pat_PStr (dtb__76, dtb__77) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__78, dtb__79) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__80, dtb__81, dtb__82) -> dtb__81
  | Frontend_dAst.C_Pat_PWild (dtb__83) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__84, dtb__85, dtb__86) -> (B_dData_dList.C_List__x58__x58_ (dtb__85, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PVar (dtb__87, dtb__88) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_clausePats = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> ((B_dData_dList.v_append (dtb__89).Frontend_dAst.f_LocalClause_lcPats) (v_clausePats dtb__90))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_bindingValuePats = (fun (mc0 : Frontend_dAst.t_BindingValue) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__91) -> (v_clausePats dtb__91)
  | Frontend_dAst.C_BindingValue_BVal (dtb__92) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_bindingPats = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((dtb__93).Frontend_dAst.f_Binding_bindPat, (v_bindingValuePats (dtb__93).Frontend_dAst.f_Binding_bindValue)))) (v_bindingPats dtb__94))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_doStmtPats = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__97, dtb__98, dtb__99) -> (B_dData_dList.C_List__x58__x58_ (dtb__97, (v_doStmtPats dtb__96)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__100, dtb__101) -> (v_doStmtPats dtb__96)
  | Frontend_dAst.C_DoStmt_DLet (dtb__102, dtb__103) -> ((B_dData_dList.v_append (v_bindingPats dtb__102)) (v_doStmtPats dtb__96))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_altPatOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altPat)

# 105 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_exprPats = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInterp (dtb__104, dtb__105) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EDo (dtb__106, dtb__107) -> (v_doStmtPats dtb__106)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__108, dtb__109, dtb__110) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_ERecord (dtb__111, dtb__112, dtb__113) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EField (dtb__114, dtb__115, dtb__116) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EIf (dtb__117, dtb__118, dtb__119, dtb__120) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_ECase (dtb__121, dtb__122, dtb__123) -> ((B_dData_dList.v_map v_altPatOf) dtb__122)
  | Frontend_dAst.C_Expr_ELet (dtb__124, dtb__125, dtb__126, dtb__127) -> (v_bindingPats dtb__124)
  | Frontend_dAst.C_Expr_EPi (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EApp (dtb__134, dtb__135, dtb__136) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_ELam (dtb__137, dtb__138, dtb__139) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EFloat (dtb__140, dtb__141) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__142, dtb__143) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EInt (dtb__144, dtb__145) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EVar (dtb__146, dtb__147) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_declExprs = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__148, dtb__149, dtb__150, dtb__151) -> ((B_dData_dList.v_append ((B_dData_dList.v_append dtb__148) (B_dData_dList.C_List__x58__x58_ (dtb__149, B_dData_dList.C_List_Nil)))) ((B_dData_dList.v_concatMap v_declExprs) dtb__150))
  | Frontend_dAst.C_Decl_DClass (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (v_paramKindExprs dtb__153)) dtb__154)) (v_classMethodTypes dtb__155))
  | Frontend_dAst.C_Decl_DRecord (dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163) -> (v_fieldTypes dtb__159)
  | Frontend_dAst.C_Decl_DFun (dtb__164, dtb__165, dtb__166, dtb__167) -> (B_dData_dList.C_List__x58__x58_ (dtb__166, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__168, dtb__169, dtb__170, dtb__171) -> ((B_dData_dList.v_append dtb__169) (B_dData_dList.C_List__x58__x58_ (dtb__170, B_dData_dList.C_List_Nil)))
  | Frontend_dAst.C_Decl_DExtern (dtb__172, dtb__173, dtb__174, dtb__175) -> (B_dData_dList.C_List__x58__x58_ (dtb__174, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__176, dtb__177, dtb__178) -> (B_dData_dList.C_List__x58__x58_ (dtb__177, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> (B_dData_dList.C_List__x58__x58_ (dtb__181, (v_ctorTypes dtb__182)))
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_declPats = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__189, dtb__190, dtb__191, dtb__192, dtb__193) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__194, dtb__195, dtb__196, dtb__197, dtb__198, dtb__199, dtb__200) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__201, dtb__202, dtb__203, dtb__204) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DExtern (dtb__205, dtb__206, dtb__207, dtb__208) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__209, dtb__210, dtb__211) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, dtb__219, dtb__220, dtb__221) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DInstance (dtb__222, dtb__223, dtb__224, dtb__225) -> ((B_dData_dList.v_concatMap v_declPats) dtb__224)
  | Frontend_dAst.C_Decl_DFun (dtb__226, dtb__227, dtb__228, dtb__229) -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_walkFuel = 1000000

# 177 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldExprWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> ((((v_foldExprWork (fuel - 1)) f) ((f acc) dtb__230)) ((B_dData_dList.v_append (v_exprChildren dtb__230)) dtb__231))
  | _ -> failwith "DT: impossible branch"
)))

# 174 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldExpr = (fun f acc (e : Frontend_dAst.t_Expr) -> ((((v_foldExprWork v_walkFuel) f) acc) (B_dData_dList.C_List__x58__x58_ (e, B_dData_dList.C_List_Nil))))

# 189 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldPatWork = (fun (fuel : int) f acc (work : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__232, dtb__233) -> ((((v_foldPatWork (fuel - 1)) f) ((f acc) dtb__232)) ((B_dData_dList.v_append (v_patChildren dtb__232)) dtb__233))
  | _ -> failwith "DT: impossible branch"
)))

# 186 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldPat = (fun f acc (p : Frontend_dAst.t_Pat) -> ((((v_foldPatWork v_walkFuel) f) acc) (B_dData_dList.C_List__x58__x58_ (p, B_dData_dList.C_List_Nil))))

# 205 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldExprPatWork = (fun (fuel : int) f g acc (work : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (let acc1 = ((f acc) dtb__234) in (let acc2 = ((((v_foldPatWork fuel) g) acc1) (v_exprPats dtb__234)) in (((((v_foldExprPatWork (fuel - 1)) f) g) acc2) ((B_dData_dList.v_append (v_exprChildren dtb__234)) dtb__235))))
  | _ -> failwith "DT: impossible branch"
)))

# 198 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_foldDecl = (fun f g acc (d : Frontend_dAst.t_Decl) -> (let accPats = ((((v_foldPatWork v_walkFuel) g) acc) (v_declPats d)) in (((((v_foldExprPatWork v_walkFuel) f) g) accPats) (v_declExprs d))))

# 263 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapExprList = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__236, dtb__237) -> ((Base_dCommon.v_bind (mc0 dtb__236)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapExprList mc0) dtb__237)) (fun (rest2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (e2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingSigExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> ((Base_dCommon.v_bind (mc0 (dtb__238).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigType = ty2; Frontend_dAst.f_BindingSig_sigRef = (dtb__238).Frontend_dAst.f_BindingSig_sigRef }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClauseExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> ((Base_dCommon.v_bind (mc0 (dtb__239).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapClauseExpr mc0) dtb__240)) (fun (rest2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = (dtb__239).Frontend_dAst.f_LocalClause_lcPats; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (dtb__239).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (dtb__239).Frontend_dAst.f_LocalClause_lcHead }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingValueExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_BindingValue) -> (match mc1 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__241) -> ((Base_dCommon.v_bind ((v_mapClauseExpr mc0) dtb__241)) (fun (cls2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cls2))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__242) -> ((Base_dCommon.v_bind (mc0 dtb__242)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingOneExpr = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCommon.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = (b).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))

# 270 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapBindingExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__243, dtb__244) -> ((Base_dCommon.v_bind ((v_mapBindingOneExpr mc0) dtb__243)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind ((v_mapBindingExpr mc0) dtb__244)) (fun (rest2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (b2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapAltExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> ((Base_dCommon.v_bind (mc0 (dtb__245).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapAltExpr mc0) dtb__246)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__245).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__245).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapFieldExprs = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> ((Base_dCommon.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__247))) (fun (v2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapFieldExprs mc0) dtb__248)) (fun (rest2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__247); B_dData_dTuple.f_Tuple2_t2_u1 = v2 }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_DoStmt) -> (match mc1 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__249, dtb__250) -> ((Base_dCommon.v_bind ((v_mapBindingExpr mc0) dtb__249)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__250))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__251, dtb__252) -> ((Base_dCommon.v_bind (mc0 dtb__251)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__252))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__253, dtb__254, dtb__255) -> ((Base_dCommon.v_bind (mc0 dtb__254)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__253, e2, dtb__255))))))
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__256, dtb__257) -> ((Base_dCommon.v_bind ((v_mapOneDoStmtExpr mc0) dtb__256)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCommon.v_bind ((v_mapDoStmtExpr mc0) dtb__257)) (fun (rest2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (s2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_InterpPart) -> (match mc1 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__258) -> ((Base_dCommon.v_bind (mc0 dtb__258)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPHole (e2))))))
  | Frontend_dAst.C_InterpPart_IPText (dtb__259) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_InterpPart_IPText (dtb__259))))
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapInterpExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> ((Base_dCommon.v_bind ((v_mapOneInterpExpr mc0) dtb__260)) (fun (p2 : Frontend_dAst.t_InterpPart) -> ((Base_dCommon.v_bind ((v_mapInterpExpr mc0) dtb__261)) (fun (rest2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapExpr = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__262, dtb__263) -> ((Base_dCommon.v_bind ((v_mapInterpExpr mc0) dtb__262)) (fun (parts2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (parts2, dtb__263))))))
  | Frontend_dAst.C_Expr_EDo (dtb__264, dtb__265) -> ((Base_dCommon.v_bind ((v_mapDoStmtExpr mc0) dtb__264)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__265))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__266, dtb__267, dtb__268) -> ((Base_dCommon.v_bind (mc0 dtb__266)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapFieldExprs mc0) dtb__267)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__268))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__269, dtb__270, dtb__271) -> ((Base_dCommon.v_bind ((v_mapFieldExprs mc0) dtb__270)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__269, fields2, dtb__271))))))
  | Frontend_dAst.C_Expr_EField (dtb__272, dtb__273, dtb__274) -> ((Base_dCommon.v_bind (mc0 dtb__272)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__273, dtb__274))))))
  | Frontend_dAst.C_Expr_EIf (dtb__275, dtb__276, dtb__277, dtb__278) -> ((Base_dCommon.v_bind (mc0 dtb__275)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (mc0 dtb__276)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (mc0 dtb__277)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__278))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__279, dtb__280, dtb__281) -> ((Base_dCommon.v_bind (mc0 dtb__279)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapAltExpr mc0) dtb__280)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__281))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__282, dtb__283, dtb__284, dtb__285) -> ((Base_dCommon.v_bind ((v_mapBindingExpr mc0) dtb__282)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (mc0 dtb__283)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__284, dtb__285))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, dtb__289, dtb__290, dtb__291) -> ((Base_dCommon.v_bind (mc0 dtb__289)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (mc0 dtb__290)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, dom2, cod2, dtb__291))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__292, dtb__293, dtb__294) -> ((Base_dCommon.v_bind (mc0 dtb__292)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapExprList mc0) dtb__293)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__294))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__295, dtb__296, dtb__297) -> ((Base_dCommon.v_bind (mc0 dtb__296)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__295, body2, dtb__297))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__298, dtb__299) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EStr (dtb__300, dtb__301) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EInt (dtb__302, dtb__303) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Expr_EVar (dtb__304, dtb__305) -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapBindingOneExprPat = (fun (f : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (g : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (g (b).Frontend_dAst.f_Binding_bindPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCommon.v_bind ((v_mapBindingValueExpr f) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCommon.v_bind ((v_mapBindingSigExpr f) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ({ Frontend_dAst.f_Binding_bindPat = pat2; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef })))))))))

# 353 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapBindingExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> ((Base_dCommon.v_bind (((v_mapBindingOneExprPat mc0) mc1) dtb__306)) (fun (b2 : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__307)) (fun (rest2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (b2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapAltExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> ((Base_dCommon.v_bind (mc1 (dtb__308).Frontend_dAst.f_Alt_altPat)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCommon.v_bind (mc0 (dtb__308).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_mapAltExprPat mc0) mc1) dtb__309)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat2; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__308).Frontend_dAst.f_Alt_altRef }, rest2))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapOneDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__310, dtb__311) -> ((Base_dCommon.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__310)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (binds2, dtb__311))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__312, dtb__313) -> ((Base_dCommon.v_bind (mc0 dtb__312)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__313))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__314, dtb__315, dtb__316) -> ((Base_dCommon.v_bind (mc1 dtb__314)) (fun (pat2 : Frontend_dAst.t_Pat) -> ((Base_dCommon.v_bind (mc0 dtb__315)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (pat2, e2, dtb__316))))))))
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDoStmtExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__317, dtb__318) -> ((Base_dCommon.v_bind (((v_mapOneDoStmtExprPat mc0) mc1) dtb__317)) (fun (s2 : Frontend_dAst.t_DoStmt) -> ((Base_dCommon.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__318)) (fun (rest2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (s2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapExprPat = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__319, dtb__320) -> ((Base_dCommon.v_bind (((v_mapDoStmtExprPat mc0) mc1) dtb__319)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__320))))))
  | Frontend_dAst.C_Expr_ECase (dtb__321, dtb__322, dtb__323) -> ((Base_dCommon.v_bind (mc0 dtb__321)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_mapAltExprPat mc0) mc1) dtb__322)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__323))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__324, dtb__325, dtb__326, dtb__327) -> ((Base_dCommon.v_bind (((v_mapBindingExprPat mc0) mc1) dtb__324)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (mc0 dtb__325)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__326, dtb__327))))))))
  | _ -> ((v_mapExpr mc0) mc2)
))

# 402 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_foldPatAlg = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__328, dtb__329, dtb__330) -> ((Base_dCommon.v_bind ((v_foldPatAlgFields mc0) dtb__329)) (fun (fs : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((mc0).f_PatAlg_paRecord dtb__328) fs) dtb__330)))
  | Frontend_dAst.C_Pat_PCon (dtb__331, dtb__332, dtb__333) -> ((Base_dCommon.v_bind ((v_foldPatAlgList mc0) dtb__332)) (fun (ps : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((mc0).f_PatAlg_paCon dtb__331) ps) dtb__333)))
  | Frontend_dAst.C_Pat_PAs (dtb__334, dtb__335, dtb__336) -> ((Base_dCommon.v_bind ((v_foldPatAlg mc0) dtb__335)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((((mc0).f_PatAlg_paAs dtb__334) p) dtb__336)))
  | Frontend_dAst.C_Pat_PStr (dtb__337, dtb__338) -> (((mc0).f_PatAlg_paStr dtb__337) dtb__338)
  | Frontend_dAst.C_Pat_PInt (dtb__339, dtb__340) -> (((mc0).f_PatAlg_paInt dtb__339) dtb__340)
  | Frontend_dAst.C_Pat_PWild (dtb__341) -> ((mc0).f_PatAlg_paWild dtb__341)
  | Frontend_dAst.C_Pat_PVar (dtb__342, dtb__343) -> (((mc0).f_PatAlg_paVar dtb__342) dtb__343)
  | _ -> failwith "DT: impossible branch"
))
# 414 "Vuna/Compiler/Frontend/AstWalk.vuna"
and v_foldPatAlgList = (fun (mc0 : t_PatAlg) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> ((Base_dCommon.v_bind ((v_foldPatAlg mc0) dtb__344)) (fun (p2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((v_foldPatAlgList mc0) dtb__345)) (fun (rest2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 421 "Vuna/Compiler/Frontend/AstWalk.vuna"
and v_foldPatAlgFields = (fun (mc0 : t_PatAlg) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> ((Base_dCommon.v_bind ((v_foldPatAlg mc0) (B_dData_dTuple_dOps.v_secondOf dtb__346))) (fun (p2 : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((v_foldPatAlgFields mc0) dtb__347)) (fun (rest2 : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__346); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf p2) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapPatList = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> ((Base_dCommon.v_bind (mc0 dtb__348)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCommon.v_bind ((v_mapPatList mc0) dtb__349)) (fun (rest2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapPatFields = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__350, dtb__351) -> ((Base_dCommon.v_bind (mc0 (B_dData_dTuple_dOps.v_secondOf dtb__350))) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCommon.v_bind ((v_mapPatFields mc0) dtb__351)) (fun (rest2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__350); B_dData_dTuple.f_Tuple2_t2_u1 = p2 }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapPat = (fun (mc0 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__352, dtb__353, dtb__354) -> ((Base_dCommon.v_bind ((v_mapPatFields mc0) dtb__353)) (fun (fields2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PRecord (dtb__352, fields2, dtb__354))))))
  | Frontend_dAst.C_Pat_PCon (dtb__355, dtb__356, dtb__357) -> ((Base_dCommon.v_bind ((v_mapPatList mc0) dtb__356)) (fun (pats2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PCon (dtb__355, pats2, dtb__357))))))
  | Frontend_dAst.C_Pat_PAs (dtb__358, dtb__359, dtb__360) -> ((Base_dCommon.v_bind (mc0 dtb__359)) (fun (inner2 : Frontend_dAst.t_Pat) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Pat_PAs (dtb__358, inner2, dtb__360))))))
  | Frontend_dAst.C_Pat_PStr (dtb__361, dtb__362) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__363, dtb__364) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PWild (dtb__365) -> (Base_dDiag.C_Check_OkC (mc1))
  | Frontend_dAst.C_Pat_PVar (dtb__366, dtb__367) -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapCtors = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> ((Base_dCommon.v_bind (mc0 (dtb__368).Frontend_dAst.f_Ctor_ctorType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapCtors mc0) dtb__369)) (fun (rest2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Ctor_ctorName = (dtb__368).Frontend_dAst.f_Ctor_ctorName; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = (dtb__368).Frontend_dAst.f_Ctor_ctorArity; Frontend_dAst.f_Ctor_ctorRef = (dtb__368).Frontend_dAst.f_Ctor_ctorRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapFields = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__370, dtb__371) -> ((Base_dCommon.v_bind (mc0 (dtb__370).Frontend_dAst.f_Field_fieldType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapFields mc0) dtb__371)) (fun (rest2 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Field_fieldName = (dtb__370).Frontend_dAst.f_Field_fieldName; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = (dtb__370).Frontend_dAst.f_Field_fieldRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClassMethods = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__372, dtb__373) -> ((Base_dCommon.v_bind (mc0 (dtb__372).Frontend_dAst.f_ClassMethod_classMethodType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapClassMethods mc0) dtb__373)) (fun (rest2 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_ClassMethod_classMethodName = (dtb__372).Frontend_dAst.f_ClassMethod_classMethodName; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = (dtb__372).Frontend_dAst.f_ClassMethod_classMethodRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapClassParams = (fun (mc0 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> ((Base_dCommon.v_bind (mc0 dtb__374)) (fun (p2 : Frontend_dAst.t_ClassParam) -> ((Base_dCommon.v_bind ((v_mapClassParams mc0) dtb__375)) (fun (rest2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapDeclsWith = (fun (mc0 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiag.t_Check) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> ((Base_dCommon.v_bind (mc0 dtb__376)) (fun (d2 : Frontend_dAst.t_Decl) -> ((Base_dCommon.v_bind ((v_mapDeclsWith mc0) dtb__377)) (fun (rest2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (d2, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapDeclWith = (fun (mc0 : (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> Frontend_dAst.t_Pat Base_dDiag.t_Check) (mc2 : (Frontend_dAst.t_Decl) -> Frontend_dAst.t_Decl Base_dDiag.t_Check) (mc3 : (Frontend_dAst.t_ClassParam) -> Frontend_dAst.t_ClassParam Base_dDiag.t_Check) (mc4 : Frontend_dAst.t_Decl) -> (match mc4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__378, dtb__379, dtb__380, dtb__381) -> ((Base_dCommon.v_bind ((v_mapExprList mc0) dtb__378)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCommon.v_bind (mc0 dtb__379)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapDeclsWith mc2) dtb__380)) (fun (methods2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, methods2, dtb__381))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__382, dtb__383, dtb__384, dtb__385, dtb__386) -> ((Base_dCommon.v_bind ((v_mapClassParams mc3) dtb__383)) (fun (params2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_mapExprList mc0) dtb__384)) (fun (supers2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_mapClassMethods mc0) dtb__385)) (fun (methods2 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (dtb__382, params2, supers2, methods2, dtb__386))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__387, dtb__388, dtb__389, dtb__390, dtb__391, dtb__392, dtb__393) -> ((Base_dCommon.v_bind ((v_mapFields mc0) dtb__389)) (fun (fields2 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dtb__387, dtb__388, fields2, dtb__390, dtb__391, dtb__392, dtb__393))))))
  | Frontend_dAst.C_Decl_DFun (dtb__394, dtb__395, dtb__396, dtb__397) -> ((Base_dCommon.v_bind ((v_mapPatList mc1) dtb__395)) (fun (pats2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCommon.v_bind (mc0 dtb__396)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__394, pats2, body2, dtb__397))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__398, dtb__399, dtb__400, dtb__401) -> ((Base_dCommon.v_bind ((v_mapExprList mc0) dtb__399)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCommon.v_bind (mc0 dtb__400)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__398, ctx2, ty2, dtb__401))))))))
  | Frontend_dAst.C_Decl_DExtern (dtb__402, dtb__403, dtb__404, dtb__405) -> ((Base_dCommon.v_bind (mc0 dtb__404)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DExtern (dtb__402, dtb__403, ty2, dtb__405))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__406, dtb__407, dtb__408) -> ((Base_dCommon.v_bind (mc0 dtb__407)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (dtb__406, ty2, dtb__408))))))
  | Frontend_dAst.C_Decl_DData (dtb__409, dtb__410, dtb__411, dtb__412, dtb__413, dtb__414, dtb__415, dtb__416, dtb__417, dtb__418) -> ((Base_dCommon.v_bind (mc0 dtb__411)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapCtors mc0) dtb__412)) (fun (ctors2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dtb__409, dtb__410, kind2, ctors2, dtb__413, dtb__414, dtb__415, dtb__416, dtb__417, dtb__418))))))))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapScopedAltsPat = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__419, dtb__420) -> ((Base_dCommon.v_bind (mc1 (dtb__419).Frontend_dAst.f_Alt_altPat)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__421; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__422 } -> ((Base_dCommon.v_bind ((mc0 ((B_dData_dList.v_append dtb__422) mc2)) (dtb__419).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__420)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__421; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__419).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExprList = (fun (f : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (scope : string B_dData_dList.t_List) (es : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((v_mapExprList (f scope)) es))

# 621 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_sameScope = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__423 }, ((v_sameScope mc0) dtb__424)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_patBinders = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__425, dtb__426, dtb__427) -> ((B_dData_dList.v_concatMap (fun (field : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patBinders (B_dData_dTuple_dOps.v_secondOf (Obj.magic field))))) dtb__426)
  | Frontend_dAst.C_Pat_PStr (dtb__428, dtb__429) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__430, dtb__431) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__432, dtb__433, dtb__434) -> ((B_dData_dList.v_concatMap v_patBinders) dtb__433)
  | Frontend_dAst.C_Pat_PWild (dtb__435) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__436, dtb__437, dtb__438) -> (B_dData_dList.C_List__x58__x58_ (dtb__436, (v_patBinders dtb__437)))
  | Frontend_dAst.C_Pat_PVar (dtb__439, dtb__440) -> (B_dData_dList.C_List__x58__x58_ (dtb__439, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Frontend/AstWalk.vuna"
let rec v_mapScopedAlts = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> ((Base_dCommon.v_bind ((mc0 ((B_dData_dList.v_append (v_patBinders (dtb__441).Frontend_dAst.f_Alt_altPat)) mc1)) (dtb__441).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_mapScopedAlts mc0) mc1) dtb__442)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (dtb__441).Frontend_dAst.f_Alt_altPat; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__441).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExpr = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EDo (dtb__443, dtb__444) -> (Base_dDiag.v_icInternal "mapScopedExpr: caller must handle EDo")
  | Frontend_dAst.C_Expr_ELet (dtb__445, dtb__446, dtb__447, dtb__448) -> (Base_dDiag.v_icInternal "mapScopedExpr: caller must handle ELet")
  | Frontend_dAst.C_Expr_EInterp (dtb__449, dtb__450) -> ((Base_dCommon.v_bind ((v_mapInterpExpr (mc0 mc1)) dtb__449)) (fun (ps : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (ps, dtb__450))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__451, dtb__452, dtb__453) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__451)) (fun (b : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__452)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (b, fs, dtb__453))))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__454, dtb__455, dtb__456) -> ((Base_dCommon.v_bind ((v_mapFieldExprs (mc0 mc1)) dtb__455)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__454, fs, dtb__456))))))
  | Frontend_dAst.C_Expr_EField (dtb__457, dtb__458, dtb__459) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__457)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (b, dtb__458, dtb__459))))))
  | Frontend_dAst.C_Expr_EIf (dtb__460, dtb__461, dtb__462, dtb__463) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__460)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__461)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__462)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__463))))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__464, dtb__465, dtb__466) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__464)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_mapScopedAlts mc0) mc1) dtb__465)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__466))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__467, dtb__468, dtb__469, dtb__470, dtb__471, dtb__472) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__470)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((mc0 (B_dData_dList.C_List__x58__x58_ (dtb__467, mc1))) dtb__471)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__467, dtb__468, dtb__469, dom2, cod2, dtb__472))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__473, dtb__474, dtb__475) -> ((Base_dCommon.v_bind ((mc0 mc1) dtb__473)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_mapScopedExprList mc0) mc1) dtb__474)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__475))))))))
  | Frontend_dAst.C_Expr_ELam (dtb__476, dtb__477, dtb__478) -> ((Base_dCommon.v_bind ((mc0 ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__476)) mc1)) dtb__477)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__476, b, dtb__478))))))
  | Frontend_dAst.C_Expr_EFloat (dtb__479, dtb__480) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__479, dtb__480))))
  | Frontend_dAst.C_Expr_EStr (dtb__481, dtb__482) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__481, dtb__482))))
  | Frontend_dAst.C_Expr_EInt (dtb__483, dtb__484) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__483, dtb__484))))
  | Frontend_dAst.C_Expr_EVar (dtb__485, dtb__486) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__485, dtb__486))))
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_mapScopedExprPat = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Expr) -> Frontend_dAst.t_Expr Base_dDiag.t_Check) (mc1 : (Frontend_dAst.t_Pat) -> (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) -> (match mc3 with
  | Frontend_dAst.C_Expr_ECase (dtb__487, dtb__488, dtb__489) -> ((Base_dCommon.v_bind ((mc0 mc2) dtb__487)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((v_mapScopedAltsPat mc0) mc1) mc2) dtb__488)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__489))))))))
  | _ -> (((v_mapScopedExpr mc0) mc2) mc3)
))

# 616 "Vuna/Compiler/Frontend/AstWalk.vuna"
let[@tail_mod_cons] rec v_scopedAlts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__490, dtb__491) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (v_patBinders (dtb__490).Frontend_dAst.f_Alt_altPat)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__490).Frontend_dAst.f_Alt_altBody }, ((v_scopedAlts mc0) dtb__491)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 598 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_scopedExprChildren = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__492, dtb__493) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (v_interpExprs dtb__492))))
  | Frontend_dAst.C_Expr_EDo (dtb__494, dtb__495) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__496, dtb__497, dtb__498) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__496, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__497))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__499, dtb__500, dtb__501) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__500))))
  | Frontend_dAst.C_Expr_EField (dtb__502, dtb__503, dtb__504) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__502, B_dData_dList.C_List_Nil)))))
  | Frontend_dAst.C_Expr_EIf (dtb__505, dtb__506, dtb__507, dtb__508) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__505, (B_dData_dList.C_List__x58__x58_ (dtb__506, (B_dData_dList.C_List__x58__x58_ (dtb__507, B_dData_dList.C_List_Nil)))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__509, dtb__510, dtb__511) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__509 }, ((v_scopedAlts mc0) dtb__510)))))
  | Frontend_dAst.C_Expr_ELet (dtb__512, dtb__513, dtb__514, dtb__515) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__516, dtb__517, dtb__518, dtb__519, dtb__520, dtb__521) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__516, mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__520 }, B_dData_dList.C_List_Nil))))))
  | Frontend_dAst.C_Expr_EApp (dtb__522, dtb__523, dtb__524) -> (B_dData_dMaybe.C_Maybe_Just (((v_sameScope mc0) (B_dData_dList.C_List__x58__x58_ (dtb__522, dtb__523)))))
  | Frontend_dAst.C_Expr_ELam (dtb__525, dtb__526, dtb__527) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__525)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__526 }, B_dData_dList.C_List_Nil))))
  | Frontend_dAst.C_Expr_EFloat (dtb__528, dtb__529) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EStr (dtb__530, dtb__531) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EInt (dtb__532, dtb__533) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Expr_EVar (dtb__534, dtb__535) -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paVar = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__536; f_PatAlg_paWild = dtb__537; f_PatAlg_paInt = dtb__538; f_PatAlg_paStr = dtb__539; f_PatAlg_paAs = dtb__540; f_PatAlg_paCon = dtb__541; f_PatAlg_paRecord = dtb__542 } -> dtb__536
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paWild = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__543; f_PatAlg_paWild = dtb__544; f_PatAlg_paInt = dtb__545; f_PatAlg_paStr = dtb__546; f_PatAlg_paAs = dtb__547; f_PatAlg_paCon = dtb__548; f_PatAlg_paRecord = dtb__549 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paInt = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__550; f_PatAlg_paWild = dtb__551; f_PatAlg_paInt = dtb__552; f_PatAlg_paStr = dtb__553; f_PatAlg_paAs = dtb__554; f_PatAlg_paCon = dtb__555; f_PatAlg_paRecord = dtb__556 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paStr = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__557; f_PatAlg_paWild = dtb__558; f_PatAlg_paInt = dtb__559; f_PatAlg_paStr = dtb__560; f_PatAlg_paAs = dtb__561; f_PatAlg_paCon = dtb__562; f_PatAlg_paRecord = dtb__563 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paAs = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__564; f_PatAlg_paWild = dtb__565; f_PatAlg_paInt = dtb__566; f_PatAlg_paStr = dtb__567; f_PatAlg_paAs = dtb__568; f_PatAlg_paCon = dtb__569; f_PatAlg_paRecord = dtb__570 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paCon = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__571; f_PatAlg_paWild = dtb__572; f_PatAlg_paInt = dtb__573; f_PatAlg_paStr = dtb__574; f_PatAlg_paAs = dtb__575; f_PatAlg_paCon = dtb__576; f_PatAlg_paRecord = dtb__577 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Frontend/AstWalk.vuna"
let v_paRecord = (fun p -> (match p with
  | { f_PatAlg_paVar = dtb__578; f_PatAlg_paWild = dtb__579; f_PatAlg_paInt = dtb__580; f_PatAlg_paStr = dtb__581; f_PatAlg_paAs = dtb__582; f_PatAlg_paCon = dtb__583; f_PatAlg_paRecord = dtb__584 } -> dtb__584
  | _ -> failwith "DT: impossible branch"
))
