open Vuna_runtime
type t_FailCandidate = { f_FailCandidate_fcRank : int; f_FailCandidate_fcPos : int; f_FailCandidate_fcEdges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List }

# 18 "Vuna/Compiler/Elab/Termination.vuna"
let v_patsNames = (fun (ps : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) ps))

# 21 "Vuna/Compiler/Elab/Termination.vuna"
let v_altPatOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altPat)

# 24 "Vuna/Compiler/Elab/Termination.vuna"
let v_altBodyOf = (fun (a : Frontend_dAst.t_Alt) -> (a).Frontend_dAst.f_Alt_altBody)

# 116 "Vuna/Compiler/Elab/Termination.vuna"
let v_bindingPatNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 27 "Vuna/Compiler/Elab/Termination.vuna"
let v_stmtBinderNames = (fun (mc0 : Frontend_dAst.t_DoStmt) -> (match mc0 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__0, dtb__1) -> ((B_dData_dList.v_concatMap v_bindingPatNames) dtb__0)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__2, dtb__3) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_DoStmt_DBind (dtb__4, dtb__5, dtb__6) -> (Frontend_dAstWalk.v_patBinders dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Elab/Termination.vuna"
let v_bindingBinderNames = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 32 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_stmtRefsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__7, dtb__8) -> (((v_exprRefsBindsF (mc0 - 1)) mc1) dtb__7)
  | Frontend_dAst.C_DoStmt_DExpr (dtb__9, dtb__10) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__9)
  | Frontend_dAst.C_DoStmt_DBind (dtb__11, dtb__12, dtb__13) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__12)
  | _ -> failwith "DT: impossible branch"
))
# 37 "Vuna/Compiler/Elab/Termination.vuna"
and v_refsOfStmtsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((v_stmtRefsF (mc0 - 1)) mc1) dtb__14)) (((v_refsOfStmtsF (mc0 - 1)) ((B_dData_dList.v_append (v_stmtBinderNames dtb__14)) mc1)) dtb__15)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 50 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBF = (fun (fuel : int) (bound : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__16, dtb__17) -> (if ((B_dData_dList.v_memName dtb__16) bound) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__16, B_dData_dList.C_List_Nil)))
  | Frontend_dAst.C_Expr_EInt (dtb__18, dtb__19) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__20, dtb__21) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_ELam (dtb__22, dtb__23, dtb__24) -> (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__22)) bound)) dtb__23)
  | Frontend_dAst.C_Expr_EApp (dtb__25, dtb__26, dtb__27) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__25)) ((B_dData_dList.v_concatMap ((v_exprRefsBF (fuel - 1)) bound)) dtb__26))
  | Frontend_dAst.C_Expr_EPi (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__31)) (((v_exprRefsBF (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (dtb__28, bound))) dtb__32))
  | Frontend_dAst.C_Expr_ELet (dtb__34, dtb__35, dtb__36, dtb__37) -> ((B_dData_dList.v_append (((v_exprRefsBindsF (fuel - 1)) bound) dtb__34)) (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingBinderNames) dtb__34)) bound)) dtb__35))
  | Frontend_dAst.C_Expr_ECase (dtb__38, dtb__39, dtb__40) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__38)) ((B_dData_dList.v_concatMap (fun (alt : Frontend_dAst.t_Alt) -> (((v_exprRefsBF (fuel - 1)) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (v_altPatOf alt))) bound)) (v_altBodyOf alt)))) dtb__39))
  | Frontend_dAst.C_Expr_EIf (dtb__41, dtb__42, dtb__43, dtb__44) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__41)) ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__42)) (((v_exprRefsBF (fuel - 1)) bound) dtb__43)))
  | Frontend_dAst.C_Expr_EField (dtb__45, dtb__46, dtb__47) -> (((v_exprRefsBF (fuel - 1)) bound) dtb__45)
  | Frontend_dAst.C_Expr_ERecord (dtb__48, dtb__49, dtb__50) -> ((B_dData_dList.v_concatMap (fun (q : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (((v_exprRefsBF (fuel - 1)) bound) (B_dData_dPair.v_secondOf (Obj.magic q))))) dtb__49)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__51, dtb__52, dtb__53) -> ((B_dData_dList.v_append (((v_exprRefsBF (fuel - 1)) bound) dtb__51)) ((B_dData_dList.v_concatMap (fun (q : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (((v_exprRefsBF (fuel - 1)) bound) (B_dData_dPair.v_secondOf (Obj.magic q))))) dtb__52))
  | Frontend_dAst.C_Expr_EDo (dtb__54, dtb__55) -> (((v_refsOfStmtsF (fuel - 1)) bound) dtb__54)
  | Frontend_dAst.C_Expr_EInterp (dtb__56, dtb__57) -> (((v_refsOfInterpF (fuel - 1)) bound) dtb__56)
  | Frontend_dAst.C_Expr_EFloat (dtb__58, dtb__59) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 73 "Vuna/Compiler/Elab/Termination.vuna"
and v_refsOfInterpF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__60 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__62) -> (((v_refsOfInterpF (mc0 - 1)) mc1) dtb__61)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__63) -> ((B_dData_dList.v_append (((v_exprRefsBF (mc0 - 1)) mc1) dtb__63)) (((v_refsOfInterpF (mc0 - 1)) mc1) dtb__61))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 83 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBindsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((v_exprRefsBindingF (mc0 - 1)) mc1) dtb__64)) (((v_exprRefsBindsF (mc0 - 1)) mc1) dtb__65)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 91 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsBindingF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Binding) -> (match mc2 with
  | { Frontend_dAst.f_Binding_bindPat = dtb__66; Frontend_dAst.f_Binding_bindValue = dtb__67; Frontend_dAst.f_Binding_bindSig = dtb__68; Frontend_dAst.f_Binding_bindRef = dtb__69 } -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (match dtb__67 with
  | Frontend_dAst.C_BindingValue_BVal (dtb__70) -> (((v_exprRefsBF (mc0 - 1)) mc1) dtb__70)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__71) -> (((v_exprRefsClausesF (mc0 - 1)) mc1) dtb__71)
  | _ -> failwith "DT: impossible branch"
)) (match dtb__68 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (((v_exprRefsBF (mc0 - 1)) mc1) (dtb__72).Frontend_dAst.f_BindingSig_sigType)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
# 106 "Vuna/Compiler/Elab/Termination.vuna"
and v_exprRefsClausesF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((v_exprRefsBF (mc0 - 1)) ((B_dData_dList.v_append (v_patsNames (dtb__73).Frontend_dAst.f_LocalClause_lcPats)) mc1)) (dtb__73).Frontend_dAst.f_LocalClause_lcBody)) (((v_exprRefsClausesF (mc0 - 1)) mc1) dtb__74)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Termination.vuna"
let v_exprRefsB = (fun (bound : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (((v_exprRefsBF ((Frontend_dAstQuery.v_exprBudget 64) e)) bound) e))

# 122 "Vuna/Compiler/Elab/Termination.vuna"
let v_refsOfDef = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (c : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((v_exprRefsB (v_patsNames (B_dData_dPair.v_firstOf c))) (B_dData_dPair.v_secondOf c)))) clauses)))

