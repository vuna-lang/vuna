open Vuna_runtime
type t_ScEdge = { f_ScEdge_edgeFrom : int; f_ScEdge_edgeTo : int; f_ScEdge_scStrictEdge : bool }

# 24 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_scIsStrict = (fun (m : int) -> (m <> 0))

# 27 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_maxBaseOf = (fun (mc0 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__2; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__3; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__4; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__5 } -> ((Elab_dTermination_dMeasure.v_maxInt dtb__3) (v_maxBaseOf dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_insertEdge = (fun (mc0 : t_ScEdge) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((mc0).f_ScEdge_edgeFrom < (dtb__6).f_ScEdge_edgeFrom) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7)))) else (if ((mc0).f_ScEdge_edgeFrom = (dtb__6).f_ScEdge_edgeFrom) then (if ((mc0).f_ScEdge_edgeTo <= (dtb__6).f_ScEdge_edgeTo) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7)))) else (B_dData_dList.C_List__x58__x58_ (dtb__6, ((v_insertEdge mc0) dtb__7)))) else (B_dData_dList.C_List__x58__x58_ (dtb__6, ((v_insertEdge mc0) dtb__7)))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_sortEdges = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> ((v_insertEdge dtb__8) (v_sortEdges dtb__9))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_mergeStrict = (fun (a : t_ScEdge) (b : t_ScEdge) -> { f_ScEdge_edgeFrom = (a).f_ScEdge_edgeFrom; f_ScEdge_edgeTo = (a).f_ScEdge_edgeTo; f_ScEdge_scStrictEdge = (if (a).f_ScEdge_scStrictEdge then true else (b).f_ScEdge_scStrictEdge) })

# 48 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_compactEdges = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__11 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__10, B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((dtb__10).f_ScEdge_edgeFrom = (dtb__12).f_ScEdge_edgeFrom) then (if ((dtb__10).f_ScEdge_edgeTo = (dtb__12).f_ScEdge_edgeTo) then (B_dData_dList.C_List__x58__x58_ (((v_mergeStrict dtb__10) dtb__12), (v_compactEdges dtb__13))) else (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_compactEdges dtb__11)))) else (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_compactEdges dtb__11))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_canonEdges = (fun (edges : t_ScEdge B_dData_dList.t_List) -> (v_compactEdges (v_sortEdges edges)))

# 62 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_edgesEqCanon = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if ((dtb__16).f_ScEdge_edgeFrom = (dtb__18).f_ScEdge_edgeFrom) then (if ((dtb__16).f_ScEdge_edgeTo = (dtb__18).f_ScEdge_edgeTo) then (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) (dtb__16).f_ScEdge_scStrictEdge) (dtb__18).f_ScEdge_scStrictEdge) then ((v_edgesEqCanon dtb__17) dtb__19) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgesEq = (fun (a : t_ScEdge B_dData_dList.t_List) (b : t_ScEdge B_dData_dList.t_List) -> ((v_edgesEqCanon (v_canonEdges a)) (v_canonEdges b)))

# 78 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_combineWith = (fun (mc0 : t_ScEdge) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((mc0).f_ScEdge_edgeTo = (dtb__20).f_ScEdge_edgeFrom) then (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = (mc0).f_ScEdge_edgeFrom; f_ScEdge_edgeTo = (dtb__20).f_ScEdge_edgeTo; f_ScEdge_scStrictEdge = (if (mc0).f_ScEdge_scStrictEdge then true else (dtb__20).f_ScEdge_scStrictEdge) }, ((v_combineWith mc0) dtb__21))) else ((v_combineWith mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_composeGo = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> ((B_dData_dList.v_append ((v_combineWith dtb__22) mc1)) ((v_composeGo dtb__23) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_composeEdges = (fun (g1 : t_ScEdge B_dData_dList.t_List) (g2 : t_ScEdge B_dData_dList.t_List) -> (v_canonEdges ((v_composeGo g1) g2)))

# 94 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_hasStrict = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24).f_ScEdge_scStrictEdge then true else (v_hasStrict dtb__25))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_graphIdempotent = (fun (edges : t_ScEdge B_dData_dList.t_List) -> ((v_edgesEq ((v_composeEdges edges) edges)) edges))

# 103 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_graphOK = (fun (edges : t_ScEdge B_dData_dList.t_List) -> (if (v_graphIdempotent edges) then (v_hasStrict edges) else true))

# 106 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_graphsOK = (fun (mc0 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (v_graphOK dtb__26) then (v_graphsOK dtb__27) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableGraphCap = 512

# 119 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableLookup = (fun (f : string) (g : string) (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) f) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) dtb__28)
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableInsertPair = (fun (f : string) (g : string) (gs : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (let inner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) f) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> dtb__29
  | _ -> failwith "DT: impossible branch"
) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) f) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) gs) inner)) tbl)))

# 134 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_graphListHas = (fun (mc0 : t_ScEdge B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (if ((v_edgesEq mc0) dtb__30) then true else ((v_graphListHas mc0) dtb__31))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_graphListSubset = (fun (mc0 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (if ((v_graphListHas dtb__32) mc1) then ((v_graphListSubset dtb__33) mc1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableAddPair = (fun (f : string) (g : string) (edges : t_ScEdge B_dData_dList.t_List) (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (let gs = (match (((v_tableLookup f) g) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> dtb__34
  | _ -> failwith "DT: impossible branch"
) in ((((v_tableInsertPair f) g) (B_dData_dList.C_List__x58__x58_ (edges, gs))) tbl)))

# 151 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableAdd = (fun (f : string) (g : string) (edges : t_ScEdge B_dData_dList.t_List) (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match (((v_tableLookup f) g) table) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_tableAddPair f) g) edges) table); B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (if ((v_graphListHas edges) dtb__35) then { B_dData_dTuple.f_Tuple2_t2_u0 = table; B_dData_dTuple.f_Tuple2_t2_u1 = true } else (if ((B_dData_dList.v_length dtb__35) >= v_tableGraphCap) then { B_dData_dTuple.f_Tuple2_t2_u0 = table; B_dData_dTuple.f_Tuple2_t2_u1 = false } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_tableAddPair f) g) edges) table); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_innerEntries = (fun (mc0 : string) (mc1 : (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 }, ((v_innerEntries mc0) dtb__37)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_tableEntriesGo = (fun (mc0 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> ((B_dData_dList.v_append ((v_innerEntries dtb__42) (B_dContainer_dHashMap.v_toList dtb__43))) (v_tableEntriesGo dtb__41))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableEntries = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (v_tableEntriesGo (B_dContainer_dHashMap.v_toList tbl)))

