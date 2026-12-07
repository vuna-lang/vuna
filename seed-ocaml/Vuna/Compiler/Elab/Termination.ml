open Vuna_runtime
type t_FailCandidate = { f_FailCandidate_fcRank : int; f_FailCandidate_fcPos : int; f_FailCandidate_fcEdges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }

# 18 "Vuna/Compiler/Elab/Termination.vuna"
let v_patsNames = (fun (ps : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) ps))

# 21 "Vuna/Compiler/Elab/Termination.vuna"
let v_altPatOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altPat)

# 24 "Vuna/Compiler/Elab/Termination.vuna"
let v_altBodyOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altBody)

# 125 "Vuna/Compiler/Elab/Termination.vuna"
let v_bindingPatNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 27 "Vuna/Compiler/Elab/Termination.vuna"
let v_stmtBinderNames = (fun (mc0 : Frontend_dAst.t_DoStmt) -> (match mc0 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__0, dtb__1) -> ((B_dData_dList.v_concatMap v_bindingPatNames) dtb__0)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__2, dtb__3) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_DoStmt_DBind (dtb__4, dtb__5, dtb__6) -> (Frontend_dAstWalk.v_patBinders dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Termination.vuna"
let v_bindingBinderNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 32 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_stmtRefsF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__7, dtb__8) -> (((v_exprRefsBindsF (mc0 - 1)) mc1) dtb__7)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__9, dtb__10) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__9)
  | Frontend_dAst.C_DoStmt_DBind (dtb__11, dtb__12, dtb__13) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__12)
  | _ -> failwith "DT: impossible branch"
))
# 37 "Vuna/Compiler/Elab/Termination.vuna"
and v_refsOfStmtsF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_DoStmt Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append (((v_stmtRefsF (mc0 - 1)) mc1) dtb__14)) (((v_refsOfStmtsF (mc0 - 1)) ((B_dData_dList.v_append (v_stmtBinderNames dtb__14)) mc1)) dtb__15)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 50 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBF = (fun (fuel : int) (bound : string Vuna_dCore.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then Vuna_dCore.C_List_Nil else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__16, dtb__17) -> (if ((B_dData_dList.v_memName dtb__16) bound) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (dtb__16, Vuna_dCore.C_List_Nil)))
  | Frontend_dAst.C_Expr_EInt (dtb__18, dtb__19) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__20, dtb__21) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Expr_ELam (dtb__22, dtb__23, dtb__24) -> (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__22)) bound)) dtb__23)
  | Frontend_dAst.C_Expr_EApp (dtb__25, dtb__26, dtb__27) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__25)) ((B_dData_dList.v_concatMap ((v_exprRefsBF (fuel - 1)) bound)) dtb__26))
  | Frontend_dAst.C_Expr_EPi (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__31)) (((v_exprRefsBF (fuel - 1)) (Vuna_dCore.C_List__x58__x58_ (dtb__28, bound))) dtb__32))
  | Frontend_dAst.C_Expr_ELet (dtb__34, dtb__35, dtb__36, dtb__37) -> ((B_dData_dList.v_append (((v_exprRefsBindsF (fuel - 1)) bound) dtb__34)) (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingBinderNames) dtb__34)) bound)) dtb__35))
  | Frontend_dAst.C_Expr_ECase (dtb__38, dtb__39, dtb__40) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__38)) ((B_dData_dList.v_concatMap (fun (alt : Frontend_dAst.t_Alt) -> (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (v_altPatOf alt))) bound)) (v_altBodyOf alt)))) dtb__39))
  | Frontend_dAst.C_Expr_EIf (dtb__41, dtb__42, dtb__43, dtb__44) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__41)) ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__42)) (((v_exprRefsBF (fuel - 1)) bound) dtb__43)))
  | Frontend_dAst.C_Expr_EField (dtb__45, dtb__46, dtb__47) -> (((v_exprRefsBF (fuel - 1)) bound) dtb__45)
  | Frontend_dAst.C_Expr_ERecord (dtb__48, dtb__49, dtb__50) -> ((B_dData_dList.v_concatMap (fun (q : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (((v_exprRefsBF (fuel - 1)) bound) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) dtb__49)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__51, dtb__52, dtb__53) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__51)) ((B_dData_dList.v_concatMap (fun (q : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (((v_exprRefsBF (fuel - 1)) bound) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) dtb__52))
  | Frontend_dAst.C_Expr_EDo (dtb__54, dtb__55) -> (((v_refsOfStmtsF (fuel - 1)) bound) dtb__54)
  | Frontend_dAst.C_Expr_EInterp (dtb__56, dtb__57) -> (((v_refsOfInterpF (fuel - 1)) bound) dtb__56)
  | Frontend_dAst.C_Expr_EFloat (dtb__58, dtb__59) -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 73 "Vuna/Compiler/Elab/Termination.vuna"
and v_refsOfInterpF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_InterpPart Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (match dtb__60 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__62) -> (((v_refsOfInterpF (mc0 - 1)) mc1) dtb__61)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__63) -> ((B_dData_dList.v_append (((v_exprRefsBF (mc0 - 1)) mc1) dtb__63)) (((v_refsOfInterpF (mc0 - 1)) mc1) dtb__61))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 83 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBindsF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append (((v_exprRefsBindingF (mc0 - 1)) mc1) dtb__64)) (((v_exprRefsBindsF (mc0 - 1)) mc1) dtb__65)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 91 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBindingF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_Binding) -> (match mc2 with
  | { Frontend_dAst.f_Binding_bindPat = dtb__66; Frontend_dAst.f_Binding_bindValue = dtb__67; Frontend_dAst.f_Binding_bindSig = dtb__68; Frontend_dAst.f_Binding_bindRef = dtb__69 } -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append (match dtb__67 with
  | Frontend_dAst.C_BindingValue_BVal (dtb__70) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__70)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__71) -> (((v_exprRefsClausesF (mc0 - 1)) mc1) dtb__71)
  | _ -> failwith "DT: impossible branch"
)) (match dtb__68 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> ((B_dData_dList.v_append (((v_exprRefsListF (mc0 - 1)) mc1) (dtb__72).Frontend_dAst.f_BindingSig_sigCtx)) (((v_exprRefsBF (mc0 - 1)) mc1) (dtb__72).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
# 107 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsListF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append (((v_exprRefsBF (mc0 - 1)) mc1) dtb__73)) (((v_exprRefsListF (mc0 - 1)) mc1) dtb__74)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 115 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsClausesF = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_LocalClause Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append (((v_exprRefsBF (mc0 - 1)) ((B_dData_dList.v_append (v_patsNames (dtb__75).Frontend_dAst.f_LocalClause_lcPats)) mc1)) (dtb__75).Frontend_dAst.f_LocalClause_lcBody)) (((v_exprRefsClausesF (mc0 - 1)) mc1) dtb__76)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Termination.vuna"
let v_exprRefsB = (fun (bound : string Vuna_dCore.t_List) (e : Frontend_dAst.t_Expr) -> (((v_exprRefsBF ((Frontend_dAstWeight.v_exprBudget 64) e)) bound) e))

# 131 "Vuna/Compiler/Elab/Termination.vuna"
let v_refsOfDef = (fun (clauses : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (c : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((v_exprRefsB (v_patsNames (B_dData_dTuple_dOps.v_firstOf c))) (B_dData_dTuple_dOps.v_secondOf c)))) clauses)))

# 134 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_mapEdges = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__77, dtb__78) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__77); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_filter (fun (r : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) r) mc0))) (v_refsOfDef (B_dData_dTuple_dOps.v_secondOf dtb__77))) }, ((v_mapEdges mc0) dtb__78)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Termination.vuna"
let v_callGraph = (fun (defs : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((v_mapEdges (B_dContainer_dHashMap.v_ofNames (Elab_dTermination_dMeasure.v_defNames defs))) defs))

# 142 "Vuna/Compiler/Elab/Termination.vuna"
let v_adjOf = (fun (n : string) (g : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> dtb__79
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Elab/Termination.vuna"
let v_adjTblOf = (fun (g : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 156 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_addSrcs = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__80, dtb__81) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__80) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> dtb__82
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_addSrcs mc0) dtb__81) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__80) (Vuna_dCore.C_List__x58__x58_ (mc0, cur))) mc2)))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_reverseAdjOf = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__83 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> (((v_addSrcs dtb__85) dtb__86) (v_reverseAdjOf dtb__84))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_replacePair = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (if (dtb__89 = mc0) then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__88)) else (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 }, (((v_replacePair mc0) mc1) dtb__88))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Elab/Termination.vuna"
let v_addEdge = (fun (n : string) (m : string) (acc : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match ((B_dData_dList.v_lookupPair n) acc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (((v_replacePair n) (Vuna_dCore.C_List__x58__x58_ (m, dtb__91))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (m, Vuna_dCore.C_List_Nil)) }, acc))
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_addEdges = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__92, dtb__93) -> (((v_addEdges mc0) dtb__93) (((v_addEdge dtb__92) mc0) mc2))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_transposeGo = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 } -> ((v_transposeGo dtb__95) (((v_addEdges dtb__96) dtb__97) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_dedupTransposed = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__101 } -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTermination_dMeasure.v_dedup dtb__101) }, (v_dedupTransposed dtb__99)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_edgeCount = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__102 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__105 } -> ((B_dData_dList.v_length dtb__105) + (v_edgeCount dtb__103))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Elab/Termination.vuna"
let v_graphFuel = (fun (g : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (nodes : string Vuna_dCore.t_List) -> (((4 * (B_dData_dList.v_length nodes)) + (4 * (v_edgeCount g))) + 16))

# 199 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfsPost = (fun (steps : (string, bool) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (fuel : int) (g : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (post : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = post } else (let nd_uscrut5 = steps in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__106 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__109 } -> (if dtb__109 then (((((v_dfsPost dtb__107) (fuel - 1)) g) visited) (Vuna_dCore.C_List__x58__x58_ (dtb__108, post))) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__108) visited) then (((((v_dfsPost dtb__107) (fuel - 1)) g) visited) post) else (((((v_dfsPost ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic m); B_dData_dTuple.f_Tuple2_t2_u1 = false })) ((v_adjOf dtb__108) g))) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = true }, dtb__107)))) (fuel - 1)) g) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__108) true) visited)) post)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = post }
  | _ -> failwith "DT: impossible branch"
))))

