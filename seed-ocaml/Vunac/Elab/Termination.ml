open Vuna_runtime
type t_FailCandidate = { f_FailCandidate_fcRank : int; f_FailCandidate_fcPos : int; f_FailCandidate_fcEdges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List }

# 19 "Vunac/Elab/Termination.vuna"
let v_patsNames = (fun (ps : Frontend_dAst.t_Pat Core.t_List) -> ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) ps))

# 22 "Vunac/Elab/Termination.vuna"
let v_altPatOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altPat)

# 25 "Vunac/Elab/Termination.vuna"
let v_altBodyOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altBody)

# 155 "Vunac/Elab/Termination.vuna"
let v_bindingPatNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 28 "Vunac/Elab/Termination.vuna"
let v_stmtBinderNames = (fun (mc0 : Frontend_dAst.t_DoStmt) -> (match mc0 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__0, dtb__1) -> ((B_dData_dList.v_concatMap v_bindingPatNames) dtb__0)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__2, dtb__3) -> Core.C_List_Nil
  | Frontend_dAst.C_DoStmt_DBind (dtb__4, dtb__5, dtb__6) -> (Frontend_dAstWalk.v_patBinders dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vunac/Elab/Termination.vuna"
let v_bindingBinderNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 37 "Vunac/Elab/Termination.vuna"
let rec v_stmtRefsOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_DoStmt) (mc3 : string Core.t_List) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__7, dtb__8) -> ((((v_exprRefsBindsOnto (mc0 - 1)) mc1) dtb__7) mc3)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__9, dtb__10) -> ((((v_exprRefsOnto (mc0 - 1)) mc1) dtb__9) mc3)
  | Frontend_dAst.C_DoStmt_DBind (dtb__11, dtb__12, dtb__13) -> ((((v_exprRefsOnto (mc0 - 1)) mc1) dtb__12) mc3)
  | _ -> failwith "DT: impossible branch"
))
# 42 "Vunac/Elab/Termination.vuna"
and v_refsOfStmtsOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_DoStmt Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc0 <= 0) then mc3 else ((((v_stmtRefsOnto (mc0 - 1)) mc1) dtb__14) ((((v_refsOfStmtsOnto (mc0 - 1)) ((B_dData_dList.v_append (v_stmtBinderNames dtb__14)) mc1)) dtb__15) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 57 "Vunac/Elab/Termination.vuna"
and v_exprRefsOnto = (fun (fuel : int) (bound : string Core.t_List) (e : Frontend_dAst.t_Expr) (tail : string Core.t_List) -> (if (fuel <= 0) then tail else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__16, dtb__17) -> (if ((B_dData_dList.v_memName dtb__16) bound) then tail else (Core.C_List__x58__x58_ (dtb__16, tail)))
  | Frontend_dAst.C_Expr_EInt (dtb__18, dtb__19) -> tail
  | Frontend_dAst.C_Expr_EStr (dtb__20, dtb__21) -> tail
  | Frontend_dAst.C_Expr_ELam (dtb__22, dtb__23, dtb__24) -> ((((v_exprRefsOnto (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__22)) bound)) dtb__23) tail)
  | Frontend_dAst.C_Expr_EApp (dtb__25, dtb__26, dtb__27) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__25) ((((v_exprRefsListOnto (fuel - 1)) bound) dtb__26) tail))
  | Frontend_dAst.C_Expr_EPi (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__31) ((((v_exprRefsOnto (fuel - 1)) (Core.C_List__x58__x58_ (dtb__28, bound))) dtb__32) tail))
  | Frontend_dAst.C_Expr_ELet (dtb__34, dtb__35, dtb__36, dtb__37) -> ((((v_exprRefsBindsOnto (fuel - 1)) bound) dtb__34) ((((v_exprRefsOnto (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingBinderNames) dtb__34)) bound)) dtb__35) tail))
  | Frontend_dAst.C_Expr_ECase (dtb__38, dtb__39, dtb__40) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__38) ((((v_altsRefsOnto (fuel - 1)) bound) dtb__39) tail))
  | Frontend_dAst.C_Expr_EIf (dtb__41, dtb__42, dtb__43, dtb__44) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__41) ((((v_exprRefsOnto (fuel - 1)) bound) dtb__42) ((((v_exprRefsOnto (fuel - 1)) bound) dtb__43) tail)))
  | Frontend_dAst.C_Expr_EField (dtb__45, dtb__46, dtb__47) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__45) tail)
  | Frontend_dAst.C_Expr_ERecord (dtb__48, dtb__49, dtb__50) -> ((((v_fieldsRefsOnto (fuel - 1)) bound) dtb__49) tail)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__51, dtb__52, dtb__53) -> ((((v_exprRefsOnto (fuel - 1)) bound) dtb__51) ((((v_fieldsRefsOnto (fuel - 1)) bound) dtb__52) tail))
  | Frontend_dAst.C_Expr_EDo (dtb__54, dtb__55) -> ((((v_refsOfStmtsOnto (fuel - 1)) bound) dtb__54) tail)
  | Frontend_dAst.C_Expr_EInterp (dtb__56, dtb__57) -> ((((v_refsOfInterpOnto (fuel - 1)) bound) dtb__56) tail)
  | Frontend_dAst.C_Expr_EFloat (dtb__58, dtb__59) -> tail
  | _ -> failwith "DT: impossible branch"
)))
# 80 "Vunac/Elab/Termination.vuna"
and v_refsOfInterpOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_InterpPart Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (mc0 <= 0) then mc3 else (match dtb__60 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__62) -> ((((v_refsOfInterpOnto (mc0 - 1)) mc1) dtb__61) mc3)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__63) -> ((((v_exprRefsOnto (mc0 - 1)) mc1) dtb__63) ((((v_refsOfInterpOnto (mc0 - 1)) mc1) dtb__61) mc3))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 90 "Vunac/Elab/Termination.vuna"
and v_exprRefsBindsOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Binding Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (mc0 <= 0) then mc3 else ((((v_exprRefsBindingOnto (mc0 - 1)) mc1) dtb__64) ((((v_exprRefsBindsOnto (mc0 - 1)) mc1) dtb__65) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 98 "Vunac/Elab/Termination.vuna"
and v_exprRefsBindingOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Binding) (mc3 : string Core.t_List) -> (match mc2 with
  | { Frontend_dAst.f_Binding_bindPat = dtb__66; Frontend_dAst.f_Binding_bindValue = dtb__67; Frontend_dAst.f_Binding_bindSig = dtb__68; Frontend_dAst.f_Binding_bindRef = dtb__69 } -> (if (mc0 <= 0) then mc3 else (let rest = (match dtb__68 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> ((((v_exprRefsListOnto (mc0 - 1)) mc1) (dtb__72).Frontend_dAst.f_BindingSig_sigCtx) ((((v_exprRefsOnto (mc0 - 1)) mc1) (dtb__72).Frontend_dAst.f_BindingSig_sigType) mc3))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc3
  | _ -> failwith "DT: impossible branch"
) in (match dtb__67 with
  | Frontend_dAst.C_BindingValue_BVal (dtb__70) -> ((((v_exprRefsOnto (mc0 - 1)) mc1) dtb__70) rest)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__71) -> ((((v_exprRefsClausesOnto (mc0 - 1)) mc1) dtb__71) rest)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
# 113 "Vunac/Elab/Termination.vuna"
and v_exprRefsListOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Expr Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (mc0 <= 0) then mc3 else ((((v_exprRefsOnto (mc0 - 1)) mc1) dtb__73) ((((v_exprRefsListOnto (mc0 - 1)) mc1) dtb__74) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 122 "Vunac/Elab/Termination.vuna"
and v_fieldsRefsOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (mc0 <= 0) then mc3 else ((((v_exprRefsOnto (mc0 - 1)) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__75)) ((((v_fieldsRefsOnto (mc0 - 1)) mc1) dtb__76) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 131 "Vunac/Elab/Termination.vuna"
and v_altsRefsOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Alt Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (mc0 <= 0) then mc3 else ((((v_exprRefsOnto (mc0 - 1)) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (v_altPatOf dtb__77))) mc1)) (v_altBodyOf dtb__77)) ((((v_altsRefsOnto (mc0 - 1)) mc1) dtb__78) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))
# 143 "Vunac/Elab/Termination.vuna"
and v_exprRefsClausesOnto = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_LocalClause Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (if (mc0 <= 0) then mc3 else ((((v_exprRefsOnto (mc0 - 1)) ((B_dData_dList.v_append (v_patsNames (dtb__79).Frontend_dAst.f_LocalClause_lcPats)) mc1)) (dtb__79).Frontend_dAst.f_LocalClause_lcBody) ((((v_exprRefsClausesOnto (mc0 - 1)) mc1) dtb__80) mc3)))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Elab/Termination.vuna"
let v_exprRefsB = (fun (bound : string Core.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_exprRefsOnto ((Frontend_dAstWeight.v_exprBudget 64) e)) bound) e) Core.C_List_Nil))

# 161 "Vunac/Elab/Termination.vuna"
let v_refsOfDef = (fun (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (c : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((v_exprRefsB (v_patsNames (B_dData_dTuple_dOps.v_firstOf c))) (B_dData_dTuple_dOps.v_secondOf c)))) clauses)))

