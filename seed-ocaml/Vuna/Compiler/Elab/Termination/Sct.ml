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
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append value) ((((v_argBasesGoF (fuel - 1)) sizes) locals) (dtb__136).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> value
  | _ -> failwith "DT: impossible branch"
))))
# 336 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesAltsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders (dtb__139).Frontend_dAst.f_Alt_altPat)) mc2)) (dtb__139).Frontend_dAst.f_Alt_altBody)) ((((v_argBasesAltsF (mc0 - 1)) mc1) mc2) dtb__140)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 346 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesClausesF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__141).Frontend_dAst.f_LocalClause_lcPats)) mc2)) (dtb__141).Frontend_dAst.f_LocalClause_lcBody)) ((((v_argBasesClausesF (mc0 - 1)) mc1) mc2) dtb__142)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 356 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesStmtsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__143 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__145, dtb__146, dtb__147) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__146)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append (Frontend_dAstWalk.v_patBinders dtb__145)) mc2)) dtb__144))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__148, dtb__149) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__148)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) mc2) dtb__144))
  | Frontend_dAst.C_DoStmt_DLet (dtb__150, dtb__151) -> ((B_dData_dList.v_append ((((v_argBasesBindsF (mc0 - 1)) mc1) mc2) dtb__150)) ((((v_argBasesStmtsF (mc0 - 1)) mc1) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_bindingPatBinders) dtb__150)) mc2)) dtb__144))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 367 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_argBasesPartsF = (fun (mc0 : int) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (match dtb__152 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__154) -> ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__153)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__155) -> ((B_dData_dList.v_append ((((v_argBasesGoF (mc0 - 1)) mc1) mc2) dtb__155)) ((((v_argBasesPartsF (mc0 - 1)) mc1) mc2) dtb__153))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_argBasesGo = (fun (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (locals : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_argBasesGoF ((Frontend_dAstWeight.v_exprBudget 32) e)) sizes) locals) e))

# 247 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_argBases = (fun (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (v_dedupBases (((v_argBasesGo sizes) B_dData_dList.C_List_Nil) e)))

# 378 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_blindEdgesJ = (fun (arity : int) (i : int) -> (if (arity <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = (arity - 1); f_ScEdge_scStrictEdge = false }, ((v_blindEdgesJ (arity - 1)) i)))))

# 382 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_blindEdgesI = (fun (i : int) (arity : int) -> (if (i <= 0) then (if (i = 0) then ((v_blindEdgesJ arity) 0) else B_dData_dList.C_List_Nil) else ((B_dData_dList.v_append ((v_blindEdgesJ arity) i)) ((v_blindEdgesI (i - 1)) arity))))

# 389 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindEdges = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dVisit.t_Site) -> ((v_blindEdgesI ((Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dVisit.f_Site_siteCaller) defTbl)) - 1)) (Elab_dTermination_dMeasure.v_defArity ((Elab_dTermination_dMeasure.v_clausesOfDefTbl (s).Elab_dTermination_dVisit.f_Site_siteCallee) defTbl))))

# 395 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteEdgeAt = (fun (i : int) (j : int) (deps : int B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (s).Elab_dTermination_dVisit.f_Site_siteArgs) j) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (match ((((((((Elab_dTermination_dMeasure.v_relOfArg i) dtb__156) (s).Elab_dTermination_dVisit.f_Site_siteSizes) ctors) projs) (s).Elab_dTermination_dVisit.f_Site_siteCaller) facts) (s).Elab_dTermination_dVisit.f_Site_siteRegion) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = (v_scIsStrict dtb__157) }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_hasBase i) deps) then (B_dData_dList.C_List__x58__x58_ ({ f_ScEdge_edgeFrom = i; f_ScEdge_edgeTo = j; f_ScEdge_scStrictEdge = false }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_nthDeps = (fun (mc0 : int B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (if (mc1 <= 0) then dtb__158 else ((v_nthDeps dtb__159) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_siteEdgesJ = (fun (i : int) (count : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (count <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append (((((((v_siteEdgeAt i) (count - 1)) ((v_nthDeps deps) (count - 1))) s) ctors) projs) facts)) (((((((v_siteEdgesJ i) (count - 1)) deps) s) ctors) projs) facts))))

# 418 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_siteEdgesI = (fun (i : int) (deps : int B_dData_dList.t_List B_dData_dList.t_List) (s : Elab_dTermination_dVisit.t_Site) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (i <= 0) then (((((((v_siteEdgesJ 0) (B_dData_dList.v_length (s).Elab_dTermination_dVisit.f_Site_siteArgs)) deps) s) ctors) projs) facts) else ((B_dData_dList.v_append (((((((v_siteEdgesJ i) (B_dData_dList.v_length (s).Elab_dTermination_dVisit.f_Site_siteArgs)) deps) s) ctors) projs) facts)) ((((((v_siteEdgesI (i - 1)) deps) s) ctors) projs) facts))))

# 427 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteEdgesOf = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (s : Elab_dTermination_dVisit.t_Site) -> (if (s).Elab_dTermination_dVisit.f_Site_siteBlind then ((v_blindEdges defTbl) s) else ((((((v_siteEdgesI (v_maxBaseOf (s).Elab_dTermination_dVisit.f_Site_siteSizes)) ((B_dData_dList.v_map (v_argBases (s).Elab_dTermination_dVisit.f_Site_siteSizes)) (s).Elab_dTermination_dVisit.f_Site_siteArgs)) s) ctors) projs) facts)))