# 209 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfsAll = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : int) (mc2 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__110, dtb__111) -> (if (mc1 <= 0) then mc4 else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__110) mc3) then (((((v_dfsAll dtb__111) (mc1 - 1)) mc2) mc3) mc4) else (match (((((v_dfsPost (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__110; B_dData_dTuple.f_Tuple2_t2_u1 = false }, Vuna_dCore.C_List_Nil))) mc1) mc2) mc3) mc4) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 } -> (((((v_dfsAll dtb__111) (mc1 - 1)) mc2) dtb__112) dtb__113)
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Elab/Termination.vuna"
let v_postOrder = (fun (gT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (g : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (nodes : string Vuna_dCore.t_List) -> (let post = (((((v_dfsAll nodes) ((v_graphFuel g) nodes)) gT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_length post) = (B_dData_dList.v_length nodes)); B_dData_dTuple.f_Tuple2_t2_u1 = post }))

# 228 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectComp = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : int) (mc2 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__114, dtb__115) -> (if (mc1 <= 0) then { B_dData_dTuple.f_Tuple3_t3_u0 = mc3; B_dData_dTuple.f_Tuple3_t3_u1 = mc4; B_dData_dTuple.f_Tuple3_t3_u2 = false } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__114) mc3) then (((((v_collectComp dtb__115) (mc1 - 1)) mc2) mc3) mc4) else (((((v_collectComp ((B_dData_dList.v_append ((v_adjOf dtb__114) mc2)) dtb__115)) (mc1 - 1)) mc2) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__114) true) mc3)) (Vuna_dCore.C_List__x58__x58_ (dtb__114, mc4)))))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = mc3; B_dData_dTuple.f_Tuple3_t3_u1 = mc4; B_dData_dTuple.f_Tuple3_t3_u2 = true }
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_sccOf = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : int) (mc2 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Vuna_dCore.t_List Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__116, dtb__117) -> (if (mc1 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__116) mc3) then (((((v_sccOf dtb__117) (mc1 - 1)) mc2) mc3) mc4) else (match (((((v_collectComp (Vuna_dCore.C_List__x58__x58_ (dtb__116, Vuna_dCore.C_List_Nil))) (mc1 - 1)) mc2) mc3) Vuna_dCore.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__118; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__119; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__120 } -> (if dtb__120 then (((((v_sccOf dtb__117) (mc1 - 1)) mc2) dtb__118) (Vuna_dCore.C_List__x58__x58_ (dtb__119, mc4))) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (dtb__119, mc4)) })
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Termination.vuna"
let v_groupMessage = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__122 with
  | Vuna_dCore.C_List_Nil -> (dtb__121 ^ " (recursive call does not structurally decrease)")
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
)
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
))