# 164 "Vunac/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_mapEdges = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__81); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_filter (fun (r : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) r) mc0))) (v_refsOfDef (B_dData_dTuple_dOps.v_secondOf dtb__81))) }, ((v_mapEdges mc0) dtb__82)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vunac/Elab/Termination.vuna"
let v_callGraph = (fun (defs : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_mapEdges (B_dContainer_dHashMap.v_ofNames (Elab_dTermination_dMeasure.v_defNames defs))) defs))

# 172 "Vunac/Elab/Termination.vuna"
let v_adjOf = (fun (n : string) (g : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> dtb__83
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vunac/Elab/Termination.vuna"
let v_adjTblOf = (fun (g : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) g) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 186 "Vunac/Elab/Termination.vuna"
let rec v_addSrcs = (fun (mc0 : string) (mc1 : string Core.t_List) (mc2 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__84) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> dtb__86
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_addSrcs mc0) dtb__85) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__84) (Core.C_List__x58__x58_ (mc0, cur))) mc2)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vunac/Elab/Termination.vuna"
let rec v_reverseAdjOf = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (((v_addSrcs dtb__89) dtb__90) (v_reverseAdjOf dtb__88))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vunac/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_replacePair = (fun (mc0 : string) (mc1 : string Core.t_List) (mc2 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (if (dtb__93 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__92)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }, (((v_replacePair mc0) mc1) dtb__92))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vunac/Elab/Termination.vuna"
let v_addEdge = (fun (n : string) (m : string) (acc : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((B_dData_dList.v_lookupPair n) acc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (((v_replacePair n) (Core.C_List__x58__x58_ (m, dtb__95))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (m, Core.C_List_Nil)) }, acc))
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vunac/Elab/Termination.vuna"
let rec v_addEdges = (fun (mc0 : string) (mc1 : string Core.t_List) (mc2 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__96, dtb__97) -> (((v_addEdges mc0) dtb__97) (((v_addEdge dtb__96) mc0) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vunac/Elab/Termination.vuna"
let rec v_transposeGo = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__101 } -> ((v_transposeGo dtb__99) (((v_addEdges dtb__100) dtb__101) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_dedupTransposed = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__102 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__105 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTermination_dMeasure.v_dedup dtb__105) }, (v_dedupTransposed dtb__103)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vunac/Elab/Termination.vuna"
let rec v_edgeCount = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__106 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__109 } -> ((B_dData_dList.v_length dtb__109) + (v_edgeCount dtb__107))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vunac/Elab/Termination.vuna"
let v_graphFuel = (fun (g : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (nodes : string Core.t_List) -> (((4 * (B_dData_dList.v_length nodes)) + (4 * (v_edgeCount g))) + 16))

# 229 "Vunac/Elab/Termination.vuna"
let rec v_dfsPost = (fun (steps : (string, bool) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (g : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (post : string Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = post } else (let nd_uscrut5 = steps in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 } -> (if dtb__113 then (((((v_dfsPost dtb__111) (fuel - 1)) g) visited) (Core.C_List__x58__x58_ (dtb__112, post))) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__112) visited) then (((((v_dfsPost dtb__111) (fuel - 1)) g) visited) post) else (((((v_dfsPost ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic m); B_dData_dTuple.f_Tuple2_t2_u1 = false })) ((v_adjOf dtb__112) g))) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = true }, dtb__111)))) (fuel - 1)) g) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__112) true) visited)) post)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = post }
  | _ -> failwith "DT: impossible branch"
))))

