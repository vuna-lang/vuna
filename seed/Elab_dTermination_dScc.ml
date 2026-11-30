open Vuna_runtime
type t_ScEdge = { f_ScEdge_edgeFrom : int; f_ScEdge_edgeTo : int; f_ScEdge_scStrictEdge : bool }

# 22 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_scIsStrict = (fun (m : int) -> (m <> 0))

# 25 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_maxBaseOf = (fun (mc0 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dPair.f_Pair_first = dtb__2; B_dData_dPair.f_Pair_second = dtb__3 } -> (match dtb__3 with
  | { B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = dtb__5 } -> (match dtb__5 with
  | { B_dData_dPair.f_Pair_first = dtb__6; B_dData_dPair.f_Pair_second = dtb__7 } -> ((Elab_dTermination_dMeasure.v_maxInt dtb__4) (v_maxBaseOf dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_insertEdge = (fun (mc0 : t_ScEdge) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if ((mc0).f_ScEdge_edgeFrom < (dtb__8).f_ScEdge_edgeFrom) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9)))) else (if ((mc0).f_ScEdge_edgeFrom = (dtb__8).f_ScEdge_edgeFrom) then (if ((mc0).f_ScEdge_edgeTo <= (dtb__8).f_ScEdge_edgeTo) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9)))) else (B_dData_dList.C_List__x58__x58_ (dtb__8, ((v_insertEdge mc0) dtb__9)))) else (B_dData_dList.C_List__x58__x58_ (dtb__8, ((v_insertEdge mc0) dtb__9)))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_sortEdges = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> ((v_insertEdge dtb__10) (v_sortEdges dtb__11))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_mergeStrict = (fun (a : t_ScEdge) (b : t_ScEdge) -> { f_ScEdge_edgeFrom = (a).f_ScEdge_edgeFrom; f_ScEdge_edgeTo = (a).f_ScEdge_edgeTo; f_ScEdge_scStrictEdge = (if (a).f_ScEdge_scStrictEdge then true else (b).f_ScEdge_scStrictEdge) })

# 46 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_compactEdges = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__12, B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((dtb__12).f_ScEdge_edgeFrom = (dtb__14).f_ScEdge_edgeFrom) then (if ((dtb__12).f_ScEdge_edgeTo = (dtb__14).f_ScEdge_edgeTo) then (B_dData_dList.C_List__x58__x58_ (((v_mergeStrict dtb__12) dtb__14), (v_compactEdges dtb__15))) else (B_dData_dList.C_List__x58__x58_ (dtb__12, (v_compactEdges dtb__13)))) else (B_dData_dList.C_List__x58__x58_ (dtb__12, (v_compactEdges dtb__13))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_canonEdges = (fun (edges : t_ScEdge B_dData_dList.t_List) -> (v_compactEdges (v_sortEdges edges)))

# 60 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_edgesEqCanon = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__18).f_ScEdge_edgeFrom = (dtb__20).f_ScEdge_edgeFrom) then (if ((dtb__18).f_ScEdge_edgeTo = (dtb__20).f_ScEdge_edgeTo) then (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) (dtb__18).f_ScEdge_scStrictEdge) (dtb__20).f_ScEdge_scStrictEdge) then ((v_edgesEqCanon dtb__19) dtb__21) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_edgesEq = (fun (a : t_ScEdge B_dData_dList.t_List) (b : t_ScEdge B_dData_dList.t_List) -> ((v_edgesEqCanon (v_canonEdges a)) (v_canonEdges b)))

# 76 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_combineWith = (fun (mc0 : t_ScEdge) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if ((mc0).f_ScEdge_edgeTo = (dtb__22).f_ScEdge_edgeFrom) then (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = (mc0).f_ScEdge_edgeFrom; f_ScEdge_edgeTo = (dtb__22).f_ScEdge_edgeTo; f_ScEdge_scStrictEdge = (if (mc0).f_ScEdge_scStrictEdge then true else (dtb__22).f_ScEdge_scStrictEdge) }, ((v_combineWith mc0) dtb__23))) else ((v_combineWith mc0) dtb__23))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_composeGo = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> ((B_dData_dList.v_append ((v_combineWith dtb__24) mc1)) ((v_composeGo dtb__25) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_composeEdges = (fun (g1 : t_ScEdge B_dData_dList.t_List) (g2 : t_ScEdge B_dData_dList.t_List) -> (v_canonEdges ((v_composeGo g1) g2)))

# 92 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_hasStrict = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26).f_ScEdge_scStrictEdge then true else (v_hasStrict dtb__27))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_graphIdempotent = (fun (edges : t_ScEdge B_dData_dList.t_List) -> ((v_edgesEq ((v_composeEdges edges) edges)) edges))

# 101 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_graphOK = (fun (edges : t_ScEdge B_dData_dList.t_List) -> (if (v_graphIdempotent edges) then (v_hasStrict edges) else true))

# 104 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_graphsOK = (fun (mc0 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (v_graphOK dtb__28) then (v_graphsOK dtb__29) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_tableGraphCap = 512