# 278 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_applyCallFields = (fun (mc0 : int) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Base_dDiagnostic.t_Diagnostic) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } -> (match dtb__125 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__128 } -> (match dtb__127 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (((v_applyCallFields mc0) dtb__124) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCall ({ Base_dDiagnostic.f_CallInfo_callCallee = dtb__130; Base_dDiagnostic.f_CallInfo_callArg = ("argument " ^ (string_of_int mc0)); Base_dDiagnostic.f_CallInfo_callRelation = (Elab_dTermination_dMeasure.v_relText dtb__128); Base_dDiagnostic.f_CallInfo_callSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__126)) }))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Elab/Termination.vuna"
let v_cannotProveMsgEdges = (fun (comp : string Vuna_dCore.t_List) (p : int) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let desc = (v_groupMessage comp) in (let base = ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_CannotProveTermination (desc))) (Vuna_dCore.C_Vec__x58__x58_ (desc, Vuna_dCore.C_Vec_Nil))) in (((v_applyCallFields p) edges) (let nd_uscrut5 = edges in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> ((Base_dDiagnostic.v_withFallbackSpan dtb__134) base)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ((Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsSynthetic) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 286 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectClauses = (fun (mc0 : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List) (mc3 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : int) (mc5 : string) (mc6 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__135, dtb__136) -> (if (B_dData_dTuple_dOps.v_firstOf mc7) then (let nd_uscrut11 = (((((((Elab_dTermination_dVisit.v_strClause mc1) mc2) mc3) mc4) mc5) mc6) dtb__135) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__138 } -> (if dtb__137 then ((((((((v_collectClauses dtb__136) mc1) mc2) mc3) mc4) mc5) mc6) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf mc7)) dtb__138) }) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf mc7)) dtb__138) })))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_OkC (mc7)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectMeasure = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string Vuna_dCore.t_List) (mc3 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : int) (mc5 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string Vuna_dCore.t_List) (mc7 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match mc6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__139, dtb__140) -> ((Base_dCheck.v_bind ((((((((v_collectClauses ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__139) mc1)) mc0) mc2) mc3) mc4) dtb__139) mc5) mc7)) (fun (acc2 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> ((((((((v_collectMeasure mc0) mc1) mc2) mc3) mc4) mc5) dtb__140) acc2)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Elab/Termination.vuna"
let v_emptyFail = (fun (p : int) -> { f_FailCandidate_fcRank = 0; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = Vuna_dCore.C_List_Nil })

# 314 "Vuna/Compiler/Elab/Termination.vuna"
let v_hintRankOf = (fun (m : int) -> (if (m = Elab_dTermination_dMeasure.v_relMissingGuard) then 4 else (if (m = Elab_dTermination_dMeasure.v_relAscending) then 4 else (if (m = Elab_dTermination_dMeasure.v_relUnknownSize) then 3 else (if (m = Elab_dTermination_dMeasure.v_relOtherPosition) then 2 else (if (m = Elab_dTermination_dMeasure.v_relNoRelation) then 1 else 0))))))

# 324 "Vuna/Compiler/Elab/Termination.vuna"
let v_edgeRankOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> (match dtb__141 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__144 } -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (v_hintRankOf dtb__144)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_edgesRankOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__147, dtb__148) -> ((Elab_dTermination_dMeasure.v_maxInt (v_edgeRankOf dtb__147)) (v_edgesRankOf dtb__148))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Termination.vuna"
let v_betterFail = (fun (p : int) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (best : t_FailCandidate) -> (let rank = (v_edgesRankOf edges) in (if (rank > (best).f_FailCandidate_fcRank) then { f_FailCandidate_fcRank = rank; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = edges } else best)))

# 391 "Vuna/Compiler/Elab/Termination.vuna"
let v_posFactsFuelBound = 1024

# 402 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_computePosFactsWorkTbl = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (defTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (work : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = facts; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTermination_dMeasure.C_GiveUp_GaveUp ((String.concat "" ["\230\173\163\230\128\167\228\186\139\229\174\158\228\184\141\229\138\168\231\130\185\230\156\170\230\148\182\230\149\155\239\188\136\228\184\138\233\153\144 "; (string_of_int v_posFactsFuelBound); " \232\189\174\239\188\137"]))) } else (let factsTbl = (Elab_dTermination_dMeasure.v_posTblOf facts) in (let scan = (((((Elab_dTermination_dVisit.v_posScanNames namesTbl) defTbl) factsTbl) work) { B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }) in (let negTbl = (Elab_dTermination_dMeasure.v_posTblOf (B_dData_dTuple_dOps.v_secondOf scan)) in (let fresh = ((Elab_dTermination_dMeasure.v_posFilterTbl (B_dData_dTuple_dOps.v_firstOf scan)) negTbl) in (let newFacts = ((Elab_dTermination_dMeasure.v_posFilterTbl fresh) factsTbl) in (let merged = ((Elab_dTermination_dMeasure.v_posUnionTbl facts) fresh) in (let nextWork = (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_adjOf n) rgT))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) newFacts))) in (match nextWork with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = merged; B_dData_dTuple.f_Tuple2_t2_u1 = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | _ -> ((((((v_computePosFactsWorkTbl namesTbl) defTbl) rgT) (fuel - 1)) merged) nextWork)
))))))))))