# 176 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableSize = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (n : int) (p : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (n + (B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))))) 0) (v_tableEntries tbl)))

# 190 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_closureStepHsGraphs = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List) (mc3 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc4 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (let nd_uscrut8 = ((((v_tableAdd mc0) mc1) ((v_composeEdges mc2) dtb__44)) mc4) in (match nd_uscrut8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__47 } -> (if dtb__47 then (((((v_closureStepHsGraphs mc0) mc1) mc2) dtb__45) dtb__46) else { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_closureStepHs = (fun (mc0 : string) (mc1 : t_ScEdge B_dData_dList.t_List) (mc2 : (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (let nd_uscrut11 = (((((v_closureStepHsGraphs mc0) dtb__50) mc1) dtb__51) mc3) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if dtb__53 then ((((v_closureStepHs mc0) mc1) dtb__49) dtb__52) else { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | _ -> failwith "DT: impossible branch"
))

# 197 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_closureStepOne = (fun (f : string) (g : string) (a : t_ScEdge B_dData_dList.t_List) (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (acc : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) table) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> ((((v_closureStepHs f) a) (B_dContainer_dHashMap.v_toList dtb__54)) acc)
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_closureStepGraphs = (fun (mc0 : string) (mc1 : string) (mc2 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) (mc3 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (let nd_uscrut8 = (((((v_closureStepOne mc0) mc1) dtb__55) mc3) mc4) in (match nd_uscrut8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__57; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 } -> (if dtb__58 then (((((v_closureStepGraphs mc0) mc1) dtb__56) mc3) dtb__57) else { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__57; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_closureStepGo = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (match dtb__61 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (let nd_uscrut14 = (((((v_closureStepGraphs dtb__63) dtb__64) dtb__62) mc1) mc2) in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (if dtb__66 then (((v_closureStepGo dtb__60) mc1) dtb__65) else { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = true }
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_closureStep = (fun (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (((v_closureStepGo (v_tableEntries table)) table) table))

# 225 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_tableSubset = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 } -> (match dtb__69 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__71; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__72 } -> (match (((v_tableLookup dtb__71) dtb__72) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (if ((v_graphListSubset dtb__70) dtb__73) then ((v_tableSubset dtb__68) mc1) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tableSame = (fun (a : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (b : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (if ((B_dData_dList.v_length (v_tableEntries a)) = (B_dData_dList.v_length (v_tableEntries b))) then ((v_tableSubset (v_tableEntries a)) b) else false))

# 232 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_closureLoop = (fun (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (fuel : int) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple3_t3_u0 = table; B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = fuel } else (let nd_uscrut2 = (v_closureStep table) in (match nd_uscrut2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__74; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__75 } -> (if dtb__75 then (if ((v_tableSame table) dtb__74) then { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__74; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = fuel } else ((v_closureLoop dtb__74) (fuel - 1))) else { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__74; B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = fuel })
  | _ -> failwith "DT: impossible branch"
))))

# 250 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_basesUpToGo = (fun (i : int) (acc : int B_dData_dList.t_List) -> (if (i <= 0) then (B_dData_dList.C_List__x58__x58_ (0, acc)) else ((v_basesUpToGo (i - 1)) (B_dData_dList.C_List__x58__x58_ (i, acc)))))

# 253 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_basesUpTo = (fun (n : int) -> (if (n < 0) then B_dData_dList.C_List_Nil else ((v_basesUpToGo n) B_dData_dList.C_List_Nil)))

# 256 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_hasBase = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (mc0 = dtb__76) then true else ((v_hasBase mc0) dtb__77))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_dedupBases = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((v_hasBase dtb__78) dtb__79) then (v_dedupBases dtb__79) else (B_dData_dList.C_List__x58__x58_ (dtb__78, (v_dedupBases dtb__79))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_bindingPatBinders = (fun (b : Frontend_dAst.t_Binding) -> (Frontend_dAstWalk.v_patBinders (b).Frontend_dAst.f_Binding_bindPat))

# 270 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_argBasesGoF = (fun (fuel : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__80, dtb__81) -> (let nd_uscrut6 = ((Elab_dTermination_dMeasure.v_sizeOfVarStrict dtb__80) sizes) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb__80) locals) then (v_basesUpTo (v_maxBaseOf sizes)) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (match dtb__82 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__83; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__84; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__85 } -> (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_ELam (dtb__86, dtb__87, dtb__88) -> ((((v_argBasesGoF (fuel - 1)) sizes) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__86)) locals)) dtb__87)
  | Frontend_dAst.C_Expr_EApp (dtb__89, dtb__90, dtb__91) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__89)) ((((v_argBasesArgsF (fuel - 1)) sizes) locals) dtb__90))
  | Frontend_dAst.C_Expr_EPi (dtb__92, dtb__93, dtb__94, dtb__95, dtb__96, dtb__97) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__95)) ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__96))
  | Frontend_dAst.C_Expr_ELet (dtb__98, dtb__99, dtb__100, dtb__101) -> ((B_dData_dList.v_append ((((v_argBasesBindsF (fuel - 1)) sizes) locals) dtb__98)) ((((v_argBasesGoF (fuel - 1)) sizes) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingPatBinders) dtb__98)) locals)) dtb__99))
  | Frontend_dAst.C_Expr_ECase (dtb__102, dtb__103, dtb__104) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__102)) ((((v_argBasesAltsF (fuel - 1)) sizes) locals) dtb__103))
  | Frontend_dAst.C_Expr_EIf (dtb__105, dtb__106, dtb__107, dtb__108) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__105)) ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__106)) ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__107)))
  | Frontend_dAst.C_Expr_EField (dtb__109, dtb__110, dtb__111) -> ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__109)
  | Frontend_dAst.C_Expr_ERecord (dtb__112, dtb__113, dtb__114) -> ((((v_argBasesFieldsF (fuel - 1)) sizes) locals) dtb__113)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__115, dtb__116, dtb__117) -> ((B_dData_dList.v_append ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__115)) ((((v_argBasesFieldsF (fuel - 1)) sizes) locals) dtb__116))
  | Frontend_dAst.C_Expr_EDo (dtb__118, dtb__119) -> ((((v_argBasesStmtsF (fuel - 1)) sizes) locals) dtb__118)
  | Frontend_dAst.C_Expr_EInterp (dtb__120, dtb__121) -> ((((v_argBasesPartsF (fuel - 1)) sizes) locals) dtb__120)
  | Frontend_dAst.C_Expr_EInt (dtb__122, dtb__123) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EStr (dtb__124, dtb__125) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Expr_EFloat (dtb__126, dtb__127) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 296 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesArgsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__128)) ((((v_argBasesArgsF (mc0 - 1)) mc1) mc2) dtb__129)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 304 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesFieldsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__133)) ((((v_argBasesFieldsF (mc0 - 1)) mc1) mc2) dtb__131)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 312 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesBindsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesBindingF (mc0 - 1)) mc1) mc2) dtb__134)) ((((v_argBasesBindsF (mc0 - 1)) mc1) mc2) dtb__135)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 322 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesBindingF = (fun (fuel : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__137) -> ((((v_argBasesGoF (fuel - 1)) sizes) locals) dtb__137)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__138) -> ((((v_argBasesClausesF (fuel - 1)) sizes) locals) dtb__138)
  | _ -> failwith "DT: impossible branch"
) in (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append value) ((B_dData_dList.v_append ((((v_argBasesExprsF (fuel - 1)) sizes) locals) (dtb__136).Frontend_dAst.f_BindingSig_sigCtx)) ((((v_argBasesGoF (fuel - 1)) sizes) locals) (dtb__136).Frontend_dAst.f_BindingSig_sigType)))
  | B_dData_dMaybe.C_Maybe_Nothing -> value
  | _ -> failwith "DT: impossible branch"
))))
# 337 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesExprsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__139)) ((((v_argBasesExprsF (mc0 - 1)) mc1) mc2) dtb__140)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 345 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesAltsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (dtb__141).Frontend_dAst.f_Alt_altPat)) mc2)) (dtb__141).Frontend_dAst.f_Alt_altBody)) ((((v_argBasesAltsF (mc0 - 1)) mc1) mc2) dtb__142)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 355 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesClausesF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__143).Frontend_dAst.f_LocalClause_lcPats)) mc2)) (dtb__143).Frontend_dAst.f_LocalClause_lcBody)) ((((v_argBasesClausesF (mc0 - 1)) mc1) mc2) dtb__144)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 365 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesStmtsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__145 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__147, dtb__148, dtb__149) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__148)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders dtb__147)) mc2)) dtb__146))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__150, dtb__151) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__150)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) mc2) dtb__146))
  | Frontend_dAst.C_DoStmt_DLet (dtb__152, dtb__153) -> ((B_dData_dList.v_append ((((v_argBasesBindsF (mc0 - 1)) mc1) mc2) dtb__152)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingPatBinders) dtb__152)) mc2)) dtb__146))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 376 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesPartsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__154 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__156) -> ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__155)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__157) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__157)) ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__155))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_argBasesGo = (fun (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_argBasesGoF ((Frontend_dAstWeight.v_exprBudget 32) e)) sizes) locals) e))