# 125 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_mapEdges = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__75); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_filter (fun (r : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) r) mc0))) (v_refsOfDef (B_dData_dPair.v_secondOf dtb__75))) }, ((v_mapEdges mc0) dtb__76)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Termination.vuna"
let v_callGraph = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((v_mapEdges (B_dContainer_dHashMap.v_ofNames (Elab_dTermination_dMeasure.v_defNames defs))) defs))

# 133 "Vuna/Compiler/Elab/Termination.vuna"
let v_adjOf = (fun (n : string) (g : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> dtb__77
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Termination.vuna"
let v_adjTblOf = (fun (g : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 147 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_addSrcs = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__78) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> dtb__80
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_addSrcs mc0) dtb__79) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__78) (B_dData_dList.C_List__x58__x58_ (mc0, cur))) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_reverseAdjOf = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | { B_dData_dPair.f_Pair_first = dtb__83; B_dData_dPair.f_Pair_second = dtb__84 } -> (((v_addSrcs dtb__83) dtb__84) (v_reverseAdjOf dtb__82))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_replacePair = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (match dtb__85 with
  | { B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = dtb__88 } -> (if (dtb__87 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__86)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = dtb__88 }, (((v_replacePair mc0) mc1) dtb__86))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Termination.vuna"
let v_addEdge = (fun (n : string) (m : string) (acc : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((B_dData_dList.v_lookupPair n) acc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (((v_replacePair n) (B_dData_dList.C_List__x58__x58_ (m, dtb__89))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (m, B_dData_dList.C_List_Nil)) }, acc))
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_addEdges = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (((v_addEdges mc0) dtb__91) (((v_addEdge dtb__90) mc0) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_transposeGo = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (match dtb__92 with
  | { B_dData_dPair.f_Pair_first = dtb__94; B_dData_dPair.f_Pair_second = dtb__95 } -> ((v_transposeGo dtb__93) (((v_addEdges dtb__94) dtb__95) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Elab/Termination.vuna"
let[@tail_mod_cons] rec v_dedupTransposed = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__96 with
  | { B_dData_dPair.f_Pair_first = dtb__98; B_dData_dPair.f_Pair_second = dtb__99 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__98; B_dData_dPair.f_Pair_second = (Elab_dTermination_dMeasure.v_dedup dtb__99) }, (v_dedupTransposed dtb__97)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_edgeCount = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__100 with
  | { B_dData_dPair.f_Pair_first = dtb__102; B_dData_dPair.f_Pair_second = dtb__103 } -> ((B_dData_dList.v_length dtb__103) + (v_edgeCount dtb__101))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Elab/Termination.vuna"
let v_graphFuel = (fun (g : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (nodes : string B_dData_dList.t_List) -> (((4 * (B_dData_dList.v_length nodes)) + (4 * (v_edgeCount g))) + 16))

# 190 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfsPost = (fun (steps : (string, bool) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (g : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (post : string B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = visited; B_dData_dPair.f_Pair_second = post } else (let nd_uscrut5 = steps in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { B_dData_dPair.f_Pair_first = dtb__106; B_dData_dPair.f_Pair_second = dtb__107 } -> (if dtb__107 then (((((v_dfsPost dtb__105) (fuel - 1)) g) visited) (B_dData_dList.C_List__x58__x58_ (dtb__106, post))) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__106) visited) then (((((v_dfsPost dtb__105) (fuel - 1)) g) visited) post) else (((((v_dfsPost ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : string) -> { B_dData_dPair.f_Pair_first = (Obj.magic m); B_dData_dPair.f_Pair_second = false })) ((v_adjOf dtb__106) g))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__106; B_dData_dPair.f_Pair_second = true }, dtb__105)))) (fuel - 1)) g) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__106) true) visited)) post)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = visited; B_dData_dPair.f_Pair_second = post }
  | _ -> failwith "DT: impossible branch"
))))

# 200 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfsAll = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) (mc2 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (if (mc1 <= 0) then mc4 else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__108) mc3) then (((((v_dfsAll dtb__109) (mc1 - 1)) mc2) mc3) mc4) else (match (((((v_dfsPost (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__108; B_dData_dPair.f_Pair_second = false }, B_dData_dList.C_List_Nil))) mc1) mc2) mc3) mc4) with
  | { B_dData_dPair.f_Pair_first = dtb__110; B_dData_dPair.f_Pair_second = dtb__111 } -> (((((v_dfsAll dtb__109) (mc1 - 1)) mc2) dtb__110) dtb__111)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Termination.vuna"
let v_postOrder = (fun (gT : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (g : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (nodes : string B_dData_dList.t_List) -> (let post = (((((v_dfsAll nodes) ((v_graphFuel g) nodes)) gT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) in { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_length post) = (B_dData_dList.v_length nodes)); B_dData_dPair.f_Pair_second = post }))

# 219 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectComp = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) (mc2 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (if (mc1 <= 0) then { B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = false } } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__112) mc3) then (((((v_collectComp dtb__113) (mc1 - 1)) mc2) mc3) mc4) else (((((v_collectComp ((B_dData_dList.v_append ((v_adjOf dtb__112) mc2)) dtb__113)) (mc1 - 1)) mc2) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__112) true) mc3)) (B_dData_dList.C_List__x58__x58_ (dtb__112, mc4)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = true } }
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_sccOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) (mc2 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (if (mc1 <= 0) then { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 } else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__114) mc3) then (((((v_sccOf dtb__115) (mc1 - 1)) mc2) mc3) mc4) else (let nd_uscrut8 = (((((v_collectComp (B_dData_dList.C_List__x58__x58_ (dtb__114, B_dData_dList.C_List_Nil))) (mc1 - 1)) mc2) mc3) B_dData_dList.C_List_Nil) in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__116; B_dData_dPair.f_Pair_second = dtb__117 } -> (match dtb__117 with
  | { B_dData_dPair.f_Pair_first = dtb__118; B_dData_dPair.f_Pair_second = dtb__119 } -> (if dtb__119 then (((((v_sccOf dtb__115) (mc1 - 1)) mc2) dtb__116) (B_dData_dList.C_List__x58__x58_ (dtb__118, mc4))) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__118, mc4)) })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = mc4 }
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Elab/Termination.vuna"
let v_groupMessage = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__121) -> (match dtb__121 with
  | B_dData_dList.C_List_Nil -> (dtb__120 ^ " (recursive call does not structurally decrease)")
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
)
  | _ -> (String.concat "" ["recursive group {"; (Elab_dTermination_dMeasure.v_joinComma mc0); "} (mutual recursion: no parameter position decreases on every recursive call)"])
))