# 114 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_tableLookup = (fun (mc0 : (string, string) B_dData_dPair.t_Pair) (mc1 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | { B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = dtb__33 } -> (if ((B_dData_dPair.v_firstOf mc0) = (B_dData_dPair.v_firstOf dtb__32)) then (if ((B_dData_dPair.v_secondOf mc0) = (B_dData_dPair.v_secondOf dtb__32)) then (B_dData_dMaybe.C_Maybe_Just (dtb__33)) else ((v_tableLookup mc0) dtb__31)) else ((v_tableLookup mc0) dtb__31))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_graphListHas = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (if ((v_edgesEq mc0) dtb__34) then true else ((v_graphListHas mc0) dtb__35))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_graphListSubset = (fun (mc0 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((v_graphListHas dtb__36) mc1) then ((v_graphListSubset dtb__37) mc1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_tableAddPair = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List) (mc3 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__38 with
  | { B_dData_dPair.f_Pair_first = dtb__40; B_dData_dPair.f_Pair_second = dtb__41 } -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> (if (mc0 = dtb__42) then (if (mc1 = dtb__43) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc2, dtb__41)) }, dtb__39)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 }; B_dData_dPair.f_Pair_second = dtb__41 }, ((((v_tableAddPair mc0) mc1) mc2) dtb__39)))) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 }; B_dData_dPair.f_Pair_second = dtb__41 }, ((((v_tableAddPair mc0) mc1) mc2) dtb__39))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc2, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_tableAdd = (fun (f : string) (g : string) (edges : t_ScEdge B_dData_dList.t_List) (table : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((v_tableLookup { B_dData_dPair.f_Pair_first = f; B_dData_dPair.f_Pair_second = g }) table) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = ((((v_tableAddPair f) g) edges) table); B_dData_dPair.f_Pair_second = true }
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (if ((v_graphListHas edges) dtb__44) then { B_dData_dPair.f_Pair_first = table; B_dData_dPair.f_Pair_second = true } else (if ((B_dData_dList.v_length dtb__44) >= v_tableGraphCap) then { B_dData_dPair.f_Pair_first = table; B_dData_dPair.f_Pair_second = false } else { B_dData_dPair.f_Pair_first = ((((v_tableAddPair f) g) edges) table); B_dData_dPair.f_Pair_second = true }))
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_closureStepHs = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List) (mc3 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc4 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (let nd_uscrut8 = ((((v_tableAdd mc0) mc1) ((v_composeEdges mc2) dtb__45)) mc4) in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = dtb__48 } -> (if dtb__48 then (((((v_closureStepHs mc0) mc1) mc2) dtb__46) dtb__47) else { B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = false })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = true }
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_closureStepOneGo = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List) (mc3 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : bool) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | { B_dData_dPair.f_Pair_first = dtb__51; B_dData_dPair.f_Pair_second = dtb__52 } -> (match dtb__51 with
  | { B_dData_dPair.f_Pair_first = dtb__53; B_dData_dPair.f_Pair_second = dtb__54 } -> (if (dtb__53 = mc1) then (let nd_uscrut17 = (((((v_closureStepHs mc0) dtb__54) mc2) dtb__52) mc4) in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__55; B_dData_dPair.f_Pair_second = dtb__56 } -> (if dtb__56 then ((((((v_closureStepOneGo mc0) mc1) mc2) dtb__50) dtb__55) dtb__56) else { B_dData_dPair.f_Pair_first = dtb__55; B_dData_dPair.f_Pair_second = false })
  | _ -> failwith "DT: impossible branch"
)) else ((((((v_closureStepOneGo mc0) mc1) mc2) dtb__50) mc4) mc5))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc5 }
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_closureStepOne = (fun (f : string) (g : string) (a : t_ScEdge B_dData_dList.t_List) (table : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (acc : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((((v_closureStepOneGo f) g) a) table) acc) true))

# 173 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_closureStepGraphs = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc3 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (let nd_uscrut8 = (((((v_closureStepOne mc0) mc1) dtb__57) mc3) mc4) in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__59; B_dData_dPair.f_Pair_second = dtb__60 } -> (if dtb__60 then (((((v_closureStepGraphs mc0) mc1) dtb__58) mc3) dtb__59) else { B_dData_dPair.f_Pair_first = dtb__59; B_dData_dPair.f_Pair_second = false })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = true }
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_closureStepGo = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__61 with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> (match dtb__63 with
  | { B_dData_dPair.f_Pair_first = dtb__65; B_dData_dPair.f_Pair_second = dtb__66 } -> (let nd_uscrut14 = (((((v_closureStepGraphs dtb__65) dtb__66) dtb__64) mc1) mc2) in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = dtb__68 } -> (if dtb__68 then (((v_closureStepGo dtb__62) mc1) dtb__67) else { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = false })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = true }
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_closureStep = (fun (table : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_closureStepGo table) table) table))

# 193 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_tableSubset = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__69 with
  | { B_dData_dPair.f_Pair_first = dtb__71; B_dData_dPair.f_Pair_second = dtb__72 } -> (match ((v_tableLookup dtb__71) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (if ((v_graphListSubset dtb__72) dtb__73) then ((v_tableSubset dtb__70) mc1) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_tableSame = (fun (a : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_tableSubset a) b) else false))

# 200 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_closureLoop = (fun (table : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = table; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = fuel } } else (let nd_uscrut2 = (v_closureStep table) in (match nd_uscrut2 with
  | { B_dData_dPair.f_Pair_first = dtb__74; B_dData_dPair.f_Pair_second = dtb__75 } -> (if dtb__75 then (if ((v_tableSame table) dtb__74) then { B_dData_dPair.f_Pair_first = dtb__74; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = fuel } } else ((v_closureLoop dtb__74) (fuel - 1))) else { B_dData_dPair.f_Pair_first = dtb__74; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = fuel } })
  | _ -> failwith "DT: impossible branch"
))))