# 247 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_argBases = (fun (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (v_dedupBases (((v_argBasesGo sizes) B_dData_dList.C_List_Nil) e)))

# 387 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_blindEdgesJ = (fun (arity : int) (i : int) -> (if (arity <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = (arity - 1); f_ScEdge_scStrictEdge = false }, ((v_blindEdgesJ (arity - 1)) i)))))

# 391 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_blindEdgesI = (fun (i : int) (arity : int) -> (if (i <= 0) then (if (i = 0) then ((v_blindEdgesJ arity) 0) else B_dData_dList.C_List_Nil) else ((B_dData_dList.v_append ((v_blindEdgesJ arity) i)) ((v_blindEdgesI (i - 1)) arity))))

# 398 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindEdges = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dVisit.t_Site) -> ((v_blindEdgesI ((Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dVisit.f_Site_siteCaller) defTbl)) - 1)) (Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dVisit.f_Site_siteCallee) defTbl))))

# 404 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteEdgeAt = (fun (i : int) (j : int) (deps : int B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (s).Elab_dTermination_dVisit.f_Site_siteArgs) j) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match ((((((((Elab_dTermination_dMeasure.v_relOfArg i) dtb__158) (s).Elab_dTermination_dVisit.f_Site_siteSizes) ctors) projs) (s).Elab_dTermination_dVisit.f_Site_siteCaller) facts) (s).Elab_dTermination_dVisit.f_Site_siteRegion) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = (v_scIsStrict dtb__159) }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_hasBase i) deps) then (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = false }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_nthDeps = (fun (mc0 : int B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (mc1 <= 0) then dtb__160 else ((v_nthDeps dtb__161) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_siteEdgesJ = (fun (i : int) (count : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (count <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((((((v_siteEdgeAt i) (count - 1)) ((v_nthDeps deps) (count - 1))) s) ctors) projs) facts)) (((((((v_siteEdgesJ i) (count - 1)) deps) s) ctors) projs) facts))))

# 427 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_siteEdgesI = (fun (i : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (i <= 0) then (((((((v_siteEdgesJ 0) (B_dData_dList.v_length (s).Elab_dTermination_dVisit.f_Site_siteArgs)) deps) s) ctors) projs) facts) else ((B_dData_dList.v_append (((((((v_siteEdgesJ i) (B_dData_dList.v_length (s).Elab_dTermination_dVisit.f_Site_siteArgs)) deps) s) ctors) projs) facts)) ((((((v_siteEdgesI (i - 1)) deps) s) ctors) projs) facts))))

# 436 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteEdgesOf = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dVisit.t_Site) -> (if (s).Elab_dTermination_dVisit.f_Site_siteBlind then ((v_blindEdges defTbl) s) else ((((((v_siteEdgesI (v_maxBaseOf (s).Elab_dTermination_dVisit.f_Site_siteSizes)) ((B_dData_dList.v_map (v_argBases (s).Elab_dTermination_dVisit.f_Site_siteSizes)) (s).Elab_dTermination_dVisit.f_Site_siteArgs)) s) ctors) projs) facts)))

# 447 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_initialTableGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (mc6 : bool) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if mc6 then (match ((((v_tableAdd (dtb__162).Elab_dTermination_dVisit.f_Site_siteCaller) (dtb__162).Elab_dTermination_dVisit.f_Site_siteCallee) (((((v_siteEdgesOf mc0) mc2) mc3) mc4) dtb__162)) mc5) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__165 } -> (((((((v_initialTableGo mc0) dtb__163) mc2) mc3) mc4) dtb__164) dtb__165)
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_initialTable = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (((((((v_initialTableGo defTbl) sites) ctors) projs) facts) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) true))

# 460 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctClosureFuel = 240