# 398 "Vuna/Compiler/Elab/Termination.vuna"
let v_computePosFactsWork = (fun (names : string Vuna_dCore.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (work : string Vuna_dCore.t_List) -> ((((((v_computePosFactsWorkTbl (B_dContainer_dHashMap.v_ofNames names)) defTbl) rgT) fuel) facts) work))

# 426 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfunNames = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | Frontend_dAst.C_Decl_DFun (dtb__151, dtb__152, dtb__153, dtb__154) -> (Vuna_dCore.C_List__x58__x58_ (dtb__151, (v_dfunNames dtb__150)))
  | Frontend_dAst.C_Decl_DInstance (dtb__155, dtb__156, dtb__157, dtb__158) -> ((B_dData_dList.v_append (v_dfunNames dtb__157)) (v_dfunNames dtb__150))
  | Frontend_dAst.C_Decl_DData (dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168) -> (v_dfunNames dtb__150)
  | Frontend_dAst.C_Decl_DAxiom (dtb__169, dtb__170, dtb__171) -> (v_dfunNames dtb__150)
  | Frontend_dAst.C_Decl_DExtern (dtb__172, dtb__173, dtb__174, dtb__175) -> (v_dfunNames dtb__150)
  | Frontend_dAst.C_Decl_DSig (dtb__176, dtb__177, dtb__178, dtb__179) -> (v_dfunNames dtb__150)
  | Frontend_dAst.C_Decl_DRecord (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186) -> (v_dfunNames dtb__150)
  | Frontend_dAst.C_Decl_DClass (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (v_dfunNames dtb__150)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_anyOwnTbl = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__192, dtb__193) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__192) mc0) then true else ((v_anyOwnTbl mc0) dtb__193))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Elab/Termination.vuna"