# 438 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_initialTableGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) (mc6 : bool) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (if mc6 then (match ((((v_tableAdd (dtb__160).Elab_dTermination_dVisit.f_Site_siteCaller) (dtb__160).Elab_dTermination_dVisit.f_Site_siteCallee) (((((v_siteEdgesOf mc0) mc2) mc3) mc4) dtb__160)) mc5) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 } -> (((((((v_initialTableGo mc0) dtb__161) mc2) mc3) mc4) dtb__162) dtb__163)
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_initialTable = (fun (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (((((((v_initialTableGo defTbl) sites) ctors) projs) facts) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) true))

# 451 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctClosureFuel = 240

# 458 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_sctCheckEntries = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__166; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 } -> (match dtb__166 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 } -> (if (dtb__168 = dtb__169) then (if (v_graphsOK dtb__167) then (v_sctCheckEntries dtb__165) else false) else (v_sctCheckEntries dtb__165))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheckTable = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (v_sctCheckEntries (v_tableEntries tbl)))

# 466 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->>"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 469 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_weakEdgeText = (fun (e : t_ScEdge) -> (String.concat "" [(string_of_int (e).f_ScEdge_edgeFrom); "->"; (string_of_int (e).f_ScEdge_edgeTo)]))

# 463 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeText = (fun (e : t_ScEdge) -> (if (e).f_ScEdge_scStrictEdge then (v_strictEdgeText e) else (v_weakEdgeText e)))

# 472 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_edgesText = (fun (mc0 : t_ScEdge B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (match dtb__171 with
  | B_dData_dList.C_List_Nil -> (v_edgeText dtb__170)
  | _ -> (String.concat "" [(v_edgeText dtb__170); ","; (v_edgesText dtb__171)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_badGraphText = (fun (mc0 : string) (mc1 : t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (v_graphOK dtb__172) then ((v_badGraphText mc0) dtb__173) else (B_dData_dList.C_List__x58__x58_ ((String.concat "" [mc0; "{"; (v_edgesText dtb__172); "}"]), ((v_badGraphText mc0) dtb__173))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_sctBadTextGo = (fun (mc0 : ((string, string) B_dData_dTuple.t_Tuple2, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (if (dtb__178 = dtb__179) then ((B_dData_dList.v_append ((v_badGraphText dtb__178) dtb__177)) (v_sctBadTextGo dtb__175)) else (v_sctBadTextGo dtb__175))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctBadText = (fun (tbl : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (v_sctBadTextGo (v_tableEntries tbl)))

# 490 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctDiag = (fun (table : (string, (string, t_ScEdge B_dData_dList.t_List B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) B_dContainer_dHashMap.t_HashMap) -> (Elab_dTermination_dMeasure.v_joinComma (Elab_dTermination_dMeasure.v_dedup (v_sctBadText table))))

# 495 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_isBlindSite = (fun (s : Elab_dTermination_dVisit.t_Site) -> (s).Elab_dTermination_dVisit.f_Site_siteBlind)

# 498 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindPairText = (fun (s : Elab_dTermination_dVisit.t_Site) -> (String.concat "" [(s).Elab_dTermination_dVisit.f_Site_siteCaller; "->"; (s).Elab_dTermination_dVisit.f_Site_siteCallee]))

# 501 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_blindDetailOf = (fun (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (match (Elab_dTermination_dMeasure.v_dedup ((B_dData_dList.v_map v_blindPairText) ((B_dData_dList.v_filter v_isBlindSite) sites))) with
  | B_dData_dList.C_List_Nil -> ""
  | dtb__180 -> (String.concat "" ["SCT \230\156\170\232\175\134\229\136\171\232\176\131\231\148\168\239\188\154"; (Elab_dTermination_dMeasure.v_joinComma dtb__180); "\239\188\136callee \228\187\165\229\128\188\228\188\160\233\128\146\230\136\150\233\129\141\229\142\134\233\162\132\231\174\151\232\128\151\229\176\189\239\188\140\229\143\170\230\140\137\229\188\177\232\190\185\232\174\161\229\133\165\239\188\137"])
))

# 509 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_firstBlindSpan = (fun (mc0 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (if (v_isBlindSite dtb__181) then (if ((Base_dLoc.v_spanFile (dtb__181).Elab_dTermination_dVisit.f_Site_siteSpan) = "") then (v_firstBlindSpan dtb__182) else (B_dData_dMaybe.C_Maybe_Just ((dtb__181).Elab_dTermination_dVisit.f_Site_siteSpan))) else (v_firstBlindSpan dtb__182))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctBlindNote = (fun (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> (if ((v_blindDetailOf sites) = "") then "" else (let d = (v_blindDetailOf sites) in (String.concat "" [" ["; d; "]"]))))

# 525 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_gaveUpDiagnostic = (fun (subject : string) (detail : string) (msg : Base_dDiagnostic.t_Diagnostic) -> (let base = ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_TerminationBudgetExhausted (subject))) (((dtp_arrayInsertAt [||]) 0) subject)) in (let kept = { base with Base_dDiagnostic.f_Diagnostic_diagLabels = (msg).Base_dDiagnostic.f_Diagnostic_diagLabels; Base_dDiagnostic.f_Diagnostic_diagFields = (msg).Base_dDiagnostic.f_Diagnostic_diagFields } in ((Base_dDiagnostic.v_appendMessage (String.concat "" [" ["; detail; "]"])) kept))))

# 533 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_markGaveUp = (fun (comp : string B_dData_dList.t_List) (g : Elab_dTermination_dMeasure.t_GiveUp) (msg : Base_dDiagnostic.t_Diagnostic) -> (if (Elab_dTermination_dMeasure.v_isGaveUp g) then (if ((msg).Base_dDiagnostic.f_Diagnostic_diagCode = "TC_CannotProveTermination") then (((v_gaveUpDiagnostic (Elab_dTermination_dMeasure.v_joinComma comp)) (Elab_dTermination_dMeasure.v_gaveUpDetail g)) msg) else msg) else msg))

# 543 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctGaveUpDetail = (String.concat "" ["size-change \229\155\190\233\151\173\229\140\133\230\156\170\230\148\182\230\149\155\239\188\136\230\175\143\229\175\185\229\135\189\230\149\176\228\184\138\233\153\144 "; (string_of_int v_tableGraphCap); " \229\188\160\229\155\190\239\188\140"; (string_of_int v_sctClosureFuel); " \232\189\174\239\188\137"])

# 552 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_countGraphs = v_tableSize

# 555 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheckGo = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dVisit.v_siteCollect comp) ctors) projs) defTbl) facts) in (let blind = (v_blindDetailOf sites) in (let note = (v_sctBlindNote sites) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.scc_size") (B_dData_dList.v_length comp)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.sites") (B_dData_dList.v_length sites)) in (match (((((v_initialTable defTbl) sites) ctors) projs) facts) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> (if dtb__184 then (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.graphs") (v_countGraphs dtb__183)) in (match ((v_closureLoop dtb__183) v_sctClosureFuel) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__185; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__186; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__187 } -> (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.closure_rounds") (v_sctClosureFuel - dtb__187)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.counter.term.graphs_final") (v_countGraphs dtb__185)) in (if dtb__186 then (if (v_sctCheckTable dtb__185) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (blind = "") then (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) ((Base_dDiagnostic.v_appendMessage (String.concat "" [" [SCT \230\151\160\228\184\139\233\153\141\231\142\175\239\188\154"; (v_sctDiag dtb__185); "]"])) msg)))) else (match (v_firstBlindSpan sites) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC ((((v_gaveUpDiagnostic subject) blind) msg)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__188) (((v_gaveUpDiagnostic subject) blind) msg))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))))
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_appendMessage note) (((v_gaveUpDiagnostic subject) v_sctGaveUpDetail) msg)))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 547 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sctCheck = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> ((Base_dCompilerObs.v_obsCheck "vuna.term.sct") (fun (_u : int) -> ((((((v_sctCheckGo comp) defTbl) ctors) projs) facts) msg))))

# 595 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_paramNamesOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | Frontend_dAst.C_Pat_PVar (dtb__191, dtb__192) -> (B_dData_dList.C_List__x58__x58_ (dtb__191, (v_paramNamesOf dtb__190)))
  | _ -> (v_paramNamesOf dtb__190)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_paramIndexGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__193 with
  | Frontend_dAst.C_Pat_PVar (dtb__195, dtb__196) -> (if (dtb__195 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_paramIndexGo dtb__194) mc1) (mc2 + 1)))
  | _ -> (((v_paramIndexGo dtb__194) mc1) (mc2 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_hasFuelGuardF = (fun (fuel : int) (p0 : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (match e with
  | Frontend_dAst.C_Expr_EIf (dtb__197, dtb__198, dtb__199, dtb__200) -> (match (Elab_dTermination_dMeasure.v_guardPosVar dtb__197) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> (dtb__201 = p0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__198) then true else (((v_hasFuelGuardF (fuel - 1)) p0) dtb__199))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__202, dtb__203, dtb__204) -> (((v_anyAltFuelGuardF (fuel - 1)) p0) dtb__203)
  | Frontend_dAst.C_Expr_ELet (dtb__205, dtb__206, dtb__207, dtb__208) -> (if (((v_hasFuelGuardF (fuel - 1)) p0) dtb__206) then true else (((v_anyBindFuelGuardF (fuel - 1)) p0) dtb__205))
  | Frontend_dAst.C_Expr_ELam (dtb__209, dtb__210, dtb__211) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__210)
  | Frontend_dAst.C_Expr_EVar (dtb__212, dtb__213) -> false
  | Frontend_dAst.C_Expr_EInt (dtb__214, dtb__215) -> false
  | Frontend_dAst.C_Expr_EStr (dtb__216, dtb__217) -> false
  | Frontend_dAst.C_Expr_EApp (dtb__218, dtb__219, dtb__220) -> false
  | Frontend_dAst.C_Expr_EPi (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225, dtb__226) -> false
  | Frontend_dAst.C_Expr_EField (dtb__227, dtb__228, dtb__229) -> false
  | Frontend_dAst.C_Expr_ERecord (dtb__230, dtb__231, dtb__232) -> false
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__233, dtb__234, dtb__235) -> false
  | Frontend_dAst.C_Expr_EDo (dtb__236, dtb__237) -> false
  | Frontend_dAst.C_Expr_EInterp (dtb__238, dtb__239) -> false
  | Frontend_dAst.C_Expr_EFloat (dtb__240, dtb__241) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 641 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyAltFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__242).Frontend_dAst.f_Alt_altBody) then true else (((v_anyAltFuelGuardF (mc0 - 1)) mc1) dtb__243)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 649 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyBindFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> (if (mc0 <= 0) then false else (if (((v_bindingHasFuelGuardF (mc0 - 1)) mc1) dtb__244) then true else (((v_anyBindFuelGuardF (mc0 - 1)) mc1) dtb__245)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 657 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_bindingHasFuelGuardF = (fun (fuel : int) (p0 : string) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then false else (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__247) -> (((v_hasFuelGuardF (fuel - 1)) p0) dtb__247)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__248) -> (((v_anyClauseFuelGuardF (fuel - 1)) p0) dtb__248)
  | _ -> failwith "DT: impossible branch"
) in (if value then true else (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (((v_hasFuelGuardF (fuel - 1)) p0) (dtb__246).Frontend_dAst.f_BindingSig_sigType)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))
# 674 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_anyClauseFuelGuardF = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__249, dtb__250) -> (if (mc0 <= 0) then false else (if (((v_hasFuelGuardF (mc0 - 1)) mc1) (dtb__249).Frontend_dAst.f_LocalClause_lcBody) then true else (((v_anyClauseFuelGuardF (mc0 - 1)) mc1) dtb__250)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_hasFuelGuard = (fun (p0 : string) (e : Frontend_dAst.t_Expr) -> (((v_hasFuelGuardF ((Frontend_dAstWeight.v_exprBudget 32) e)) p0) e))

# 682 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_guardParamGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> (if ((v_hasFuelGuard dtb__251) mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__251)) else ((v_guardParamGo dtb__252) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelParamNameOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> ((v_guardParamGo (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__253))) (B_dData_dTuple_dOps.v_secondOf dtb__253))
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelParamIndexOf = (fun (callee : string) (callerFuel : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl callee) defTbl) with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> (let pats = (B_dData_dTuple_dOps.v_firstOf dtb__255) in (match ((v_fuelParamNameOf callee) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (((v_paramIndexGo pats) dtb__257) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_paramIndexGo pats) callerFuel) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (B_dData_dMaybe.C_Maybe_Just (dtb__258))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_callerFuelName = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf name) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> dtb__259
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (match (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__260)) with
  | B_dData_dList.C_List_Nil -> ""
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> dtb__262
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_paramsOf = (fun (name : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((Elab_dTermination_dMeasure.v_clausesOfDefTbl name) defTbl) with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (v_paramNamesOf (B_dData_dTuple_dOps.v_firstOf dtb__264))
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_siteFuelStrict = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : int B_dData_dMaybe.t_Maybe) (mc3 : Elab_dTermination_dVisit.t_Site) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (match ((Elab_dTermination_dMeasure.v_nthExpr (mc3).Elab_dTermination_dVisit.f_Site_siteArgs) dtb__266) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut9 = dtb__267 in (match nd_uscrut9 with
  | Frontend_dAst.C_Expr_EApp (dtb__268, dtb__269, dtb__270) -> (match dtb__268 with
  | Frontend_dAst.C_Expr_EVar (dtb__271, dtb__272) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__271) then (let nd_uscrut15 = dtb__269 in (match nd_uscrut15 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__273 with
  | Frontend_dAst.C_Expr_EVar (dtb__275, dtb__276) -> (match dtb__274 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__277 with
  | Frontend_dAst.C_Expr_EInt (dtb__279, dtb__280) -> (match dtb__278 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__279 > 0) then ((B_dData_dList.v_memName dtb__275) mc0) else false) then (B_dData_dMaybe.C_Maybe_Just (true)) else (B_dData_dMaybe.C_Maybe_Just (false)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (let nd_uscrut10 = dtb__267 in (match nd_uscrut10 with
  | Frontend_dAst.C_Expr_EFloat (dtb__282, dtb__283) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInterp (dtb__284, dtb__285) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EDo (dtb__286, dtb__287) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__288, dtb__289, dtb__290) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecord (dtb__291, dtb__292, dtb__293) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EField (dtb__294, dtb__295, dtb__296) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EIf (dtb__297, dtb__298, dtb__299, dtb__300) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ECase (dtb__301, dtb__302, dtb__303) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELet (dtb__304, dtb__305, dtb__306, dtb__307) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__308, dtb__309, dtb__310, dtb__311, dtb__312, dtb__313) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EApp (dtb__314, dtb__315, dtb__316) -> (match dtb__314 with
  | Frontend_dAst.C_Expr_EVar (dtb__317, dtb__318) -> (if (Elab_dTermination_dMeasure.v_isSubOpName dtb__317) then (let nd_uscrut16 = dtb__315 in (match nd_uscrut16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (match dtb__319 with
  | Frontend_dAst.C_Expr_EVar (dtb__321, dtb__322) -> (match dtb__320 with
  | B_dData_dList.C_List__x58__x58_ (dtb__323, dtb__324) -> (match dtb__323 with
  | Frontend_dAst.C_Expr_EInt (dtb__325, dtb__326) -> (match dtb__324 with
  | B_dData_dList.C_List_Nil -> (if (dtb__321 = dtb__281) then (if (dtb__325 > 0) then (B_dData_dMaybe.C_Maybe_Just (true)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Frontend_dAst.C_Expr_ELam (dtb__327, dtb__328, dtb__329) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EStr (dtb__330, dtb__331) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInt (dtb__332, dtb__333) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EVar (dtb__334, dtb__335) -> (if (dtb__334 = dtb__281) then (B_dData_dMaybe.C_Maybe_Just (false)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_fuelEdgesGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) (mc3 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (let inGroup = ((B_dData_dList.v_memName (dtb__336).Elab_dTermination_dVisit.f_Site_siteCallee) mc0) in (let mode = (let nd_uscrut8 = ((((v_siteFuelStrict ((v_paramsOf (dtb__336).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) ((v_fuelParamNameOf (dtb__336).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) (((v_fuelParamIndexOf (dtb__336).Elab_dTermination_dVisit.f_Site_siteCallee) ((v_callerFuelName (dtb__336).Elab_dTermination_dVisit.f_Site_siteCaller) mc1)) mc1)) dtb__336) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (if dtb__338 then 1 else 0)
  | _ -> failwith "DT: impossible branch"
)) in (let acc2 = (if inGroup then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__336).Elab_dTermination_dVisit.f_Site_siteCaller; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__336).Elab_dTermination_dVisit.f_Site_siteCallee }; B_dData_dTuple.f_Tuple2_t2_u1 = mode }; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 } }, mc3)) else mc3) in ((((v_fuelEdgesGo mc0) mc1) dtb__337) acc2))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelEdgesOf = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (sites : Elab_dTermination_dVisit.t_Site B_dData_dList.t_List) -> ((((v_fuelEdgesGo comp) defTbl) sites) B_dData_dList.C_List_Nil))

# 792 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_memberGuarded = (fun (f : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_fuelParamNameOf f) defTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_unguardedOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> (if ((v_memberGuarded dtb__340) mc1) then ((v_unguardedOf dtb__341) mc1) else (B_dData_dList.C_List__x58__x58_ (dtb__340, ((v_unguardedOf dtb__341) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_allWeakEdges = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__342 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__344; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__345 } -> (match dtb__344 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__346; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__347 } -> (match dtb__346 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 }; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__345 }, (v_allWeakEdges dtb__343)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_onlyUnguarded = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__350, dtb__351) -> (match dtb__350 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__352; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__353 } -> (match dtb__352 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__354; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 } -> (match dtb__354 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__356; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 } -> (if ((B_dData_dList.v_memName dtb__356) mc0) then (if ((B_dData_dList.v_memName dtb__357) mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__356; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__353 }, ((v_onlyUnguarded mc0) dtb__351))) else ((v_onlyUnguarded mc0) dtb__351)) else ((v_onlyUnguarded mc0) dtb__351))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 820 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_unguardedCycle = (fun (unguarded : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Elab_dTermination_dMeasure.v_hasWeakCycle unguarded) (v_allWeakEdges ((v_onlyUnguarded unguarded) edges))))

# 827 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_fuelAcceptable = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((v_unguardedOf comp) defTbl) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = Elab_dTermination_dMeasure.C_GiveUp_NoGiveUp }
  | dtb__358 -> (match ((v_unguardedCycle dtb__358) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__359; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__360 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__359 then false else true); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__360 }
  | _ -> failwith "DT: impossible branch"
)
))

# 854 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeModeOf = (fun (mc0 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__361; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__362 } -> (match dtb__361 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__363; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__364 } -> (match dtb__363 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__366 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tryFuelThread = (fun (comp : string B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (msg : Base_dDiagnostic.t_Diagnostic) -> (let sites = (((((Elab_dTermination_dVisit.v_siteCollect comp) ctors) projs) defTbl) facts) in (let edges = (((v_fuelEdgesOf comp) defTbl) sites) in (let strictCount = (B_dData_dList.v_length (Elab_dTermination_dMeasure.v_filterModes ((B_dData_dList.v_map v_edgeModeOf) edges))) in (let subject = (Elab_dTermination_dMeasure.v_joinComma comp) in (if (strictCount <= 0) then (Base_dDiagnostic.C_Check_ErrC (msg)) else (match (((v_fuelAcceptable comp) defTbl) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__367; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__368 } -> (match ((Elab_dTermination_dMeasure.v_hasWeakCycle comp) edges) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__369; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__370 } -> (let gu = ((Elab_dTermination_dMeasure.v_mergeGiveUp dtb__368) dtb__370) in (if (Elab_dTermination_dMeasure.v_isGaveUp gu) then (Base_dDiagnostic.C_Check_ErrC ((((v_gaveUpDiagnostic subject) (Elab_dTermination_dMeasure.v_gaveUpDetail gu)) msg))) else (if (if dtb__367 then (B_dData_dBool.v_not dtb__369) else false) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.C_Check_ErrC (msg)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 868 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_upFactHas = (fun (mc0 : string) (mc1 : string) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (match dtb__371 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__373; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__374 } -> (if (dtb__373 = mc0) then (if (dtb__374 = mc1) then true else (((v_upFactHas mc0) mc1) dtb__372)) else (((v_upFactHas mc0) mc1) dtb__372))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 874 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let[@tail_mod_cons] rec v_dropUpFacts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__375 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 } -> (if ((B_dData_dList.v_memName dtb__377) mc0) then ((v_dropUpFacts mc0) dtb__376) else (if ((B_dData_dList.v_memName dtb__378) mc0) then ((v_dropUpFacts mc0) dtb__376) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 }, ((v_dropUpFacts mc0) dtb__376)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 882 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictThenPair = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (Elab_dTermination_dMeasure.v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match dtb__379 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__380) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__382) -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__381) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__383) -> (if (if (op = "lt") then true else (op = "<")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__382; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__383 })) else (if (if (op = "gt") then true else (op = ">")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__383; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__382 })) else B_dData_dMaybe.C_Maybe_Nothing))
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

# 898 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_strictElsePair = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (Elab_dTermination_dMeasure.v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (match dtb__384 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__385; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__386 } -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__385) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (match (Elab_dTermination_dMeasure.v_varOfExpr dtb__386) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (if (if (op = "le") then true else (op = "<=")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 })) else (if (if (op = "ge") then true else (op = ">=")) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__387; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__388 })) else B_dData_dMaybe.C_Maybe_Nothing))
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

# 915 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_strictThenFacts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__389, dtb__390, dtb__391) -> (match dtb__389 with
  | Frontend_dAst.C_Expr_EVar (dtb__392, dtb__393) -> (let opn = (Elab_dTermination_dMeasure.v_cmpOpOf (Elab_dTermination_dMeasure.v_opBaseName dtb__392)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__390 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (match dtb__395 with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__397 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (v_strictThenFacts dtb__394)) (v_strictThenFacts dtb__396))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then B_dData_dList.C_List_Nil else (match ((v_strictThenPair opn) dtb__390) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (B_dData_dList.C_List__x58__x58_ (dtb__398, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__399, dtb__400, dtb__401, dtb__402) -> (match dtb__401 with
  | Frontend_dAst.C_Expr_EInt (dtb__403, dtb__404) -> (if (dtb__403 = 0) then ((B_dData_dList.v_append (v_strictThenFacts dtb__399)) (v_strictThenFacts dtb__400)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 937 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_strictElseFacts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__405, dtb__406, dtb__407) -> (match dtb__405 with
  | Frontend_dAst.C_Expr_EVar (dtb__408, dtb__409) -> (let opn = (Elab_dTermination_dMeasure.v_cmpOpOf (Elab_dTermination_dMeasure.v_opBaseName dtb__408)) in (if (opn = "||") then (let nd_uscrut7 = dtb__406 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (match dtb__411 with
  | B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413) -> (match dtb__413 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (v_strictElseFacts dtb__410)) (v_strictElseFacts dtb__412))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "&&") then B_dData_dList.C_List_Nil else (match ((v_strictElsePair opn) dtb__406) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__414) -> (B_dData_dList.C_List__x58__x58_ (dtb__414, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__415, dtb__416, dtb__417, dtb__418) -> (match dtb__416 with
  | Frontend_dAst.C_Expr_EInt (dtb__419, dtb__420) -> (if (dtb__419 <> 0) then ((B_dData_dList.v_append (v_strictElseFacts dtb__415)) (v_strictElseFacts dtb__417)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 958 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_sizeBaseIs = (fun (p : int) (x : string) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match ((Elab_dTermination_dMeasure.v_sizeOfVarStrict x) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> (match dtb__421 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__422; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__423; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__424 } -> (if (dtb__422 = p) then (dtb__423 = 0) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 967 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundStepOf = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (match dtb__425 with
  | Frontend_dAst.C_Expr_EInt (dtb__427, dtb__428) -> (match dtb__426 with
  | B_dData_dList.C_List__x58__x58_ (dtb__429, dtb__430) -> (match dtb__429 with
  | Frontend_dAst.C_Expr_EVar (dtb__431, dtb__432) -> (match dtb__430 with
  | B_dData_dList.C_List_Nil -> (if (dtb__427 = 1) then (B_dData_dMaybe.C_Maybe_Just (dtb__431)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__433, dtb__434) -> (match dtb__426 with
  | B_dData_dList.C_List__x58__x58_ (dtb__435, dtb__436) -> (match dtb__435 with
  | Frontend_dAst.C_Expr_EInt (dtb__437, dtb__438) -> (match dtb__436 with
  | B_dData_dList.C_List_Nil -> (if (dtb__437 = 1) then (B_dData_dMaybe.C_Maybe_Just (dtb__433)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 973 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundCallOk = (fun (p : int) (b : int) (arity : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if ((B_dData_dList.v_length args) < arity) then false else (let nd_uscrut6 = ((Elab_dTermination_dMeasure.v_nthExpr args) p) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__439) -> (match dtb__439 with
  | Frontend_dAst.C_Expr_EApp (dtb__440, dtb__441, dtb__442) -> (match dtb__440 with
  | Frontend_dAst.C_Expr_EVar (dtb__443, dtb__444) -> (if (Elab_dTermination_dMeasure.v_isAddOpName dtb__443) then (match (v_boundStepOf dtb__441) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (if (((v_sizeBaseIs p) dtb__445) sizes) then (let nd_uscrut16 = ((Elab_dTermination_dMeasure.v_nthExpr args) b) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__446) -> (match dtb__446 with
  | Frontend_dAst.C_Expr_EVar (dtb__447, dtb__448) -> (if (((v_sizeBaseIs b) dtb__447) sizes) then (((v_upFactHas dtb__445) dtb__447) facts) else false)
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

# 995 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_resAdd = (fun (a : (bool, int) B_dData_dTuple.t_Tuple2) (b : (bool, int) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (B_dData_dTuple_dOps.v_firstOf a) then (B_dData_dTuple_dOps.v_firstOf b) else false); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dTuple_dOps.v_secondOf a) + (B_dData_dTuple_dOps.v_secondOf b)) })

# 999 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_callSpine = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__449, dtb__450, dtb__451) -> (let inner = (v_callSpine dtb__449) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf inner)) dtb__450) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 1007 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_boundArgsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__452)) ((((((((v_boundArgsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__453)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1018 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundFieldsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__454, dtb__455) -> (match dtb__454 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__457 } -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__457)) ((((((((v_boundFieldsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__455)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1029 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundPartsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match dtb__458 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__460) -> ((((((((v_boundPartsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__459)
  | Frontend_dAst.C_InterpPart_IPHole (dtb__461) -> ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__461)) ((((((((v_boundPartsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__459))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1040 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundAltsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders (dtb__462).Frontend_dAst.f_Alt_altPat)) mc6)) (dtb__462).Frontend_dAst.f_Alt_altBody)) ((((((((v_boundAltsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__463)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1051 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundClausesRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else ((v_resAdd ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) ((v_dropUpFacts ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__464).Frontend_dAst.f_LocalClause_lcPats)) mc6)) (dtb__464).Frontend_dAst.f_LocalClause_lcBody)) ((((((((v_boundClausesRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__465)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))
# 1062 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundBindingRes = (fun (fuel : int) (f : string) (arity : int) (p : int) (b : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (bd : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match (bd).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__466) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__466)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__467) -> ((((((((v_boundClausesRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__467)
  | _ -> failwith "DT: impossible branch"
)))
# 1072 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundBindsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } else (let r = ((((((((v_boundBindingRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__468) in (let facts2 = ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders (dtb__468).Frontend_dAst.f_Binding_bindPat)) mc6) in (let more = ((((((((v_boundBindsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) facts2) dtb__469) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))
# 1085 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundStmtsRes = (fun (mc0 : int) (mc1 : string) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc6 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__470, dtb__471) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } else (match dtb__470 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__472, dtb__473, dtb__474) -> (let r = ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__473) in (let facts2 = ((v_dropUpFacts (Frontend_dAstWalk.v_patBinders dtb__472)) mc6) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) facts2) dtb__471) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) })))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__475, dtb__476) -> (let r = ((((((((v_boundWalk (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__475) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__471) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd r) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))
  | Frontend_dAst.C_DoStmt_DLet (dtb__477, dtb__478) -> (let r = ((((((((v_boundBindsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__477) in (let more = ((((((((v_boundStmtsRes (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (B_dData_dTuple_dOps.v_secondOf r)) dtb__471) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_resAdd (B_dData_dTuple_dOps.v_firstOf r)) (B_dData_dTuple_dOps.v_firstOf more)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf more) }))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }
  | _ -> failwith "DT: impossible branch"
))
# 1111 "Vuna/Compiler/Elab/Termination/Sct.vuna"
and v_boundWalk = (fun (fuel : int) (f : string) (arity : int) (p : int) (b : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__479, dtb__480, dtb__481) -> (let flat = (v_callSpine (Frontend_dAst.C_Expr_EApp (dtb__479, dtb__480, dtb__481))) in (let head = (B_dData_dTuple_dOps.v_firstOf flat) in (let cargs = (B_dData_dTuple_dOps.v_secondOf flat) in (match head with
  | Frontend_dAst.C_Expr_EVar (dtb__482, dtb__483) -> (if (dtb__482 = f) then ((v_resAdd { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_boundCallOk p) b) arity) sizes) facts) cargs); B_dData_dTuple.f_Tuple2_t2_u1 = 1 }) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs)) else ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) (Frontend_dAst.C_Expr_EVar (dtb__482, dtb__483)))) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs)))
  | _ -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) head)) ((((((((v_boundArgsRes (fuel - 1)) f) arity) p) b) sizes) facts) cargs))
))))
  | Frontend_dAst.C_Expr_EIf (dtb__484, dtb__485, dtb__486, dtb__487) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__484)) ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((B_dData_dList.v_append (v_strictThenFacts dtb__484)) facts)) dtb__485)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((B_dData_dList.v_append (v_strictElseFacts dtb__484)) facts)) dtb__486)))
  | Frontend_dAst.C_Expr_ECase (dtb__488, dtb__489, dtb__490) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__488)) ((((((((v_boundAltsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__489))
  | Frontend_dAst.C_Expr_ELam (dtb__491, dtb__492, dtb__493) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) ((v_dropUpFacts ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__491)) facts)) dtb__492)
  | Frontend_dAst.C_Expr_ELet (dtb__494, dtb__495, dtb__496, dtb__497) -> (let br = ((((((((v_boundBindsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__494) in ((v_resAdd (B_dData_dTuple_dOps.v_firstOf br)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) (B_dData_dTuple_dOps.v_secondOf br)) dtb__495)))
  | Frontend_dAst.C_Expr_EPi (dtb__498, dtb__499, dtb__500, dtb__501, dtb__502, dtb__503) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__501)) ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__502))
  | Frontend_dAst.C_Expr_EField (dtb__504, dtb__505, dtb__506) -> ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__504)
  | Frontend_dAst.C_Expr_ERecord (dtb__507, dtb__508, dtb__509) -> ((((((((v_boundFieldsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__508)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__510, dtb__511, dtb__512) -> ((v_resAdd ((((((((v_boundWalk (fuel - 1)) f) arity) p) b) sizes) facts) dtb__510)) ((((((((v_boundFieldsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__511))
  | Frontend_dAst.C_Expr_EDo (dtb__513, dtb__514) -> (B_dData_dTuple_dOps.v_firstOf ((((((((v_boundStmtsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__513))
  | Frontend_dAst.C_Expr_EInterp (dtb__515, dtb__516) -> ((((((((v_boundPartsRes (fuel - 1)) f) arity) p) b) sizes) facts) dtb__515)
  | Frontend_dAst.C_Expr_EVar (dtb__517, dtb__518) -> (if (dtb__517 = f) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = 0 } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })
  | Frontend_dAst.C_Expr_EInt (dtb__519, dtb__520) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | Frontend_dAst.C_Expr_EStr (dtb__521, dtb__522) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | Frontend_dAst.C_Expr_EFloat (dtb__523, dtb__524) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
)))

# 1148 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_boundClauseGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : (bool, int) B_dData_dTuple.t_Tuple2) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__525, dtb__526) -> (if (B_dData_dTuple_dOps.v_firstOf mc5) then (let sizes = (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dTuple_dOps.v_firstOf dtb__525)) in (let r = ((((((((v_boundWalk ((Frontend_dAstWeight.v_exprBudget 64) (B_dData_dTuple_dOps.v_secondOf dtb__525))) mc0) mc1) mc2) mc3) sizes) B_dData_dList.C_List_Nil) (B_dData_dTuple_dOps.v_secondOf dtb__525)) in ((((((v_boundClauseGo mc0) mc1) mc2) mc3) dtb__526) ((v_resAdd mc5) r)))) else mc5)
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1144 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundClauseRes = (fun (f : string) (arity : int) (p : int) (b : int) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_boundClauseGo f) arity) p) b) clauses) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }))

# 1160 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_pairWorks = (fun (f : string) (arity : int) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pair : (int, int) B_dData_dTuple.t_Tuple2) -> (let r = (((((v_boundClauseRes f) arity) (B_dData_dTuple_dOps.v_firstOf pair)) (B_dData_dTuple_dOps.v_secondOf pair)) clauses) in (if (B_dData_dTuple_dOps.v_firstOf r) then ((B_dData_dTuple_dOps.v_secondOf r) > 0) else false)))

# 1167 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let rec v_anyPairWorks = (fun (mc0 : string) (mc1 : int) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__527, dtb__528) -> (if ((((v_pairWorks mc0) mc1) mc2) dtb__527) then true else ((((v_anyPairWorks mc0) mc1) mc2) dtb__528))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1178 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_otherIndices = (fun (arity : int) (skip : int) -> ((B_dData_dList.v_filter (fun (i : int) -> (i <> skip))) ((B_dData_dList.v_range 0) arity)))

# 1173 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_counterPairs = (fun (arity : int) -> ((B_dData_dList.v_concatMap (fun (p : int) -> ((B_dData_dList.v_map (fun (b : int) -> { B_dData_dTuple.f_Tuple2_t2_u0 = p; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic b) })) ((v_otherIndices arity) p)))) ((B_dData_dList.v_range 0) arity)))

# 1182 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_boundedCounterProof = (fun (f : string) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let clauses = ((Elab_dTermination_dMeasure.v_clausesOfDefTbl f) defTbl) in (let arity = (Elab_dTermination_dMeasure.v_defArity clauses) in (if (if (arity >= 2) then (Elab_dTermination_dMeasure.v_notEmpty clauses) else false) then ((((v_anyPairWorks f) arity) clauses) (v_counterPairs arity)) else false))))

# 1191 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_tryBoundedCounter = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Base_dDiagnostic.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (match dtb__530 with
  | B_dData_dList.C_List_Nil -> (if ((v_boundedCounterProof dtb__529) mc1) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.C_Check_ErrC (mc2)))
  | _ -> (Base_dDiagnostic.C_Check_ErrC (mc2))
)
  | _ -> (Base_dDiagnostic.C_Check_ErrC (mc2))
))

# 19 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeFrom = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__531; f_ScEdge_edgeTo = dtb__532; f_ScEdge_scStrictEdge = dtb__533 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_edgeTo = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__534; f_ScEdge_edgeTo = dtb__535; f_ScEdge_scStrictEdge = dtb__536 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Elab/Termination/Sct.vuna"
let v_scStrictEdge = (fun (p : t_ScEdge) -> (match p with
  | { f_ScEdge_edgeFrom = dtb__537; f_ScEdge_edgeTo = dtb__538; f_ScEdge_scStrictEdge = dtb__539 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))