# 467 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_sctCheckEntries = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match dtb__166 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 } -> (match dtb__168 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__170; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__171 } -> (if (dtb__170 = dtb__171) then (if (v_graphsOK dtb__169) then (v_sctCheckEntries dtb__167) else false) else (v_sctCheckEntries dtb__167))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 464 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheckTable = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (v_sctCheckEntries (v_tableEntries tbl)))

# 475 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->>"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 478 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_weakEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 472 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeText = (fun (e : t_ScEdge) -> (if (e).f_ScEdge_scStrictEdge then (v_strictEdgeText e) else (v_weakEdgeText e)))

# 481 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_edgesText = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__173 with
  | B_dData_dList.C_List_Nil -> (v_edgeText dtb__172)
  | _ -> (String.concat "" [(v_edgeText dtb__172); ","; (v_edgesText dtb__173)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_badGraphText = (fun (mc0 : string) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (if (v_graphOK dtb__174) then ((v_badGraphText mc0) dtb__175) else (B_dData_dList.C_List__x58__x58_ ((String.concat "" [mc0; "{"; (v_edgesText dtb__174); "}"]), ((v_badGraphText mc0) dtb__175))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_sctBadTextGo = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (match dtb__178 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__181 } -> (if (dtb__180 = dtb__181) then ((B_dData_dList.v_append ((v_badGraphText dtb__180) dtb__179)) (v_sctBadTextGo dtb__177)) else (v_sctBadTextGo dtb__177))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctBadText = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (v_sctBadTextGo (v_tableEntries tbl)))

# 499 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctDiag = (fun (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (Elab_dTermination_dMeasure.v_joinComma (Elab_dTermination_dMeasure.v_dedup (v_sctBadText table))))

# 504 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_isBlindSite = (fun (s : Elab_dTermination_dVisit.t_Site) -> (s).Elab_dTermination_dVisit.f_Site_siteBlind)

# 507 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindPairText = (fun (s : Elab_dTermination_dVisit.t_Site) -> (String.concat "" [(s).Elab_dTermination_dVisit.f_Site_siteCaller; "->"; (s).Elab_dTermination_dVisit.f_Site_siteCallee]))

# 510 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindDetailOf = (fun (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (match (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_map v_blindPairText) ((B_dData_dList.v_filter v_isBlindSite) sites))) with
  | B_dData_dList.C_List_Nil -> ""
  | dtb__182 -> (String.concat "" ["SCT \230\156\170\232\175\134\229\136\171\232\176\131\231\148\168\239\188\154"; (Elab_dTermination_dMeasure.v_joinComma dtb__182); "\239\188\136callee \228\187\165\229\128\188\228\188\160\233\128\146\230\136\150\233\129\141\229\142\134\233\162\132\231\174\151\232\128\151\229\176\189\239\188\140\229\143\170\230\140\137\229\188\177\232\190\185\232\174\161\229\133\165\239\188\137"])
))

# 518 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_firstBlindSpan = (fun (mc0 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184) -> (if (v_isBlindSite dtb__183) then (if ((Base_dLoc.v_spanFile (dtb__183).Elab_dTermination_dVisit.f_Site_siteSpan) = "") then (v_firstBlindSpan dtb__184) else (B_dData_dMaybe.C_Maybe_Just ((dtb__183).Elab_dTermination_dVisit.f_Site_siteSpan))) else (v_firstBlindSpan dtb__184))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctBlindNote = (fun (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (if ((v_blindDetailOf sites) = "") then "" else (let d = (v_blindDetailOf sites) in (String.concat "" [" ["; d; "]"]))))

# 534 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_gaveUpDiagnostic = (fun (subject : string) (detail : string) (msg : Base_dDiagnostic.t_Diagnostic) -> (let base = ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_TerminationBudgetExhausted (subject))) (((dtp_arrayInsertAt [||]) 0) subject)) in (let kept = { base with Base_dDiagnostic.f_Diagnostic_diagLabels = (msg).Base_dDiagnostic.f_Diagnostic_diagLabels; Base_dDiagnostic.f_Diagnostic_diagFields = (msg).Base_dDiagnostic.f_Diagnostic_diagFields } in ((Base_dDiagnostic.v_appendMessage (String.concat "" [" ["; detail; "]"])) kept))))

# 542 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_markGaveUp = (fun (comp : string B_dData_dList.t_List) (g : Elab_dTermination_dMeasure.t_GiveUp) (msg : Base_dDiagnostic.t_Diagnostic) -> (if (Elab_dTermination_dMeasure.v_isGaveUp g) then (if ((msg).Base_dDiagnostic.f_Diagnostic_diagCode = "TC_CannotProveTermination") then (((v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail g)) msg) else msg) else msg))

# 552 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctGaveUpDetail = (String.concat "" ["size-change \229\155\190\233\151\173\229\140\133\230\156\170\230\148\182\230\149\155\239\188\136\230\175\143\229\175\185\229\135\189\230\149\176\228\184\138\233\153\144 "; (string_of_int v_tableGraphCap); " \229\188\160\229\155\190\239\188\140"; (string_of_int v_sctClosureFuel); " \232\189\174\239\188\137"])

# 561 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_countGraphs = v_tableSize

# 564 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheckGo = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dVisit.v_siteCollect comp) ctors) projs) defTbl) facts) in (let blind = (v_blindDetailOf sites) in (let note = (v_sctBlindNote sites) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.scc_size") (B_dData_dList.v_length comp)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.sites") (B_dData_dList.v_length sites)) in (match (((((v_initialTable defTbl) sites) ctors) projs) facts) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__185; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__186 } -> (if dtb__186 then (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.graphs") (v_countGraphs dtb__185)) in (match ((v_closureLoop dtb__185) v_sctClosureFuel) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__187; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__188; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__189 } -> (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.closure_rounds") (v_sctClosureFuel - dtb__189)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.graphs_final") (v_countGraphs dtb__187)) in (if dtb__188 then (if (v_sctCheckTable dtb__187) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (blind = "") then (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) ((Base_dDiagnostic.v_appendMessage (String.concat "" [" [SCT \230\151\160\228\184\139\233\153\141\231\142\175\239\188\154"; (v_sctDiag dtb__187); "]"])) msg)))) else (match (v_firstBlindSpan sites) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC ((((v_gaveUpDiagnostic subject) blind) msg)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__190) (((v_gaveUpDiagnostic subject) blind) msg))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 556 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheck = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> ((Base_dCompilerObs.v_obsCheck "vuna.term.sct") (fun (_u : int) -> ((((((v_sctCheckGo comp) defTbl) ctors) projs) facts) msg))))

# 604 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_paramNamesOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match dtb__191 with
  | Frontend_dAst.C_Pat_PVar (dtb__193, dtb__194) -> (B_dData_dList.C_List__x58__x58_ (dtb__193, (v_paramNamesOf dtb__192)))
  | _ -> (v_paramNamesOf dtb__192)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_paramIndexGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__195 with
  | Frontend_dAst.C_Pat_PVar (dtb__197, dtb__198) -> (if (dtb__197 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_paramIndexGo dtb__196) mc1) (mc2 + 1)))
  | _ -> (((v_paramIndexGo dtb__196) mc1) (mc2 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_hasFuelGuardF = (fun (fuel : int) (p0 : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (match e with
  | Frontend_dAst.C_Expr_EIf (dtb__199, dtb__200, dtb__201, dtb__202) -> (match (Elab_dTermination_dMeasure.v_guardPosVar dtb__199) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (dtb__203 = p0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__200) then true else (((v_hasFuelGuardF (fuel - 1)) p0) dtb__201))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__204, dtb__205, dtb__206) -> (((v_anyAltFuelGuardF (fuel - 1)) p0) dtb__205)
  | Frontend_dAst.C_Expr_ELet (dtb__207, dtb__208, dtb__209, dtb__210) -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__208) then true else (((v_anyBindFuelGuardF (fuel - 1)) p0) dtb__207))
  | Frontend_dAst.C_Expr_ELam (dtb__211, dtb__212, dtb__213) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__212)
  | Frontend_dAst.C_Expr_EVar (dtb__214, dtb__215) -> false
  | Frontend_dAst.C_Expr_EInt (dtb__216, dtb__217) -> false
  | Frontend_dAst.C_Expr_EStr (dtb__218, dtb__219) -> false
  | Frontend_dAst.C_Expr_EApp (dtb__220, dtb__221, dtb__222) -> false
  | Frontend_dAst.C_Expr_EPi (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228) -> false
  | Frontend_dAst.C_Expr_EField (dtb__229, dtb__230, dtb__231) -> false
  | Frontend_dAst.C_Expr_ERecord (dtb__232, dtb__233, dtb__234) -> false
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__235, dtb__236, dtb__237) -> false
  | Frontend_dAst.C_Expr_EDo (dtb__238, dtb__239) -> false
  | Frontend_dAst.C_Expr_EInterp (dtb__240, dtb__241) -> false
  | Frontend_dAst.C_Expr_EFloat (dtb__242, dtb__243) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 650 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyAltFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__244).Frontend_dAst.f_Alt_altBody) then true else (((v_anyAltFuelGuardF (mc0 - 1)) mc1) dtb__245)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 658 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyBindFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (if (mc0 <= 0) then false else (if (((v_bindingHasFuelGuardF (mc0 - 1)) mc1) dtb__246) then true else (((v_anyBindFuelGuardF (mc0 - 1)) mc1) dtb__247)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 666 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_bindingHasFuelGuardF = (fun (fuel : int) (p0 : string) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then false else (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__249) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__249)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__250) -> (((v_anyClauseFuelGuardF (fuel - 1)) p0) dtb__250)
  | _ -> failwith "DT: impossible branch"
) in (if value then true else (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (if (((v_hasFuelGuardF (fuel - 1)) p0) (dtb__248).Frontend_dAst.f_BindingSig_sigType) then true else (((v_anyFuelGuardExprsF (fuel - 1)) p0) (dtb__248).Frontend_dAst.f_BindingSig_sigCtx))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))
# 684 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyFuelGuardExprsF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) dtb__251) then true else (((v_anyFuelGuardExprsF (mc0 - 1)) mc1) dtb__252)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 692 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyClauseFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__253).Frontend_dAst.f_LocalClause_lcBody) then true else (((v_anyClauseFuelGuardF (mc0 - 1)) mc1) dtb__254)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_hasFuelGuard = (fun (p0 : string) (e : Frontend_dAst.t_Expr) -> (((v_hasFuelGuardF ((Frontend_dAstWeight.v_exprBudget 32) e)) p0) e))