let v_callMode = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 } -> (match dtb__194 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> (match dtb__196 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__198; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__199 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_tryMeasureGo = (fun (comp : string Vuna_dCore.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Vuna_dCore.t_List) (projs : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (facts : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (remaining : int) (maxP : int) (lastP : int) (lastEdges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (best : t_FailCandidate) (gaveUp : Elab_dTermination_dMeasure.t_GiveUp) -> (if (remaining <= 0) then (let base = (if ((best).f_FailCandidate_fcRank > 0) then (((v_cannotProveMsgEdges comp) (best).f_FailCandidate_fcPos) (best).f_FailCandidate_fcEdges) else (((v_cannotProveMsgEdges comp) lastP) lastEdges)) in (if (Elab_dTermination_dMeasure.v_isGaveUp gaveUp) then (Base_dDiagnostic.C_Check_ErrC ((((Elab_dTermination_dSct.v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail gaveUp)) base))) else (Base_dDiagnostic.C_Check_ErrC (base)))) else (let p = (maxP - remaining) in (let nd_uscrut12 = ((((((((v_collectMeasure comp) defTbl) ctors) projs) p) facts) comp) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }) in (match nd_uscrut12 with
  | Base_dDiagnostic.C_Check_OkC (dtb__200) -> (match dtb__200 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 } -> (if dtb__201 then (let modes = (Elab_dTermination_dMeasure.v_filterModes ((B_dData_dList.v_map v_callMode) dtb__202)) in (if (Elab_dTermination_dMeasure.v_notEmpty modes) then (if (Elab_dTermination_dMeasure.v_allSame modes) then (match ((Elab_dTermination_dMeasure.v_hasWeakCycle comp) dtb__202) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (if (Elab_dTermination_dMeasure.v_isGaveUp dtb__204) then (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__202) best) ((Elab_dTermination_dMeasure.v_mergeGiveUp gaveUp) dtb__204)) else (if dtb__203 then (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__202) best) gaveUp) else (Base_dDiagnostic.C_Check_OkC (0))))
  | _ -> failwith "DT: impossible branch"
) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__202) best) gaveUp)) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__202) best) gaveUp))) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__202) (((v_betterFail p) dtb__202) best)) gaveUp))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__205) -> (Base_dDiagnostic.C_Check_ErrC (dtb__205))
  | _ -> failwith "DT: impossible branch"
)))))