# 269 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_applyCallFields = (fun (mc0 : int) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Base_dDiag.t_Diagnostic) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | { B_dData_dPair.f_Pair_first = dtb__124; B_dData_dPair.f_Pair_second = dtb__125 } -> (match dtb__124 with
  | { B_dData_dPair.f_Pair_first = dtb__126; B_dData_dPair.f_Pair_second = dtb__127 } -> (match dtb__126 with
  | { B_dData_dPair.f_Pair_first = dtb__128; B_dData_dPair.f_Pair_second = dtb__129 } -> (((v_applyCallFields mc0) dtb__123) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldCall ({ Base_dDiag.f_CallInfo_callCallee = dtb__129; Base_dDiag.f_CallInfo_callArg = ("argument " ^ (string_of_int mc0)); Base_dDiag.f_CallInfo_callRelation = (Elab_dTermination_dMeasure.v_relText dtb__127); Base_dDiag.f_CallInfo_callSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__125)) }))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Termination.vuna"
let v_cannotProveMsgEdges = (fun (comp : string B_dData_dList.t_List) (p : int) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let desc = (v_groupMessage comp) in (let base = ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_CannotProveTermination (desc))) (B_dData_dVec.C_Vec__x58__x58_ (desc, B_dData_dVec.C_Vec_Nil))) in (((v_applyCallFields p) edges) (let nd_uscrut5 = edges in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> ((Base_dDiag.v_withFallbackSpan dtb__133) base)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsSynthetic) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 277 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectClauses = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : int) (mc5 : string) (mc6 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : (bool, (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (if (B_dData_dPair.v_firstOf mc7) then (let nd_uscrut11 = (((((((Elab_dTermination_dWalk.v_strClause mc1) mc2) mc3) mc4) mc5) mc6) dtb__134) in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__136; B_dData_dPair.f_Pair_second = dtb__137 } -> (if dtb__136 then ((((((((v_collectClauses dtb__135) mc1) mc2) mc3) mc4) mc5) mc6) { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf mc7)) dtb__137) }) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf mc7)) dtb__137) })))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiag.C_Check_OkC (mc7)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_collectMeasure = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : int) (mc5 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string B_dData_dList.t_List) (mc7 : (bool, (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__138, dtb__139) -> ((Base_dCommon.v_bind ((((((((v_collectClauses ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__138) mc1)) mc0) mc2) mc3) mc4) dtb__138) mc5) mc7)) (fun (acc2 : (bool, (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((((((((v_collectMeasure mc0) mc1) mc2) mc3) mc4) mc5) dtb__139) acc2)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Elab/Termination.vuna"
let v_emptyFail = (fun (p : int) -> { f_FailCandidate_fcRank = 0; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = B_dData_dList.C_List_Nil })

# 305 "Vuna/Compiler/Elab/Termination.vuna"
let v_hintRankOf = (fun (m : int) -> (if (m = Elab_dTermination_dMeasure.v_relMissingGuard) then 4 else (if (m = Elab_dTermination_dMeasure.v_relAscending) then 4 else (if (m = Elab_dTermination_dMeasure.v_relUnknownSize) then 3 else (if (m = Elab_dTermination_dMeasure.v_relOtherPosition) then 2 else (if (m = Elab_dTermination_dMeasure.v_relNoRelation) then 1 else 0))))))

# 315 "Vuna/Compiler/Elab/Termination.vuna"
let v_edgeRankOf = (fun (mc0 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__140; B_dData_dPair.f_Pair_second = dtb__141 } -> (match dtb__140 with
  | { B_dData_dPair.f_Pair_first = dtb__142; B_dData_dPair.f_Pair_second = dtb__143 } -> (match dtb__142 with
  | { B_dData_dPair.f_Pair_first = dtb__144; B_dData_dPair.f_Pair_second = dtb__145 } -> (v_hintRankOf dtb__143)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_edgesRankOf = (fun (mc0 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> ((Elab_dTermination_dMeasure.v_maxInt (v_edgeRankOf dtb__146)) (v_edgesRankOf dtb__147))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Elab/Termination.vuna"
let v_betterFail = (fun (p : int) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (best : t_FailCandidate) -> (let rank = (v_edgesRankOf edges) in (if (rank > (best).f_FailCandidate_fcRank) then { f_FailCandidate_fcRank = rank; f_FailCandidate_fcPos = p; f_FailCandidate_fcEdges = edges } else best)))

# 379 "Vuna/Compiler/Elab/Termination.vuna"
let v_posFactsFuelBound = 1024

# 390 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_computePosFactsWorkTbl = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (work : string B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = facts; B_dData_dPair.f_Pair_second = (Elab_dTermination_dMeasure.C_GiveUp_GaveUp ((String.concat "" ["\230\173\163\230\128\167\228\186\139\229\174\158\228\184\141\229\138\168\231\130\185\230\156\170\230\148\182\230\149\155\239\188\136\228\184\138\233\153\144 "; (string_of_int v_posFactsFuelBound); " \232\189\174\239\188\137"]))) } else (let scan = (((((Elab_dTermination_dWalk.v_posScanNames namesTbl) defTbl) (Elab_dTermination_dMeasure.v_posTblOf facts)) work) { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }) in (let fresh = ((Elab_dTermination_dMeasure.v_posFilterTbl (B_dData_dPair.v_firstOf scan)) (Elab_dTermination_dMeasure.v_posTblOf (B_dData_dPair.v_secondOf scan))) in (let newFacts = ((Elab_dTermination_dMeasure.v_posFilterTbl fresh) (Elab_dTermination_dMeasure.v_posTblOf facts)) in (let merged = ((Elab_dTermination_dMeasure.v_posUnionTbl facts) fresh) in (let nextWork = (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_adjOf n) rgT))) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) newFacts))) in (match nextWork with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = merged; B_dData_dPair.f_Pair_second = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | _ -> ((((((v_computePosFactsWorkTbl namesTbl) defTbl) rgT) (fuel - 1)) merged) nextWork)
))))))))

# 386 "Vuna/Compiler/Elab/Termination.vuna"
let v_computePosFactsWork = (fun (names : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (rgT : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (fuel : int) (facts : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (work : string B_dData_dList.t_List) -> ((((((v_computePosFactsWorkTbl (B_dContainer_dHashMap.v_ofNames names)) defTbl) rgT) fuel) facts) work))

# 412 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_dfunNames = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__148 with
  | Frontend_dAst.C_Decl_DFun (dtb__150, dtb__151, dtb__152, dtb__153) -> (B_dData_dList.C_List__x58__x58_ (dtb__150, (v_dfunNames dtb__149)))
  | Frontend_dAst.C_Decl_DInstance (dtb__154, dtb__155, dtb__156, dtb__157) -> ((B_dData_dList.v_append (v_dfunNames dtb__156)) (v_dfunNames dtb__149))
  | Frontend_dAst.C_Decl_DData (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> (v_dfunNames dtb__149)
  | Frontend_dAst.C_Decl_DAxiom (dtb__168, dtb__169, dtb__170) -> (v_dfunNames dtb__149)
  | Frontend_dAst.C_Decl_DExtern (dtb__171, dtb__172, dtb__173, dtb__174) -> (v_dfunNames dtb__149)
  | Frontend_dAst.C_Decl_DSig (dtb__175, dtb__176, dtb__177, dtb__178) -> (v_dfunNames dtb__149)
  | Frontend_dAst.C_Decl_DRecord (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> (v_dfunNames dtb__149)
  | Frontend_dAst.C_Decl_DClass (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190) -> (v_dfunNames dtb__149)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_anyOwnTbl = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__191) mc0) then true else ((v_anyOwnTbl mc0) dtb__192))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Elab/Termination.vuna"
let v_callMode = (fun (mc0 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__193; B_dData_dPair.f_Pair_second = dtb__194 } -> (match dtb__193 with
  | { B_dData_dPair.f_Pair_first = dtb__195; B_dData_dPair.f_Pair_second = dtb__196 } -> (match dtb__195 with
  | { B_dData_dPair.f_Pair_first = dtb__197; B_dData_dPair.f_Pair_second = dtb__198 } -> dtb__196
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_tryMeasureGo = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (remaining : int) (maxP : int) (lastP : int) (lastEdges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (best : t_FailCandidate) (gaveUp : Elab_dTermination_dMeasure.t_GiveUp) -> (if (remaining <= 0) then (let base = (if ((best).f_FailCandidate_fcRank > 0) then (((v_cannotProveMsgEdges comp) (best).f_FailCandidate_fcPos) (best).f_FailCandidate_fcEdges) else (((v_cannotProveMsgEdges comp) lastP) lastEdges)) in (if (Elab_dTermination_dMeasure.v_isGaveUp gaveUp) then (Base_dDiag.C_Check_ErrC ((((Elab_dTermination_dScc.v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail gaveUp)) base))) else (Base_dDiag.C_Check_ErrC (base)))) else (let p = (maxP - remaining) in (let nd_uscrut12 = ((((((((v_collectMeasure comp) defTbl) ctors) projs) p) facts) comp) { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }) in (match nd_uscrut12 with
  | Base_dDiag.C_Check_OkC (dtb__199) -> (match dtb__199 with
  | { B_dData_dPair.f_Pair_first = dtb__200; B_dData_dPair.f_Pair_second = dtb__201 } -> (if dtb__200 then (let modes = (Elab_dTermination_dMeasure.v_filterModes ((B_dData_dList.v_map v_callMode) dtb__201)) in (if (Elab_dTermination_dMeasure.v_notEmpty modes) then (if (Elab_dTermination_dMeasure.v_allSame modes) then (match ((Elab_dTermination_dMeasure.v_hasWeakCycle comp) dtb__201) with
  | { B_dData_dPair.f_Pair_first = dtb__202; B_dData_dPair.f_Pair_second = dtb__203 } -> (if (Elab_dTermination_dMeasure.v_isGaveUp dtb__203) then (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__201) best) ((Elab_dTermination_dMeasure.v_mergeGiveUp gaveUp) dtb__203)) else (if dtb__202 then (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__201) best) gaveUp) else (Base_dDiag.C_Check_OkC (0))))
  | _ -> failwith "DT: impossible branch"
) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__201) best) gaveUp)) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__201) best) gaveUp))) else (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (remaining - 1)) maxP) p) dtb__201) (((v_betterFail p) dtb__201) best)) gaveUp))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__204) -> (Base_dDiag.C_Check_ErrC (dtb__204))
  | _ -> failwith "DT: impossible branch"
)))))