# 239 "Vunac/Elab/Termination.vuna"
let rec v_dfsAll = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__114, dtb__115) -> (if (mc1 <= 0) then mc4 else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__114) mc3) then (((((v_dfsAll dtb__115) (mc1 - 1)) mc2) mc3) mc4) else (match (((((v_dfsPost (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__114; B_dData_dTuple.f_Tuple2_t2_u1 = false }, Core.C_List_Nil))) mc1) mc2) mc3) mc4) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__117 } -> (((((v_dfsAll dtb__115) (mc1 - 1)) mc2) dtb__116) dtb__117)
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vunac/Elab/Termination.vuna"
let v_postOrder = (fun (gT : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (g : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (nodes : string Core.t_List) -> (let post = (((((v_dfsAll nodes) ((v_graphFuel g) nodes)) gT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_length post) = (B_dData_dList.v_length nodes)); B_dData_dTuple.f_Tuple2_t2_u1 = post }))

# 258 "Vunac/Elab/Termination.vuna"
let rec v_collectComp = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (if (mc1 <= 0) then { B_dData_dTuple.f_Tuple3_t3_u0 = mc3; B_dData_dTuple.f_Tuple3_t3_u1 = mc4; B_dData_dTuple.f_Tuple3_t3_u2 = false } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__118) mc3) then (((((v_collectComp dtb__119) (mc1 - 1)) mc2) mc3) mc4) else (((((v_collectComp ((B_dData_dList.v_append ((v_adjOf dtb__118) mc2)) dtb__119)) (mc1 - 1)) mc2) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__118) true) mc3)) (Core.C_List__x58__x58_ (dtb__118, mc4)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = mc3; B_dData_dTuple.f_Tuple3_t3_u1 = mc4; B_dData_dTuple.f_Tuple3_t3_u2 = true }
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vunac/Elab/Termination.vuna"
let rec v_sccOf = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__120, dtb__121) -> (if (mc1 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__120) mc3) then (((((v_sccOf dtb__121) (mc1 - 1)) mc2) mc3) mc4) else (match (((((v_collectComp (Core.C_List__x58__x58_ (dtb__120, Core.C_List_Nil))) (mc1 - 1)) mc2) mc3) Core.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__122; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__123; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__124 } -> (if dtb__124 then (((((v_sccOf dtb__121) (mc1 - 1)) mc2) dtb__122) (Core.C_List__x58__x58_ (dtb__123, mc4))) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (dtb__123, mc4)) })
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vunac/Elab/Termination.vuna"
let v_groupMessage = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__126 with
  | Core.C_List_Nil -> (dtb__125 ^ " (recursive call does not structurally decrease)")
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
)
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
))