# 338 "Vuna/Compiler/Elab/Termination.vuna"
let v_tryMeasure = (fun (comp : string Vuna_dCore.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Vuna_dCore.t_List) (projs : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (facts : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (p : int) (maxP : int) -> (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (maxP - p)) maxP) p) Vuna_dCore.C_List_Nil) (v_emptyFail p)) Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp))

# 372 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkStrictGroup = (fun (comp : string Vuna_dCore.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Vuna_dCore.t_List) (projs : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (factsTbl : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match (((((((v_tryMeasure comp) defTbl) ctors) projs) factsTbl) 0) ((Elab_dTermination_dMeasure.v_maxArityOf comp) defTbl)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__206) -> (Base_dDiagnostic.C_Check_OkC (dtb__206))
  | Base_dDiagnostic.C_Check_ErrC (dtb__207) -> (match ((((((Elab_dTermination_dSct.v_tryFuelThread comp) defTbl) ctors) projs) factsTbl) dtb__207) with
  | Base_dDiagnostic.C_Check_OkC (dtb__208) -> (Base_dDiagnostic.C_Check_OkC (dtb__208))
  | Base_dDiagnostic.C_Check_ErrC (dtb__209) -> (match (((Elab_dTermination_dSct.v_tryBoundedCounter comp) defTbl) dtb__209) with
  | Base_dDiagnostic.C_Check_OkC (dtb__210) -> (Base_dDiagnostic.C_Check_OkC (dtb__210))
  | Base_dDiagnostic.C_Check_ErrC (dtb__211) -> ((((((Elab_dTermination_dSct.v_sctCheck comp) defTbl) ctors) projs) factsTbl) dtb__211)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkComp = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string Vuna_dCore.t_List) (mc3 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__213 with
  | Vuna_dCore.C_List_Nil -> (if ((B_dData_dList.v_memName dtb__212) ((v_adjOf dtb__212) mc4)) then (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5) else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5)
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5)
))