# 218 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_basesUpToGo = (fun (i : int) (acc : int B_dData_dList.t_List) -> (if (i <= 0) then (B_dData_dList.C_List__x58__x58_ (0, acc)) else ((v_basesUpToGo (i - 1)) (B_dData_dList.C_List__x58__x58_ (i, acc)))))

# 221 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_basesUpTo = (fun (n : int) -> (if (n < 0) then B_dData_dList.C_List_Nil else ((v_basesUpToGo n) B_dData_dList.C_List_Nil)))

# 224 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_hasBase = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (mc0 = dtb__76) then true else ((v_hasBase mc0) dtb__77))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_dedupBases = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((v_hasBase dtb__78) dtb__79) then (v_dedupBases dtb__79) else (B_dData_dList.C_List__x58__x58_ (dtb__78, (v_dedupBases dtb__79))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_bindingPatBinders = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 238 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_argBasesGoF = (fun (fuel : int) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__80, dtb__81) -> (let nd_uscrut6 = ((Elab_dTermination_dMeasure.v_sizeOfVarStrict dtb__80) sizes) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb__80) locals) then (v_basesUpTo (v_maxBaseOf sizes)) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (match dtb__82 with
  | { B_dData_dPair.f_Pair_first = dtb__83; B_dData_dPair.f_Pair_second = dtb__84 } -> (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_ELam (dtb__85, dtb__86, dtb__87) -> ((((v_argBasesGoF (fuel - 1)) sizes) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__85)) locals)) dtb__86)
  | Frontend_dAst.C_Expr_EApp (dtb__88, dtb__89, dtb__90) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__88)) ((((v_argBasesArgsF (fuel - 1)) sizes) locals) dtb__89))
  | Frontend_dAst.C_Expr_EPi (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__94)) ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__95))
  | Frontend_dAst.C_Expr_ELet (dtb__97, dtb__98, dtb__99, dtb__100) -> ((B_dData_dList.v_append ((((v_argBasesBindsF (fuel - 1)) sizes) locals) dtb__97)) ((((v_argBasesGoF (fuel - 1)) sizes) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingPatBinders) dtb__97)) locals)) dtb__98))
  | Frontend_dAst.C_Expr_ECase (dtb__101, dtb__102, dtb__103) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__101)) ((((v_argBasesAltsF (fuel - 1)) sizes) locals) dtb__102))
  | Frontend_dAst.C_Expr_EIf (dtb__104, dtb__105, dtb__106, dtb__107) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__104)) ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__105)) ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__106)))
  | Frontend_dAst.C_Expr_EField (dtb__108, dtb__109, dtb__110) -> ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__108)
  | Frontend_dAst.C_Expr_ERecord (dtb__111, dtb__112, dtb__113) -> ((((v_argBasesFieldsF (fuel - 1)) sizes) locals) dtb__112)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__114, dtb__115, dtb__116) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__114)) ((((v_argBasesFieldsF (fuel - 1)) sizes) locals) dtb__115))
  | Frontend_dAst.C_Expr_EDo (dtb__117, dtb__118) -> ((((v_argBasesStmtsF (fuel - 1)) sizes) locals) dtb__117)
  | Frontend_dAst.C_Expr_EInterp (dtb__119, dtb__120) -> ((((v_argBasesPartsF (fuel - 1)) sizes) locals) dtb__119)
  | Frontend_dAst.C_Expr_EInt (dtb__121, dtb__122) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__123, dtb__124) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EFloat (dtb__125, dtb__126) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 264 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesArgsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__127)) ((((v_argBasesArgsF (mc0 - 1)) mc1) mc2) dtb__128)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 272 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesFieldsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__129 with
  | { B_dData_dPair.f_Pair_first = dtb__131; B_dData_dPair.f_Pair_second = dtb__132 } -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__132)) ((((v_argBasesFieldsF (mc0 - 1)) mc1) mc2) dtb__130)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 280 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesBindsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesBindingF (mc0 - 1)) mc1) mc2) dtb__133)) ((((v_argBasesBindsF (mc0 - 1)) mc1) mc2) dtb__134)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 290 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesBindingF = (fun (fuel : int) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__136) -> ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__136)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__137) -> ((((v_argBasesClausesF (fuel - 1)) sizes) locals) dtb__137)
  | _ -> failwith "DT: impossible branch"
) in (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> ((B_dData_dList.v_append value) ((((v_argBasesGoF (fuel - 1)) sizes) locals) (dtb__135).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> value
  | _ -> failwith "DT: impossible branch"
))))
# 304 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesAltsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__138, dtb__139) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (dtb__138).Frontend_dAst.f_Alt_altPat)) mc2)) (dtb__138).Frontend_dAst.f_Alt_altBody)) ((((v_argBasesAltsF (mc0 - 1)) mc1) mc2) dtb__139)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 314 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesClausesF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__140).Frontend_dAst.f_LocalClause_lcPats)) mc2)) (dtb__140).Frontend_dAst.f_LocalClause_lcBody)) ((((v_argBasesClausesF (mc0 - 1)) mc1) mc2) dtb__141)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 324 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesStmtsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__142 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__144, dtb__145, dtb__146) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__145)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders dtb__144)) mc2)) dtb__143))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__147, dtb__148) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__147)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) mc2) dtb__143))
  | Frontend_dAst.C_DoStmt_DLet (dtb__149, dtb__150) -> ((B_dData_dList.v_append ((((v_argBasesBindsF (mc0 - 1)) mc1) mc2) dtb__149)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingPatBinders) dtb__149)) mc2)) dtb__143))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 335 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_argBasesPartsF = (fun (mc0 : int) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__151 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__153) -> ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__152)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__154) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__154)) ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__152))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_argBasesGo = (fun (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_argBasesGoF ((Frontend_dAstQuery.v_exprBudget 32) e)) sizes) locals) e))