# 700 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_guardParamGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> (if ((v_hasFuelGuard dtb__255) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__255)) else ((v_guardParamGo dtb__256) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelParamNameOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__257, dtb__258) -> ((v_guardParamGo (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__257))) (B_dData_dTuple_dOps.v_secondOf dtb__257))
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelParamIndexOf = (fun (callee : string) (callerFuel : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl callee) defTbl) with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (let pats = (B_dData_dTuple_dOps.v_firstOf dtb__259) in (match ((v_fuelParamNameOf callee) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (((v_paramIndexGo pats) dtb__261) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_paramIndexGo pats) callerFuel) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (B_dData_dMaybe.C_Maybe_Just (dtb__262))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 727 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_callerFuelName = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf name) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> dtb__263
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (match (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__264)) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__266, dtb__267) -> dtb__266
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_paramsOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__268))
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteFuelStrict = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : int B_dData_dMaybe.t_Maybe) (mc3 : Elab_dTermination_dVisit.t_Site) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (mc3).Elab_dTermination_dVisit.f_Site_siteArgs) dtb__270) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = dtb__271 in (match nd_uscrut9 with
  | Frontend_dAst.C_Expr_EApp (dtb__272, dtb__273, dtb__274) -> (match dtb__272 with
  | Frontend_dAst.C_Expr_EVar (dtb__275, dtb__276) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__275) then (let nd_uscrut15 = dtb__273 in (match nd_uscrut15 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__277 with
  | Frontend_dAst.C_Expr_EVar (dtb__279, dtb__280) -> (match dtb__278 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match dtb__281 with
  | Frontend_dAst.C_Expr_EInt (dtb__283, dtb__284) -> (match dtb__282 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__283 > 0) then ((B_dData_dList.v_memName dtb__279) mc0) else false) then (B_dData_dMaybe.C_Maybe_Just (true)) else (B_dData_dMaybe.C_Maybe_Just (false)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (let nd_uscrut10 = dtb__271 in (match nd_uscrut10 with
  | Frontend_dAst.C_Expr_EFloat (dtb__286, dtb__287) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInterp (dtb__288, dtb__289) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EDo (dtb__290, dtb__291) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__292, dtb__293, dtb__294) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecord (dtb__295, dtb__296, dtb__297) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EField (dtb__298, dtb__299, dtb__300) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EIf (dtb__301, dtb__302, dtb__303, dtb__304) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ECase (dtb__305, dtb__306, dtb__307) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELet (dtb__308, dtb__309, dtb__310, dtb__311) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__312, dtb__313, dtb__314, dtb__315, dtb__316, dtb__317) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EApp (dtb__318, dtb__319, dtb__320) -> (match dtb__318 with
  | Frontend_dAst.C_Expr_EVar (dtb__321, dtb__322) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__321) then (let nd_uscrut16 = dtb__319 in (match nd_uscrut16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__323, dtb__324) -> (match dtb__323 with
  | Frontend_dAst.C_Expr_EVar (dtb__325, dtb__326) -> (match dtb__324 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> (match dtb__327 with
  | Frontend_dAst.C_Expr_EInt (dtb__329, dtb__330) -> (match dtb__328 with
  | B_dData_dList.C_List_Nil -> (if (dtb__325 = dtb__285) then (if (dtb__329 > 0) then (B_dData_dMaybe.C_Maybe_Just (true)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Frontend_dAst.C_Expr_ELam (dtb__331, dtb__332, dtb__333) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EStr (dtb__334, dtb__335) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInt (dtb__336, dtb__337) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EVar (dtb__338, dtb__339) -> (if (dtb__338 = dtb__285) then (B_dData_dMaybe.C_Maybe_Just (false)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_fuelEdgesGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (mc3 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> (let inGroup = ((B_dData_dList.v_memName (dtb__340).Elab_dTermination_dVisit.f_Site_siteCallee) mc0) in (let mode = (let nd_uscrut8 = ((((v_siteFuelStrict ((v_paramsOf (dtb__340).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) ((v_fuelParamNameOf (dtb__340).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) (((v_fuelParamIndexOf (dtb__340).Elab_dTermination_dVisit.f_Site_siteCallee) ((v_callerFuelName (dtb__340).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) mc1)) dtb__340) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> (if dtb__342 then 1 else 0)
  | _ -> failwith "DT: impossible branch"
)) in (let acc2 = (if inGroup then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__340).Elab_dTermination_dVisit.f_Site_siteCaller; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__340).Elab_dTermination_dVisit.f_Site_siteCallee }; B_dData_dTuple.f_Tuple2_t2_u1 = mode }; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 } }, mc3)) else mc3) in ((((v_fuelEdgesGo mc0) mc1) dtb__341) acc2))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelEdgesOf = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> ((((v_fuelEdgesGo comp) defTbl) sites) B_dData_dList.C_List_Nil))

# 810 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_memberGuarded = (fun (f : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf f) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 816 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_unguardedOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (if ((v_memberGuarded dtb__344) mc1) then ((v_unguardedOf dtb__345) mc1) else (B_dData_dList.C_List__x58__x58_ (dtb__344, ((v_unguardedOf dtb__345) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_allWeakEdges = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__346 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 } -> (match dtb__348 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__351 } -> (match dtb__350 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__352; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__353 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__352; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__353 }; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 }, (v_allWeakEdges dtb__347)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_onlyUnguarded = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__354, dtb__355) -> (match dtb__354 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__356; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 } -> (match dtb__356 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__358; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__359 } -> (match dtb__358 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__361 } -> (if ((B_dData_dList.v_memName dtb__360) mc0) then (if ((B_dData_dList.v_memName dtb__361) mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__361 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__359 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 }, ((v_onlyUnguarded mc0) dtb__355))) else ((v_onlyUnguarded mc0) dtb__355)) else ((v_onlyUnguarded mc0) dtb__355))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 838 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_unguardedCycle = (fun (unguarded : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Elab_dTermination_dMeasure.v_hasWeakCycle unguarded) (v_allWeakEdges ((v_onlyUnguarded unguarded) edges))))

# 845 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelAcceptable = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((v_unguardedOf comp) defTbl) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | dtb__362 -> (match ((v_unguardedCycle dtb__362) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__363; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__364 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__363 then false else true); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__364 }
  | _ -> failwith "DT: impossible branch"
)
))

# 872 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeModeOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__366 } -> (match dtb__365 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__367; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__368 } -> (match dtb__367 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__369; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__370 } -> dtb__368
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 853 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tryFuelThread = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dVisit.v_siteCollect comp) ctors) projs) defTbl) facts) in (let edges = (((v_fuelEdgesOf comp) defTbl) sites) in (let strictCount = (B_dData_dList.v_length (Elab_dTermination_dMeasure.v_filterModes ((B_dData_dList.v_map v_edgeModeOf) edges))) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (if (strictCount <= 0) then (Base_dDiagnostic.C_Check_ErrC (msg)) else (match (((v_fuelAcceptable comp) defTbl) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__371; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__372 } -> (match ((Elab_dTermination_dMeasure.v_hasWeakCycle comp) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__373; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__374 } -> (let gu = ((Elab_dTermination_dMeasure.v_mergeGiveUp dtb__372) dtb__374) in (if (Elab_dTermination_dMeasure.v_isGaveUp gu) then (Base_dDiagnostic.C_Check_ErrC ((((v_gaveUpDiagnostic subject) (Elab_dTermination_dMeasure.v_gaveUpDetail gu)) msg))) else (if (if dtb__371 then (B_dData_dBool.v_not dtb__373) else false) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.C_Check_ErrC (msg)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 886 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_upFactHas = (fun (mc0 : string) (mc1 : string) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__375 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 } -> (if (dtb__377 = mc0) then (if (dtb__378 = mc1) then true else (((v_upFactHas mc0) mc1) dtb__376)) else (((v_upFactHas mc0) mc1) dtb__376))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 892 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_dropUpFacts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (match dtb__379 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__381; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__382 } -> (if ((B_dData_dList.v_memName dtb__381) mc0) then ((v_dropUpFacts mc0) dtb__380) else (if ((B_dData_dList.v_memName dtb__382) mc0) then ((v_dropUpFacts mc0) dtb__380) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__381; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__382 }, ((v_dropUpFacts mc0) dtb__380)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 900 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictThenPair = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (Elab_dTermination_dMeasure.v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__383) -> (match dtb__383 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__384; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__385 } -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__384) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__385) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (if (if (op = "lt") then true else (op = "<")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__386; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 })) else (if (if (op = "gt") then true else (op = ">")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__387; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__386 })) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 916 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictElsePair = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (Elab_dTermination_dMeasure.v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__389; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__390 } -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__389) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__390) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (if (if (op = "le") then true else (op = "<=")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__392; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__391 })) else (if (if (op = "ge") then true else (op = ">=")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__391; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 })) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 933 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_strictThenFacts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__393, dtb__394, dtb__395) -> (match dtb__393 with
  | Frontend_dAst.C_Expr_EVar (dtb__396, dtb__397) -> (let opn = (Elab_dTermination_dMeasure.v_cmpOpOf (Elab_dTermination_dMeasure.v_opBaseName dtb__396)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__394 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (match dtb__399 with
  | B_dData_dList.C_List__x58__x58_ (dtb__400, dtb__401) -> (match dtb__401 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (v_strictThenFacts dtb__398)) (v_strictThenFacts dtb__400))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then B_dData_dList.C_List_Nil else (match ((v_strictThenPair opn) dtb__394) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (B_dData_dList.C_List__x58__x58_ (dtb__402, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__403, dtb__404, dtb__405, dtb__406) -> (match dtb__405 with
  | Frontend_dAst.C_Expr_EInt (dtb__407, dtb__408) -> (if (dtb__407 = 0) then ((B_dData_dList.v_append (v_strictThenFacts dtb__403)) (v_strictThenFacts dtb__404)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 955 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_strictElseFacts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__409, dtb__410, dtb__411) -> (match dtb__409 with
  | Frontend_dAst.C_Expr_EVar (dtb__412, dtb__413) -> (let opn = (Elab_dTermination_dMeasure.v_cmpOpOf (Elab_dTermination_dMeasure.v_opBaseName dtb__412)) in (if (opn = "||") then (let nd_uscrut7 = dtb__410 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (match dtb__415 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (match dtb__417 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (v_strictElseFacts dtb__414)) (v_strictElseFacts dtb__416))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "&&") then B_dData_dList.C_List_Nil else (match ((v_strictElsePair opn) dtb__410) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (B_dData_dList.C_List__x58__x58_ (dtb__418, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__419, dtb__420, dtb__421, dtb__422) -> (match dtb__420 with
  | Frontend_dAst.C_Expr_EInt (dtb__423, dtb__424) -> (if (dtb__423 <> 0) then ((B_dData_dList.v_append (v_strictElseFacts dtb__419)) (v_strictElseFacts dtb__421)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 976 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sizeBaseIs = (fun (p : int) (x : string) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match ((Elab_dTermination_dMeasure.v_sizeOfVarStrict x) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__425) -> (match dtb__425 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__426; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__427; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__428 } -> (if (dtb__426 = p) then (dtb__427 = 0) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundStepOf = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__429, dtb__430) -> (match dtb__429 with
  | Frontend_dAst.C_Expr_EInt (dtb__431, dtb__432) -> (match dtb__430 with
  | B_dData_dList.C_List__x58__x58_ (dtb__433, dtb__434) -> (match dtb__433 with
  | Frontend_dAst.C_Expr_EVar (dtb__435, dtb__436) -> (match dtb__434 with
  | B_dData_dList.C_List_Nil -> (if (dtb__431 = 1) then (B_dData_dMaybe.C_Maybe_Just (dtb__435)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__437, dtb__438) -> (match dtb__430 with
  | B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__440) -> (match dtb__439 with
  | Frontend_dAst.C_Expr_EInt (dtb__441, dtb__442) -> (match dtb__440 with
  | B_dData_dList.C_List_Nil -> (if (dtb__441 = 1) then (B_dData_dMaybe.C_Maybe_Just (dtb__437)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 991 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundCallOk = (fun (p : int) (b : int) (arity : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if ((B_dData_dList.v_length args) < arity) then false else (let nd_uscrut6 = ((Elab_dTermination_dMeasure.v_nthExpr args) p) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__443) -> (match dtb__443 with
  | Frontend_dAst.C_Expr_EApp (dtb__444, dtb__445, dtb__446) -> (match dtb__444 with
  | Frontend_dAst.C_Expr_EVar (dtb__447, dtb__448) -> (if (Elab_dTermination_dMeasure.v_isAddOpName dtb__447) then (match (v_boundStepOf dtb__445) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__449) -> (if (((v_sizeBaseIs p) dtb__449) sizes) then (let nd_uscrut16 = ((Elab_dTermination_dMeasure.v_nthExpr args) b) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__450) -> (match dtb__450 with
  | Frontend_dAst.C_Expr_EVar (dtb__451, dtb__452) -> (if (((v_sizeBaseIs b) dtb__451) sizes) then (((v_upFactHas dtb__449) dtb__451) facts) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))))

# 1013 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_resAdd = (fun (a : (bool, int) B_dData_dTuple.t_Tuple2) (b : (bool, int) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (B_dData_dTuple_dOps.v_firstOf a) then (B_dData_dTuple_dOps.v_firstOf b) else false); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dTuple_dOps.v_secondOf a) + (B_dData_dTuple_dOps.v_secondOf b)) })

# 1017 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_callSpine = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__453, dtb__454, dtb__455) -> (let inner = (v_callSpine dtb__453) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf inner)) dtb__454) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 1025 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_boundArgsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__456, dtb__457) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__456)) ((((((((v_boundArgsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__457)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1036 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundFieldsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__460; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__461 } -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__461)) ((((((((v_boundFieldsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__459)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1047 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundPartsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match dtb__462 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__464) -> ((((((((v_boundPartsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__463)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__465) -> ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__465)) ((((((((v_boundPartsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__463))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1058 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundAltsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__467) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders (dtb__466).Frontend_dAst.f_Alt_altPat)) mc6)) (dtb__466).Frontend_dAst.f_Alt_altBody)) ((((((((v_boundAltsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__467)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1069 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundClausesRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) ((v_dropUpFacts ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__468).Frontend_dAst.f_LocalClause_lcPats)) mc6)) (dtb__468).Frontend_dAst.f_LocalClause_lcBody)) ((((((((v_boundClausesRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__469)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1080 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundBindingRes = (fun (fuel : int) (f : string) (arity : int) (p : int) (b : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (bd : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match (bd).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__470) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__470)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__471) -> ((((((((v_boundClausesRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__471)
  | _ -> failwith "DT: impossible branch"
)))
# 1090 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundBindsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__472, dtb__473) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } else (let r = ((((((((v_boundBindingRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__472) in (let facts2 = ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders (dtb__472).Frontend_dAst.f_Binding_bindPat)) mc6) in (let more = ((((((((v_boundBindsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) facts2) dtb__473) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))
# 1103 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundStmtsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__474, dtb__475) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } else (match dtb__474 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__476, dtb__477, dtb__478) -> (let r = ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__477) in (let facts2 = ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders dtb__476)) mc6) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) facts2) dtb__475) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) })))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__479, dtb__480) -> (let r = ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__479) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__475) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))
  | Frontend_dAst.C_DoStmt_DLet (dtb__481, dtb__482) -> (let r = ((((((((v_boundBindsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__481) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (B_dData_dTuple_dOps.v_secondOf r)) dtb__475) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd (B_dData_dTuple_dOps.v_firstOf r)) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))
# 1129 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundWalk = (fun (fuel : int) (f : string) (arity : int) (p : int) (b : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__483, dtb__484, dtb__485) -> (let flat = (v_callSpine (Frontend_dAst.C_Expr_EApp (dtb__483, dtb__484, dtb__485))) in (let head = (B_dData_dTuple_dOps.v_firstOf flat) in (let cargs = (B_dData_dTuple_dOps.v_secondOf flat) in (match head with
  | Frontend_dAst.C_Expr_EVar (dtb__486, dtb__487) -> (if (dtb__486 = f) then ((v_resAdd { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_boundCallOk p) b) arity) sizes) facts) cargs); B_dData_dTuple.f_Tuple2_t2_u1 = 1 }) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs)) else ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) (Frontend_dAst.C_Expr_EVar (dtb__486, dtb__487)))) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs)))
  | _ -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) head)) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs))
))))
  | Frontend_dAst.C_Expr_EIf (dtb__488, dtb__489, dtb__490, dtb__491) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__488)) ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((B_dData_dList.v_append (v_strictThenFacts dtb__488)) facts)) dtb__489)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((B_dData_dList.v_append (v_strictElseFacts dtb__488)) facts)) dtb__490)))
  | Frontend_dAst.C_Expr_ECase (dtb__492, dtb__493, dtb__494) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__492)) ((((((((v_boundAltsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__493))
  | Frontend_dAst.C_Expr_ELam (dtb__495, dtb__496, dtb__497) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((v_dropUpFacts ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__495)) facts)) dtb__496)
  | Frontend_dAst.C_Expr_ELet (dtb__498, dtb__499, dtb__500, dtb__501) -> (let br = ((((((((v_boundBindsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__498) in ((v_resAdd (B_dData_dTuple_dOps.v_firstOf br)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) (B_dData_dTuple_dOps.v_secondOf br)) dtb__499)))
  | Frontend_dAst.C_Expr_EPi (dtb__502, dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__505)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__506))
  | Frontend_dAst.C_Expr_EField (dtb__508, dtb__509, dtb__510) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__508)
  | Frontend_dAst.C_Expr_ERecord (dtb__511, dtb__512, dtb__513) -> ((((((((v_boundFieldsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__512)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__514, dtb__515, dtb__516) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__514)) ((((((((v_boundFieldsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__515))
  | Frontend_dAst.C_Expr_EDo (dtb__517, dtb__518) -> (B_dData_dTuple_dOps.v_firstOf ((((((((v_boundStmtsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__517))
  | Frontend_dAst.C_Expr_EInterp (dtb__519, dtb__520) -> ((((((((v_boundPartsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__519)
  | Frontend_dAst.C_Expr_EVar (dtb__521, dtb__522) -> (if (dtb__521 = f) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })
  | Frontend_dAst.C_Expr_EInt (dtb__523, dtb__524) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | Frontend_dAst.C_Expr_EStr (dtb__525, dtb__526) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | Frontend_dAst.C_Expr_EFloat (dtb__527, dtb__528) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
)))

# 1166 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_boundClauseGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : (bool, int) B_dData_dTuple.t_Tuple2) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (if (B_dData_dTuple_dOps.v_firstOf mc5) then (let sizes = (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dTuple_dOps.v_firstOf dtb__529)) in (let r = ((((((((v_boundWalk ((Frontend_dAstWeight.v_exprBudget 64) (B_dData_dTuple_dOps.v_secondOf dtb__529))) mc0) mc1) mc2) mc3) sizes) B_dData_dList.C_List_Nil) (B_dData_dTuple_dOps.v_secondOf dtb__529)) in ((((((v_boundClauseGo mc0) mc1) mc2) mc3) dtb__530) ((v_resAdd mc5) r)))) else mc5)
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundClauseRes = (fun (f : string) (arity : int) (p : int) (b : int) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_boundClauseGo f) arity) p) b) clauses) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }))

# 1178 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_pairWorks = (fun (f : string) (arity : int) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pair : (int, int) B_dData_dTuple.t_Tuple2) -> (let r = (((((v_boundClauseRes f) arity) (B_dData_dTuple_dOps.v_firstOf pair)) (B_dData_dTuple_dOps.v_secondOf pair)) clauses) in (if (B_dData_dTuple_dOps.v_firstOf r) then ((B_dData_dTuple_dOps.v_secondOf r) > 0) else false)))

# 1185 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_anyPairWorks = (fun (mc0 : string) (mc1 : int) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__531, dtb__532) -> (if ((((v_pairWorks mc0) mc1) mc2) dtb__531) then true else ((((v_anyPairWorks mc0) mc1) mc2) dtb__532))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1196 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_otherIndices = (fun (arity : int) (skip : int) -> ((B_dData_dList.v_filter (fun (i : int) -> (i <> skip))) ((B_dData_dList.v_range 0) arity)))

# 1191 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_counterPairs = (fun (arity : int) -> ((B_dData_dList.v_concatMap (fun (p : int) -> ((B_dData_dList.v_map (fun (b : int) -> { B_dData_dTuple.f_Tuple2_t2_u0 = p; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic b) })) ((v_otherIndices arity) p)))) ((B_dData_dList.v_range 0) arity)))

# 1200 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundedCounterProof = (fun (f : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let clauses = ((Elab_dTermination_dMeasure.v_clausesOfDefTbl f) defTbl) in (let arity = (Elab_dTermination_dMeasure.v_defArity clauses) in (if (if (arity >= 2) then (Elab_dTermination_dMeasure.v_notEmpty clauses) else false) then ((((v_anyPairWorks f) arity) clauses) (v_counterPairs arity)) else false))))

# 1209 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tryBoundedCounter = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Base_dDiagnostic.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__533, dtb__534) -> (match dtb__534 with
  | B_dData_dList.C_List_Nil -> (if ((v_boundedCounterProof dtb__533) mc1) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.C_Check_ErrC (mc2)))
  | _ -> (Base_dDiagnostic.C_Check_ErrC (mc2))
)
  | _ -> (Base_dDiagnostic.C_Check_ErrC (mc2))
))

# 19 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeFrom = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__535; f_ScEdge_edgeTo = dtb__536; f_ScEdge_scStrictEdge = dtb__537 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeTo = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__538; f_ScEdge_edgeTo = dtb__539; f_ScEdge_scStrictEdge = dtb__540 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_scStrictEdge = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__541; f_ScEdge_edgeTo = dtb__542; f_ScEdge_scStrictEdge = dtb__543 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))