# 488 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_checkSccsWith = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List Vuna_dCore.t_List) (mc2 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string Vuna_dCore.t_List) (mc4 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : Elab_dTermination_dMeasure.t_GiveUp) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__214, dtb__215) -> (if ((v_anyOwnTbl mc0) dtb__214) then (match ((((((v_checkComp dtb__214) mc2) mc3) mc4) mc5) mc6) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__216) -> (Base_dDiagnostic.C_Check_ErrC ((((Elab_dTermination_dSct.v_markGaveUp dtb__214) mc7) dtb__216)))
  | Base_dDiagnostic.C_Check_OkC (dtb__217) -> ((Base_dCheck.v_bind ((((((((v_checkSccsWith mc0) dtb__215) mc2) mc3) mc4) mc5) mc6) mc7)) (fun (m : int) -> (Base_dDiagnostic.C_Check_OkC ((dtb__217 + m)))))
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_checkSccsWith mc0) dtb__215) mc2) mc3) mc4) mc5) mc6) mc7))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationGroups = (fun (own : string Vuna_dCore.t_List) (ownDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (depDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (tableDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let allDecls = ((B_dData_dList.v_append depDecls) ownDecls) in (let resolved = (Elab_dTermination_dMeasure.v_expandForwarders allDecls) in (let defs = (Elab_dTermination_dMeasure.v_groupDefs resolved) in (let defTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) defs) in (let ctors = (Elab_dTermination_dMeasure.v_ctorNamesOf ((B_dData_dList.v_append depDecls) tableDecls)) in (let projs = ((B_dData_dList.v_append (Elab_dTermination_dMeasure.v_projectionsOf defs)) (Elab_dTermination_dMeasure.v_fieldProjectionsOf ((B_dData_dList.v_append depDecls) tableDecls))) in (let g = (v_callGraph defs) in (let gT = (v_adjTblOf g) in (let nodes = (Elab_dTermination_dMeasure.v_defNames defs) in (let rgT = (v_reverseAdjOf g) in (let callerNames = ((B_dData_dList.v_filter (fun (n : string) -> (Elab_dTermination_dMeasure.v_notEmpty ((v_adjOf n) gT)))) nodes) in (let ownTbl = (B_dContainer_dHashMap.v_ofNames own) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Termination") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Termination") "term-facts") else 0) in (let fuel = ((v_graphFuel g) nodes) in (let postR = (((v_postOrder gT) g) nodes) in (let compsR = (((((v_sccOf (B_dData_dTuple_dOps.v_secondOf postR)) fuel) rgT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil) in (match ((((((v_computePosFactsWork nodes) defTbl) rgT) v_posFactsFuelBound) Vuna_dCore.C_List_Nil) callerNames) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (if (B_dData_dTuple_dOps.v_firstOf postR) then (if (B_dData_dTuple_dOps.v_firstOf compsR) then ((((((((v_checkSccsWith ownTbl) (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf compsR))) defTbl) ctors) projs) gT) (Elab_dTermination_dMeasure.v_posTblOf dtb__218)) dtb__219) else (Base_dDiagnostic.v_icFuel "termination-scc")) else (Base_dDiagnostic.v_icFuel "termination-scc"))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))

# 439 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationDeclsWith = (fun (own : string Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((v_checkTerminationGroups own) decls) Vuna_dCore.C_List_Nil) decls))

# 421 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationDecls = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((v_checkTerminationDeclsWith (v_dfunNames decls)) decls))

# 305 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcRank = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__220; f_FailCandidate_fcPos = dtb__221; f_FailCandidate_fcEdges = dtb__222 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcPos = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__223; f_FailCandidate_fcPos = dtb__224; f_FailCandidate_fcEdges = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcEdges = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__226; f_FailCandidate_fcPos = dtb__227; f_FailCandidate_fcEdges = dtb__228 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))