# 215 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_argBases = (fun (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (v_dedupBases (((v_argBasesGo sizes) B_dData_dList.C_List_Nil) e)))

# 346 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_blindEdgesJ = (fun (arity : int) (i : int) -> (if (arity <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = (arity - 1); f_ScEdge_scStrictEdge = false }, ((v_blindEdgesJ (arity - 1)) i)))))

# 350 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_blindEdgesI = (fun (i : int) (arity : int) -> (if (i <= 0) then (if (i = 0) then ((v_blindEdgesJ arity) 0) else B_dData_dList.C_List_Nil) else ((B_dData_dList.v_append ((v_blindEdgesJ arity) i)) ((v_blindEdgesI (i - 1)) arity))))

# 357 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_blindEdges = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dWalk.t_Site) -> ((v_blindEdgesI ((Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dWalk.f_Site_siteCaller) defTbl)) - 1)) (Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dWalk.f_Site_siteCallee) defTbl))))

# 363 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_siteEdgeAt = (fun (i : int) (j : int) (deps : int B_dData_dList.t_List) (s : Elab_dTermination_dWalk.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (s).Elab_dTermination_dWalk.f_Site_siteArgs) j) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (match ((((((((Elab_dTermination_dMeasure.v_relOfArg i) dtb__155) (s).Elab_dTermination_dWalk.f_Site_siteSizes) ctors) projs) (s).Elab_dTermination_dWalk.f_Site_siteCaller) facts) (s).Elab_dTermination_dWalk.f_Site_siteRegion) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = (v_scIsStrict dtb__156) }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_hasBase i) deps) then (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = false }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_nthDeps = (fun (mc0 : int B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (mc1 <= 0) then dtb__157 else ((v_nthDeps dtb__158) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_siteEdgesJ = (fun (i : int) (count : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dWalk.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (count <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((((((v_siteEdgeAt i) (count - 1)) ((v_nthDeps deps) (count - 1))) s) ctors) projs) facts)) (((((((v_siteEdgesJ i) (count - 1)) deps) s) ctors) projs) facts))))

# 386 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_siteEdgesI = (fun (i : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dWalk.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (i <= 0) then (((((((v_siteEdgesJ 0) (B_dData_dList.v_length (s).Elab_dTermination_dWalk.f_Site_siteArgs)) deps) s) ctors) projs) facts) else ((B_dData_dList.v_append (((((((v_siteEdgesJ i) (B_dData_dList.v_length (s).Elab_dTermination_dWalk.f_Site_siteArgs)) deps) s) ctors) projs) facts)) ((((((v_siteEdgesI (i - 1)) deps) s) ctors) projs) facts))))

# 395 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_siteEdgesOf = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dWalk.t_Site) -> (if (s).Elab_dTermination_dWalk.f_Site_siteBlind then ((v_blindEdges defTbl) s) else ((((((v_siteEdgesI (v_maxBaseOf (s).Elab_dTermination_dWalk.f_Site_siteSizes)) ((B_dData_dList.v_map (v_argBases (s).Elab_dTermination_dWalk.f_Site_siteSizes)) (s).Elab_dTermination_dWalk.f_Site_siteArgs)) s) ctors) projs) facts)))

# 405 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_initialTableGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc6 : bool) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if mc6 then (match ((((v_tableAdd (dtb__159).Elab_dTermination_dWalk.f_Site_siteCaller) (dtb__159).Elab_dTermination_dWalk.f_Site_siteCallee) (((((v_siteEdgesOf mc0) mc2) mc3) mc4) dtb__159)) mc5) with
  | { B_dData_dPair.f_Pair_first = dtb__161; B_dData_dPair.f_Pair_second = dtb__162 } -> (((((((v_initialTableGo mc0) dtb__160) mc2) mc3) mc4) dtb__161) dtb__162)
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = mc5; B_dData_dPair.f_Pair_second = false })
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc5; B_dData_dPair.f_Pair_second = mc6 }
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_initialTable = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (((((((v_initialTableGo defTbl) sites) ctors) projs) facts) B_dData_dList.C_List_Nil) true))

# 418 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctClosureFuel = 240