# 308 "Vunac/Elab/Termination.vuna"
let rec v_applyCallFields = (fun (mc0 : int) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Base_dDiagnostic.t_Diagnostic) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__127, dtb__128) -> (match dtb__127 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (match dtb__129 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__132 } -> (match dtb__131 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (((v_applyCallFields mc0) dtb__128) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCall ({ Base_dDiagnostic.f_CallInfo_callCallee = dtb__134; Base_dDiagnostic.f_CallInfo_callArg = ("argument " ^ (string_of_int mc0)); Base_dDiagnostic.f_CallInfo_callRelation = (Elab_dTermination_dMeasure.v_relText dtb__132); Base_dDiagnostic.f_CallInfo_callSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__130)) }))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vunac/Elab/Termination.vuna"
let v_cannotProveMsgEdges = (fun (comp : string Core.t_List) (p : int) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let desc = (v_groupMessage comp) in (let base = ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_CannotProveTermination (desc))) (((dtp_arrayInsertAt [||]) 0) desc)) in (((v_applyCallFields p) edges) (let nd_uscrut5 = edges in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__135 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__138 } -> ((Base_dDiagnostic.v_withFallbackSpan dtb__138) base)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsSynthetic) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 316 "Vunac/Elab/Termination.vuna"
let rec v_collectClauses = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string Core.t_List) (mc2 : string Core.t_List) (mc3 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : int) (mc5 : string) (mc6 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__139, dtb__140) -> (if (B_dData_dTuple_dOps.v_firstOf mc7) then (let nd_uscrut11 = (((((((Elab_dTermination_dVisit.v_strClause mc1) mc2) mc3) mc4) mc5) mc6) dtb__139) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> (if dtb__141 then ((((((((v_collectClauses dtb__140) mc1) mc2) mc3) mc4) mc5) mc6) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf mc7)) dtb__142) }) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf mc7)) dtb__142) })))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_OkC (mc7)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vunac/Elab/Termination.vuna"
let rec v_collectMeasure = (fun (mc0 : string Core.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string Core.t_List) (mc3 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : int) (mc5 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string Core.t_List) (mc7 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc6 with
  | Core.C_List__x58__x58_ (dtb__143, dtb__144) -> ((Base_dCheck.v_bind ((((((((v_collectClauses ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__143) mc1)) mc0) mc2) mc3) mc4) dtb__143) mc5) mc7)) (fun (acc2 : (bool, (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> ((((((((v_collectMeasure mc0) mc1) mc2) mc3) mc4) mc5) dtb__144) acc2)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vunac/Elab/Termination.vuna"
let v_emptyFail = (fun (p : int) -> { f_FailCandidate_fcRank = 0; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = Core.C_List_Nil })

# 344 "Vunac/Elab/Termination.vuna"
let v_hintRankOf = (fun (m : int) -> (if (m = Elab_dTermination_dMeasure.v_relMissingGuard) then 4 else (if (m = Elab_dTermination_dMeasure.v_relAscending) then 4 else (if (m = Elab_dTermination_dMeasure.v_relUnknownSize) then 3 else (if (m = Elab_dTermination_dMeasure.v_relOtherPosition) then 2 else (if (m = Elab_dTermination_dMeasure.v_relNoRelation) then 1 else 0))))))

# 354 "Vunac/Elab/Termination.vuna"
let v_edgeRankOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> (match dtb__147 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__149; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__150 } -> (v_hintRankOf dtb__148)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vunac/Elab/Termination.vuna"
let rec v_edgesRankOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__151, dtb__152) -> ((Elab_dTermination_dMeasure.v_maxInt (v_edgeRankOf dtb__151)) (v_edgesRankOf dtb__152))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vunac/Elab/Termination.vuna"
let v_betterFail = (fun (p : int) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (best : t_FailCandidate) -> (let rank = (v_edgesRankOf edges) in (if (rank > (best).f_FailCandidate_fcRank) then { f_FailCandidate_fcRank = rank; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = edges } else best)))

# 421 "Vunac/Elab/Termination.vuna"
let v_posFactsFuelBound = 1024

# 432 "Vunac/Elab/Termination.vuna"
let rec v_computePosFactsWorkTbl = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (defTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (work : string Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = facts; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTermination_dMeasure.C_GiveUp_GaveUp ((String.concat "" ["\230\173\163\230\128\167\228\186\139\229\174\158\228\184\141\229\138\168\231\130\185\230\156\170\230\148\182\230\149\155\239\188\136\228\184\138\233\153\144 "; (string_of_int v_posFactsFuelBound); " \232\189\174\239\188\137"]))) } else (let factsTbl = (Elab_dTermination_dMeasure.v_posTblOf facts) in (let scan = (((((Elab_dTermination_dVisit.v_posScanNames namesTbl) defTbl) factsTbl) work) { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }) in (let negTbl = (Elab_dTermination_dMeasure.v_posTblOf (B_dData_dTuple_dOps.v_secondOf scan)) in (let fresh = ((Elab_dTermination_dMeasure.v_posFilterTbl (B_dData_dTuple_dOps.v_firstOf scan)) negTbl) in (let newFacts = ((Elab_dTermination_dMeasure.v_posFilterTbl fresh) factsTbl) in (let merged = ((Elab_dTermination_dMeasure.v_posUnionTbl facts) fresh) in (let nextWork = (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_adjOf n) rgT))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) newFacts))) in (match nextWork with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = merged; B_dData_dTuple.f_Tuple2_t2_u1 = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | _ -> ((((((v_computePosFactsWorkTbl namesTbl) defTbl) rgT) (fuel - 1)) merged) nextWork)
))))))))))