# 329 "Vuna/Compiler/Elab/Termination.vuna"
let v_tryMeasure = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (p : int) (maxP : int) -> (((((((((((v_tryMeasureGo comp) defTbl) ctors) projs) facts) (maxP - p)) maxP) p) B_dData_dList.C_List_Nil) (v_emptyFail p)) Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp))

# 361 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkStrictGroup = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let factsTbl = (Elab_dTermination_dMeasure.v_posTblOf facts) in (match (((((((v_tryMeasure comp) defTbl) ctors) projs) factsTbl) 0) ((Elab_dTermination_dMeasure.v_maxArityOf comp) defTbl)) with
  | Base_dDiag.C_Check_OkC (dtb__205) -> (Base_dDiag.C_Check_OkC (dtb__205))
  | Base_dDiag.C_Check_ErrC (dtb__206) -> (match ((((((Elab_dTermination_dScc.v_tryFuelThread comp) defTbl) ctors) projs) factsTbl) dtb__206) with
  | Base_dDiag.C_Check_OkC (dtb__207) -> (Base_dDiag.C_Check_OkC (dtb__207))
  | Base_dDiag.C_Check_ErrC (dtb__208) -> ((((((Elab_dTermination_dScc.v_sctCheck comp) defTbl) ctors) projs) factsTbl) dtb__208)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 372 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkComp = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (match dtb__210 with
  | B_dData_dList.C_List_Nil -> (if ((B_dData_dList.v_memName dtb__209) ((v_adjOf dtb__209) mc4)) then (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5) else (Base_dDiag.C_Check_OkC (0)))
  | _ -> (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5)
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> (((((v_checkStrictGroup mc0) mc1) mc2) mc3) mc5)
))