# 422 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_sctCheckTable = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match dtb__163 with
  | { B_dData_dPair.f_Pair_first = dtb__165; B_dData_dPair.f_Pair_second = dtb__166 } -> (match dtb__165 with
  | { B_dData_dPair.f_Pair_first = dtb__167; B_dData_dPair.f_Pair_second = dtb__168 } -> (if (dtb__167 = dtb__168) then (if (v_graphsOK dtb__166) then (v_sctCheckTable dtb__164) else false) else (v_sctCheckTable dtb__164))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_sctBadGraphs = (fun (mc0 : string) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (v_graphOK dtb__169) then ((v_sctBadGraphs mc0) dtb__170) else (B_dData_dList.C_List__x58__x58_ (mc0, ((v_sctBadGraphs mc0) dtb__170))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_sctBadPairs = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (match dtb__171 with
  | { B_dData_dPair.f_Pair_first = dtb__173; B_dData_dPair.f_Pair_second = dtb__174 } -> (match dtb__173 with
  | { B_dData_dPair.f_Pair_first = dtb__175; B_dData_dPair.f_Pair_second = dtb__176 } -> (if (dtb__175 = dtb__176) then ((B_dData_dList.v_append ((v_sctBadGraphs dtb__175) dtb__174)) (v_sctBadPairs dtb__172)) else (v_sctBadPairs dtb__172))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_strictEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->>"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 442 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_weakEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 436 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_edgeText = (fun (e : t_ScEdge) -> (if (e).f_ScEdge_scStrictEdge then (v_strictEdgeText e) else (v_weakEdgeText e)))

# 445 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_edgesText = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (match dtb__178 with
  | B_dData_dList.C_List_Nil -> (v_edgeText dtb__177)
  | _ -> (String.concat "" [(v_edgeText dtb__177); ","; (v_edgesText dtb__178)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_badGraphText = (fun (mc0 : string) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (v_graphOK dtb__179) then ((v_badGraphText mc0) dtb__180) else (B_dData_dList.C_List__x58__x58_ ((String.concat "" [mc0; "{"; (v_edgesText dtb__179); "}"]), ((v_badGraphText mc0) dtb__180))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_sctBadText = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__181 with
  | { B_dData_dPair.f_Pair_first = dtb__183; B_dData_dPair.f_Pair_second = dtb__184 } -> (match dtb__183 with
  | { B_dData_dPair.f_Pair_first = dtb__185; B_dData_dPair.f_Pair_second = dtb__186 } -> (if (dtb__185 = dtb__186) then ((B_dData_dList.v_append ((v_badGraphText dtb__185) dtb__184)) (v_sctBadText dtb__182)) else (v_sctBadText dtb__182))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctDiag = (fun (table : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Elab_dTermination_dMeasure.v_joinComma (Elab_dTermination_dMeasure.v_dedup (v_sctBadText table))))

# 465 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_isBlindSite = (fun (s : Elab_dTermination_dWalk.t_Site) -> (s).Elab_dTermination_dWalk.f_Site_siteBlind)

# 468 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_blindPairText = (fun (s : Elab_dTermination_dWalk.t_Site) -> (String.concat "" [(s).Elab_dTermination_dWalk.f_Site_siteCaller; "->"; (s).Elab_dTermination_dWalk.f_Site_siteCallee]))

# 471 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_blindDetailOf = (fun (sites : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) -> (match (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_map v_blindPairText) ((B_dData_dList.v_filter v_isBlindSite) sites))) with
  | B_dData_dList.C_List_Nil -> ""
  | dtb__187 -> (String.concat "" ["SCT \230\156\170\232\175\134\229\136\171\232\176\131\231\148\168\239\188\154"; (Elab_dTermination_dMeasure.v_joinComma dtb__187); "\239\188\136callee \228\187\165\229\128\188\228\188\160\233\128\146\230\136\150\233\129\141\229\142\134\233\162\132\231\174\151\232\128\151\229\176\189\239\188\140\229\143\170\230\140\137\229\188\177\232\190\185\232\174\161\229\133\165\239\188\137"])
))

# 479 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_firstBlindSpan = (fun (mc0 : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (if (v_isBlindSite dtb__188) then (if ((Base_dSource.v_spanFile (dtb__188).Elab_dTermination_dWalk.f_Site_siteSpan) = "") then (v_firstBlindSpan dtb__189) else (B_dData_dMaybe.C_Maybe_Just ((dtb__188).Elab_dTermination_dWalk.f_Site_siteSpan))) else (v_firstBlindSpan dtb__189))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctBlindNote = (fun (sites : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) -> (if ((v_blindDetailOf sites) = "") then "" else (let d = (v_blindDetailOf sites) in (String.concat "" [" ["; d; "]"]))))

# 495 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_gaveUpDiagnostic = (fun (subject : string) (detail : string) (msg : Base_dDiag.t_Diagnostic) -> (let base = ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_TerminationBudgetExhausted (subject))) (B_dData_dVec.C_Vec__x58__x58_ (subject, B_dData_dVec.C_Vec_Nil))) in (let kept = { base with Base_dDiag.f_Diagnostic_diagLabels = (msg).Base_dDiag.f_Diagnostic_diagLabels; Base_dDiag.f_Diagnostic_diagFields = (msg).Base_dDiag.f_Diagnostic_diagFields } in ((Base_dDiag.v_appendMessage (String.concat "" [" ["; detail; "]"])) kept))))

# 503 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_markGaveUp = (fun (comp : string B_dData_dList.t_List) (g : Elab_dTermination_dMeasure.t_GiveUp) (msg : Base_dDiag.t_Diagnostic) -> (if (Elab_dTermination_dMeasure.v_isGaveUp g) then (if ((msg).Base_dDiag.f_Diagnostic_diagCode = "TC_CannotProveTermination") then (((v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail g)) msg) else msg) else msg))

# 513 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctGaveUpDetail = (String.concat "" ["size-change \229\155\190\233\151\173\229\140\133\230\156\170\230\148\182\230\149\155\239\188\136\230\175\143\229\175\185\229\135\189\230\149\176\228\184\138\233\153\144 "; (string_of_int v_tableGraphCap); " \229\188\160\229\155\190\239\188\140"; (string_of_int v_sctClosureFuel); " \232\189\174\239\188\137"])

# 522 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_countGraphs = (fun (mc0 : ((string, string) B_dData_dPair.t_Pair, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match dtb__190 with
  | { B_dData_dPair.f_Pair_first = dtb__192; B_dData_dPair.f_Pair_second = dtb__193 } -> ((B_dData_dList.v_length dtb__193) + (v_countGraphs dtb__191))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctCheckGo = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiag.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dWalk.v_siteCollect comp) ctors) projs) defTbl) facts) in (let blind = (v_blindDetailOf sites) in (let note = (v_sctBlindNote sites) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (let _u = ((Base_dObs.v_obsCounter "vuna.counter.term.scc_size") (B_dData_dList.v_length comp)) in (let _u = ((Base_dObs.v_obsCounter "vuna.counter.term.sites") (B_dData_dList.v_length sites)) in (match (((((v_initialTable defTbl) sites) ctors) projs) facts) with
  | { B_dData_dPair.f_Pair_first = dtb__194; B_dData_dPair.f_Pair_second = dtb__195 } -> (if dtb__195 then (let _u = ((Base_dObs.v_obsCounter "vuna.counter.term.graphs") (v_countGraphs dtb__194)) in (let nd_uscrut14 = ((v_closureLoop dtb__194) v_sctClosureFuel) in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__196; B_dData_dPair.f_Pair_second = dtb__197 } -> (match dtb__197 with
  | { B_dData_dPair.f_Pair_first = dtb__198; B_dData_dPair.f_Pair_second = dtb__199 } -> (let _u = ((Base_dObs.v_obsCounter "vuna.counter.term.closure_rounds") (v_sctClosureFuel - dtb__199)) in (let _u = ((Base_dObs.v_obsCounter "vuna.counter.term.graphs_final") (v_countGraphs dtb__196)) in (if dtb__198 then (if (v_sctCheckTable dtb__196) then (Base_dDiag.C_Check_OkC (0)) else (if (blind = "") then (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_appendMessage note) ((Base_dDiag.v_appendMessage (String.concat "" [" [SCT \230\151\160\228\184\139\233\153\141\231\142\175\239\188\154"; (v_sctDiag dtb__196); "]"])) msg)))) else (match (v_firstBlindSpan sites) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC ((((v_gaveUpDiagnostic subject) blind) msg)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan dtb__200) (((v_gaveUpDiagnostic subject) blind) msg))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 517 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_sctCheck = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiag.t_Diagnostic) -> ((Base_dObs.v_obsCheck "vuna.term.sct") (fun (_u : int) -> ((((((v_sctCheckGo comp) defTbl) ctors) projs) facts) msg))))

# 566 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_paramNamesOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__201 with
  | Frontend_dAst.C_Pat_PVar (dtb__203, dtb__204) -> (B_dData_dList.C_List__x58__x58_ (dtb__203, (v_paramNamesOf dtb__202)))
  | _ -> (v_paramNamesOf dtb__202)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_paramIndexGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match dtb__205 with
  | Frontend_dAst.C_Pat_PVar (dtb__207, dtb__208) -> (if (dtb__207 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_paramIndexGo dtb__206) mc1) (mc2 + 1)))
  | _ -> (((v_paramIndexGo dtb__206) mc1) (mc2 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_hasFuelGuardF = (fun (fuel : int) (p0 : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (match e with
  | Frontend_dAst.C_Expr_EIf (dtb__209, dtb__210, dtb__211, dtb__212) -> (match (Elab_dTermination_dMeasure.v_guardPosVar dtb__209) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> (dtb__213 = p0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__210) then true else (((v_hasFuelGuardF (fuel - 1)) p0) dtb__211))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__214, dtb__215, dtb__216) -> (((v_anyAltFuelGuardF (fuel - 1)) p0) dtb__215)
  | Frontend_dAst.C_Expr_ELet (dtb__217, dtb__218, dtb__219, dtb__220) -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__218) then true else (((v_anyBindFuelGuardF (fuel - 1)) p0) dtb__217))
  | Frontend_dAst.C_Expr_ELam (dtb__221, dtb__222, dtb__223) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__222)
  | _ -> false
)))
# 602 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_anyAltFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__224).Frontend_dAst.f_Alt_altBody) then true else (((v_anyAltFuelGuardF (mc0 - 1)) mc1) dtb__225)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 610 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_anyBindFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (if (mc0 <= 0) then false else (if (((v_bindingHasFuelGuardF (mc0 - 1)) mc1) dtb__226) then true else (((v_anyBindFuelGuardF (mc0 - 1)) mc1) dtb__227)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 618 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_bindingHasFuelGuardF = (fun (fuel : int) (p0 : string) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then false else (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__229) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__229)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__230) -> (((v_anyClauseFuelGuardF (fuel - 1)) p0) dtb__230)
  | _ -> failwith "DT: impossible branch"
) in (if value then true else (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (((v_hasFuelGuardF (fuel - 1)) p0) (dtb__228).Frontend_dAst.f_BindingSig_sigType)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))
# 635 "Vuna/Compiler/Elab/Termination/Scc.vuna"
and v_anyClauseFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__231).Frontend_dAst.f_LocalClause_lcBody) then true else (((v_anyClauseFuelGuardF (mc0 - 1)) mc1) dtb__232)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_hasFuelGuard = (fun (p0 : string) (e : Frontend_dAst.t_Expr) -> (((v_hasFuelGuardF ((Frontend_dAstQuery.v_exprBudget 32) e)) p0) e))

# 643 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_guardParamGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (if ((v_hasFuelGuard dtb__233) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__233)) else ((v_guardParamGo dtb__234) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 648 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_fuelParamNameOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> ((v_guardParamGo (v_paramNamesOf (B_dData_dPair.v_firstOf dtb__235))) (B_dData_dPair.v_secondOf dtb__235))
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_fuelParamIndexOf = (fun (callee : string) (callerFuel : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl callee) defTbl) with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (let pats = (B_dData_dPair.v_firstOf dtb__237) in (match ((v_fuelParamNameOf callee) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (((v_paramIndexGo pats) dtb__239) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_paramIndexGo pats) callerFuel) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (B_dData_dMaybe.C_Maybe_Just (dtb__240))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_callerFuelName = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf name) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> dtb__241
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (match (v_paramNamesOf (B_dData_dPair.v_firstOf dtb__242)) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> dtb__244
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_paramsOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (v_paramNamesOf (B_dData_dPair.v_firstOf dtb__246))
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_siteFuelStrict = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : int B_dData_dMaybe.t_Maybe) (mc3 : Elab_dTermination_dWalk.t_Site) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (mc3).Elab_dTermination_dWalk.f_Site_siteArgs) dtb__248) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = dtb__249 in (match nd_uscrut9 with
  | Frontend_dAst.C_Expr_EApp (dtb__250, dtb__251, dtb__252) -> (match dtb__250 with
  | Frontend_dAst.C_Expr_EVar (dtb__253, dtb__254) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__253) then (let nd_uscrut15 = dtb__251 in (match nd_uscrut15 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> (match dtb__255 with
  | Frontend_dAst.C_Expr_EVar (dtb__257, dtb__258) -> (match dtb__256 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (match dtb__259 with
  | Frontend_dAst.C_Expr_EInt (dtb__261, dtb__262) -> (match dtb__260 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__261 > 0) then ((B_dData_dList.v_memName dtb__257) mc0) else false) then (B_dData_dMaybe.C_Maybe_Just (true)) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
))
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> (let nd_uscrut10 = dtb__249 in (match nd_uscrut10 with
  | Frontend_dAst.C_Expr_EApp (dtb__264, dtb__265, dtb__266) -> (match dtb__264 with
  | Frontend_dAst.C_Expr_EVar (dtb__267, dtb__268) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__267) then (let nd_uscrut16 = dtb__265 in (match nd_uscrut16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> (match dtb__269 with
  | Frontend_dAst.C_Expr_EVar (dtb__271, dtb__272) -> (match dtb__270 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__273 with
  | Frontend_dAst.C_Expr_EInt (dtb__275, dtb__276) -> (match dtb__274 with
  | B_dData_dList.C_List_Nil -> (if (dtb__271 = dtb__263) then (if (dtb__275 > 0) then (B_dData_dMaybe.C_Maybe_Just (true)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__277, dtb__278) -> (if (dtb__277 = dtb__263) then (B_dData_dMaybe.C_Maybe_Just (false)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let rec v_fuelEdgesGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) (mc3 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280) -> (let inGroup = ((B_dData_dList.v_memName (dtb__279).Elab_dTermination_dWalk.f_Site_siteCallee) mc0) in (let mode = (let nd_uscrut8 = ((((v_siteFuelStrict ((v_paramsOf (dtb__279).Elab_dTermination_dWalk.f_Site_siteCaller) mc1)) ((v_fuelParamNameOf (dtb__279).Elab_dTermination_dWalk.f_Site_siteCaller) mc1)) (((v_fuelParamIndexOf (dtb__279).Elab_dTermination_dWalk.f_Site_siteCallee) ((v_callerFuelName (dtb__279).Elab_dTermination_dWalk.f_Site_siteCaller) mc1)) mc1)) dtb__279) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (if dtb__281 then 1 else 0)
  | _ -> failwith "DT: impossible branch"
)) in (let acc2 = (if inGroup then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = (dtb__279).Elab_dTermination_dWalk.f_Site_siteCaller; B_dData_dPair.f_Pair_second = (dtb__279).Elab_dTermination_dWalk.f_Site_siteCallee }; B_dData_dPair.f_Pair_second = mode }; B_dData_dPair.f_Pair_second = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 } }, mc3)) else mc3) in ((((v_fuelEdgesGo mc0) mc1) dtb__280) acc2))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_fuelEdgesOf = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dWalk.t_Site B_dData_dList.t_List) -> ((((v_fuelEdgesGo comp) defTbl) sites) B_dData_dList.C_List_Nil))

# 740 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_memberGuarded = (fun (f : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf f) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_unguardedOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (if ((v_memberGuarded dtb__283) mc1) then ((v_unguardedOf dtb__284) mc1) else (B_dData_dList.C_List__x58__x58_ (dtb__283, ((v_unguardedOf dtb__284) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_allWeakEdges = (fun (mc0 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> (match dtb__285 with
  | { B_dData_dPair.f_Pair_first = dtb__287; B_dData_dPair.f_Pair_second = dtb__288 } -> (match dtb__287 with
  | { B_dData_dPair.f_Pair_first = dtb__289; B_dData_dPair.f_Pair_second = dtb__290 } -> (match dtb__289 with
  | { B_dData_dPair.f_Pair_first = dtb__291; B_dData_dPair.f_Pair_second = dtb__292 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = dtb__291; B_dData_dPair.f_Pair_second = dtb__292 }; B_dData_dPair.f_Pair_second = 0 }; B_dData_dPair.f_Pair_second = dtb__288 }, (v_allWeakEdges dtb__286)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let[@tail_mod_cons] rec v_onlyUnguarded = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__293 with
  | { B_dData_dPair.f_Pair_first = dtb__295; B_dData_dPair.f_Pair_second = dtb__296 } -> (match dtb__295 with
  | { B_dData_dPair.f_Pair_first = dtb__297; B_dData_dPair.f_Pair_second = dtb__298 } -> (match dtb__297 with
  | { B_dData_dPair.f_Pair_first = dtb__299; B_dData_dPair.f_Pair_second = dtb__300 } -> (if ((B_dData_dList.v_memName dtb__299) mc0) then (if ((B_dData_dList.v_memName dtb__300) mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = dtb__299; B_dData_dPair.f_Pair_second = dtb__300 }; B_dData_dPair.f_Pair_second = dtb__298 }; B_dData_dPair.f_Pair_second = dtb__296 }, ((v_onlyUnguarded mc0) dtb__294))) else ((v_onlyUnguarded mc0) dtb__294)) else ((v_onlyUnguarded mc0) dtb__294))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_unguardedCycle = (fun (unguarded : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Elab_dTermination_dMeasure.v_hasWeakCycle unguarded) (v_allWeakEdges ((v_onlyUnguarded unguarded) edges))))

# 775 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_fuelAcceptable = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((v_unguardedOf comp) defTbl) with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | dtb__301 -> (match ((v_unguardedCycle dtb__301) edges) with
  | { B_dData_dPair.f_Pair_first = dtb__302; B_dData_dPair.f_Pair_second = dtb__303 } -> { B_dData_dPair.f_Pair_first = (if dtb__302 then false else true); B_dData_dPair.f_Pair_second = dtb__303 }
  | _ -> failwith "DT: impossible branch"
)
))

# 802 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_edgeModeOf = (fun (mc0 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__304; B_dData_dPair.f_Pair_second = dtb__305 } -> (match dtb__304 with
  | { B_dData_dPair.f_Pair_first = dtb__306; B_dData_dPair.f_Pair_second = dtb__307 } -> (match dtb__306 with
  | { B_dData_dPair.f_Pair_first = dtb__308; B_dData_dPair.f_Pair_second = dtb__309 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 783 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_tryFuelThread = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiag.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dWalk.v_siteCollect comp) ctors) projs) defTbl) facts) in (let edges = (((v_fuelEdgesOf comp) defTbl) sites) in (let strictCount = (B_dData_dList.v_length (Elab_dTermination_dMeasure.v_filterModes ((B_dData_dList.v_map v_edgeModeOf) edges))) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (if (strictCount <= 0) then (Base_dDiag.C_Check_ErrC (msg)) else (match (((v_fuelAcceptable comp) defTbl) edges) with
  | { B_dData_dPair.f_Pair_first = dtb__310; B_dData_dPair.f_Pair_second = dtb__311 } -> (match ((Elab_dTermination_dMeasure.v_hasWeakCycle comp) edges) with
  | { B_dData_dPair.f_Pair_first = dtb__312; B_dData_dPair.f_Pair_second = dtb__313 } -> (let gu = ((Elab_dTermination_dMeasure.v_mergeGiveUp dtb__311) dtb__313) in (if (Elab_dTermination_dMeasure.v_isGaveUp gu) then (Base_dDiag.C_Check_ErrC ((((v_gaveUpDiagnostic subject) (Elab_dTermination_dMeasure.v_gaveUpDetail gu)) msg))) else (if (if dtb__310 then (B_dData_dBool.v_not dtb__312) else false) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.C_Check_ErrC (msg)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 17 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_edgeFrom = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__314; f_ScEdge_edgeTo = dtb__315; f_ScEdge_scStrictEdge = dtb__316 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 18 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_edgeTo = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__317; f_ScEdge_edgeTo = dtb__318; f_ScEdge_scStrictEdge = dtb__319 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 19 "Vuna/Compiler/Elab/Termination/Scc.vuna"
let v_scStrictEdge = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__320; f_ScEdge_edgeTo = dtb__321; f_ScEdge_scStrictEdge = dtb__322 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))