# 428 "Vunac/Elab/Termination.vuna"
let v_computePosFactsWork = (fun (names : string Core.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (work : string Core.t_List) -> ((((((v_computePosFactsWorkTbl (B_dContainer_dHashMap.v_ofNames names)) defTbl) rgT) fuel) facts) work))

# 456 "Vunac/Elab/Termination.vuna"
let rec v_dfunNames = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__153, dtb__154) -> (match dtb__153 with
  | Frontend_dAst.C_Decl_DFun (dtb__155, dtb__156, dtb__157, dtb__158) -> (Core.C_List__x58__x58_ (dtb__155, (v_dfunNames dtb__154)))
  | Frontend_dAst.C_Decl_DInstance (dtb__159, dtb__160, dtb__161, dtb__162) -> ((B_dData_dList.v_append (v_dfunNames dtb__161)) (v_dfunNames dtb__154))
  | Frontend_dAst.C_Decl_DData (dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> (v_dfunNames dtb__154)
  | Frontend_dAst.C_Decl_DAxiom (dtb__173, dtb__174, dtb__175) -> (v_dfunNames dtb__154)
  | Frontend_dAst.C_Decl_DSig (dtb__176, dtb__177, dtb__178, dtb__179) -> (v_dfunNames dtb__154)
  | Frontend_dAst.C_Decl_DRecord (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186) -> (v_dfunNames dtb__154)
  | Frontend_dAst.C_Decl_DClass (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (v_dfunNames dtb__154)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vunac/Elab/Termination.vuna"
let rec v_anyOwnTbl = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__192, dtb__193) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__192) mc0) then true else ((v_anyOwnTbl mc0) dtb__193))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vunac/Elab/Termination.vuna"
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