# 474 "Vuna/Compiler/Elab/Termination.vuna"
let rec v_checkSccsWith = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc7 : Elab_dTermination_dMeasure.t_GiveUp) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (if ((v_anyOwnTbl mc0) dtb__211) then (match ((((((v_checkComp dtb__211) mc2) mc3) mc4) mc5) mc6) with
  | Base_dDiag.C_Check_ErrC (dtb__213) -> (Base_dDiag.C_Check_ErrC ((((Elab_dTermination_dScc.v_markGaveUp dtb__211) mc7) dtb__213)))
  | Base_dDiag.C_Check_OkC (dtb__214) -> ((Base_dCommon.v_bind ((((((((v_checkSccsWith mc0) dtb__212) mc2) mc3) mc4) mc5) mc6) mc7)) (fun (m : int) -> (Base_dDiag.C_Check_OkC ((dtb__214 + m)))))
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_checkSccsWith mc0) dtb__212) mc2) mc3) mc4) mc5) mc6) mc7))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationGroups = (fun (own : string B_dData_dList.t_List) (ownDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (depDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (tableDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let allDecls = ((B_dData_dList.v_append depDecls) ownDecls) in (let resolved = (Elab_dTermination_dMeasure.v_expandForwarders allDecls) in (let defs = (Elab_dTermination_dMeasure.v_groupDefs resolved) in (let defTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) defs) in (let ctors = (Elab_dTermination_dMeasure.v_ctorNamesOf ((B_dData_dList.v_append depDecls) tableDecls)) in (let projs = ((B_dData_dList.v_append (Elab_dTermination_dMeasure.v_projectionsOf defs)) (Elab_dTermination_dMeasure.v_fieldProjectionsOf ((B_dData_dList.v_append depDecls) tableDecls))) in (let g = (v_callGraph defs) in (let gT = (v_adjTblOf g) in (let nodes = (Elab_dTermination_dMeasure.v_defNames defs) in (let rgT = (v_reverseAdjOf g) in (let callerNames = ((B_dData_dList.v_filter (fun (n : string) -> (Elab_dTermination_dMeasure.v_notEmpty ((v_adjOf n) gT)))) nodes) in (let ownTbl = (B_dContainer_dHashMap.v_ofNames own) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Termination") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Termination") "term-facts") else 0) in (let fuel = ((v_graphFuel g) nodes) in (let postR = (((v_postOrder gT) g) nodes) in (let compsR = (((((v_sccOf (B_dData_dPair.v_secondOf postR)) fuel) rgT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) in (match ((((((v_computePosFactsWork nodes) defTbl) rgT) v_posFactsFuelBound) B_dData_dList.C_List_Nil) callerNames) with
  | { B_dData_dPair.f_Pair_first = dtb__215; B_dData_dPair.f_Pair_second = dtb__216 } -> (if (B_dData_dPair.v_firstOf postR) then (if (B_dData_dPair.v_firstOf compsR) then ((((((((v_checkSccsWith ownTbl) (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf compsR))) defTbl) ctors) projs) gT) dtb__215) dtb__216) else (Base_dDiag.v_icFuel "termination-scc")) else (Base_dDiag.v_icFuel "termination-scc"))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))

# 425 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationDeclsWith = (fun (own : string B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_checkTerminationGroups own) decls) B_dData_dList.C_List_Nil) decls))

# 407 "Vuna/Compiler/Elab/Termination.vuna"
let v_checkTerminationDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_checkTerminationDeclsWith (v_dfunNames decls)) decls))

# 296 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcRank = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__217; f_FailCandidate_fcPos = dtb__218; f_FailCandidate_fcEdges = dtb__219 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcPos = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__220; f_FailCandidate_fcPos = dtb__221; f_FailCandidate_fcEdges = dtb__222 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vuna/Compiler/Elab/Termination.vuna"
let v_fcEdges = (fun (p : t_FailCandidate) -> (match p with
  | { f_FailCandidate_fcRank = dtb__223; f_FailCandidate_fcPos = dtb__224; f_FailCandidate_fcEdges = dtb__225 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))