# 374 "Vunac/Elab/Termination.vuna"
let rec v_tryMeasureGo = (fun (comp : string Core.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Core.t_List) (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (remaining : int) (maxP : int) (lastP : int) (lastEdges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (best : t_FailCandidate) (gaveUp : Elab_dTermination_dMeasure.t_GiveUp) -> (if (remaining <= 0) then (let base = (if ((best).f_FailCandidate_fcRank > 0) then (((v_cannotProveMsgEdges comp) (best).f_FailCandidate_fcPos) (best).f_FailCandidate_fcEdges) else (((v_cannotProveMsgEdges comp) lastP) lastEdges)) in (if (Elab_dTermination_dMeasure.v_isGaveUp gaveUp) then (Base_dDiagnostic.C_Check_ErrC ((((Elab_dTermination_dSct.v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail gaveUp)) base))) else (Base_dDiagnostic.C_Check_ErrC (base)))) else (let p = (maxP - remaining) in (let nd_uscrut12 = ((((((((v_collectMeasure comp) defTbl) ctors) projs) p) facts) comp) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }) in (match nd_uscrut12 with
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

# 368 "Vunac/Elab/Termination.vuna"
let v_tryMeasure = (fun (comp : string Core.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Core.t_List) (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (p : int) (maxP : int) -> (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (maxP - p)) maxP) p) Core.C_List_Nil) (v_emptyFail p)) Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp))

# 402 "Vunac/Elab/Termination.vuna"
let v_checkStrictGroup = (fun (comp : string Core.t_List) (defTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string Core.t_List) (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (factsTbl : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match (((((((v_tryMeasure comp) defTbl) ctors) projs) factsTbl) 0) ((Elab_dTermination_dMeasure.v_maxArityOf comp) defTbl)) with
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

# 414 "Vunac/Elab/Termination.vuna"
let v_checkComp = (fun (mc0 : string Core.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string Core.t_List) (mc3 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__213 with
  | Core.C_List_Nil -> (if ((B_dData_dList.v_memName dtb__212) ((v_adjOf dtb__212) mc4)) then (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5) else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5)
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vunac/Elab/Termination.vuna"
let rec v_checkSccsWith = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List Core.t_List) (mc2 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string Core.t_List) (mc4 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc5 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : Elab_dTermination_dMeasure.t_GiveUp) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__214, dtb__215) -> (if ((v_anyOwnTbl mc0) dtb__214) then (match ((((((v_checkComp dtb__214) mc2) mc3) mc4) mc5) mc6) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__216) -> (Base_dDiagnostic.C_Check_ErrC ((((Elab_dTermination_dSct.v_markGaveUp dtb__214) mc7) dtb__216)))
  | Base_dDiagnostic.C_Check_OkC (dtb__217) -> ((Base_dCheck.v_bind ((((((((v_checkSccsWith mc0) dtb__215) mc2) mc3) mc4) mc5) mc6) mc7)) (fun (m : int) -> (Base_dDiagnostic.C_Check_OkC ((dtb__217 + m)))))
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_checkSccsWith mc0) dtb__215) mc2) mc3) mc4) mc5) mc6) mc7))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vunac/Elab/Termination.vuna"
let v_checkTerminationGroups = (fun (own : string Core.t_List) (ownDecls : Frontend_dAst.t_Decl Core.t_List) (depDecls : Frontend_dAst.t_Decl Core.t_List) (tableDecls : Frontend_dAst.t_Decl Core.t_List) -> (let allDecls = ((B_dData_dList.v_append depDecls) ownDecls) in (let resolved = (Elab_dTermination_dMeasure.v_expandForwarders allDecls) in (let defs = (Elab_dTermination_dMeasure.v_groupDefs resolved) in (let defTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) defs) in (let ctors = (Elab_dTermination_dMeasure.v_ctorNamesOf ((B_dData_dList.v_append depDecls) tableDecls)) in (let projs = ((B_dData_dList.v_append (Elab_dTermination_dMeasure.v_projectionsOf defs)) (Elab_dTermination_dMeasure.v_fieldProjectionsOf ((B_dData_dList.v_append depDecls) tableDecls))) in (let g = (v_callGraph defs) in (let gT = (v_adjTblOf g) in (let nodes = (Elab_dTermination_dMeasure.v_defNames defs) in (let rgT = (v_reverseAdjOf g) in (let callerNames = ((B_dData_dList.v_filter (fun (n : string) -> (Elab_dTermination_dMeasure.v_notEmpty ((v_adjOf n) gT)))) nodes) in (let ownTbl = (B_dContainer_dHashMap.v_ofNames own) in (let _u = (if ((dtp_log_on 3) "Vunac.Elab.Termination") then (((dtp_log_emit 3) "Vunac.Elab.Termination") "term-facts") else 0) in (let fuel = ((v_graphFuel g) nodes) in (let postR = (((v_postOrder gT) g) nodes) in (let compsR = (((((v_sccOf (B_dData_dTuple_dOps.v_secondOf postR)) fuel) rgT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) in (match ((((((v_computePosFactsWork nodes) defTbl) rgT) v_posFactsFuelBound) Core.C_List_Nil) callerNames) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (if (B_dData_dTuple_dOps.v_firstOf postR) then (if (B_dData_dTuple_dOps.v_firstOf compsR) then ((((((((v_checkSccsWith ownTbl) (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf compsR))) defTbl) ctors) projs) gT) (Elab_dTermination_dMeasure.v_posTblOf dtb__218)) dtb__219) else (Base_dDiagnostic.v_icFuel "termination-scc")) else (Base_dDiagnostic.v_icFuel "termination-scc"))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))

# 468 "Vunac/Elab/Termination.vuna"
let v_checkTerminationDeclsWith = (fun (own : string Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((((v_checkTerminationGroups own) decls) Core.C_List_Nil) decls))

# 451 "Vunac/Elab/Termination.vuna"
let v_checkTerminationDecls = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((v_checkTerminationDeclsWith (v_dfunNames decls)) decls))

# 335 "Vunac/Elab/Termination.vuna"
let v_fcRank = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__220; f_FailCandidate_fcPos = dtb__221; f_FailCandidate_fcEdges = dtb__222 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vunac/Elab/Termination.vuna"
let v_fcPos = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__223; f_FailCandidate_fcPos = dtb__224; f_FailCandidate_fcEdges = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vunac/Elab/Termination.vuna"
let v_fcEdges = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__226; f_FailCandidate_fcPos = dtb__227; f_FailCandidate_fcEdges = dtb__228 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))
