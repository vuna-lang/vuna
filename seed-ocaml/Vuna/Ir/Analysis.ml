open Vuna_runtime
# 21 "Vuna/Ir/Analysis.vuna"
let v_neighborsOf = (fun (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) adjT) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Ir/Analysis.vuna"
let v_adjTblOf = (fun (adj : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) adj) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 30 "Vuna/Ir/Analysis.vuna"
let rec v_addDependents = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1, dtb__2) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_addDependents mc0) dtb__2) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__1) (Vuna_dCore.C_List__x58__x58_ (mc0, cur))) mc2)))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Ir/Analysis.vuna"
let rec v_reverseAdjTbl = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> (((v_addDependents dtb__6) dtb__7) (v_reverseAdjTbl dtb__5))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Ir/Analysis.vuna"
let rec v_foldNeighborsPostFuel = (fun (fuel : int) (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (ms : string Vuna_dCore.t_List) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (order : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = order } else (match ms with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = order }
  | Vuna_dCore.C_List__x58__x58_ (dtb__8, dtb__9) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__8) visited) then (((((v_foldNeighborsPostFuel (fuel - 1)) adjT) dtb__9) visited) order) else (match (((((v_dfsPostFuel (fuel - 1)) adjT) dtb__8) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__8) true) visited)) order) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> (((((v_foldNeighborsPostFuel (fuel - 1)) adjT) dtb__9) dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 61 "Vuna/Ir/Analysis.vuna"
and v_dfsPostFuel = (fun (fuel : int) (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (n : string) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (order : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = order } else (match (((((v_foldNeighborsPostFuel (fuel - 1)) adjT) ((v_neighborsOf adjT) n)) visited) order) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (n, dtb__13)) }
  | _ -> failwith "DT: impossible branch"
)))

# 58 "Vuna/Ir/Analysis.vuna"
let v_dfsPost = (fun (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (n : string) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (order : string Vuna_dCore.t_List) -> (((((v_dfsPostFuel 100000) adjT) n) visited) order))

# 69 "Vuna/Ir/Analysis.vuna"
let rec v_postOrder = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__14) mc2) then ((((v_postOrder mc0) dtb__15) mc2) mc3) else (match ((((v_dfsPost mc0) dtb__14) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__14) true) mc2)) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__17 } -> ((((v_postOrder mc0) dtb__15) dtb__16) dtb__17)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Ir/Analysis.vuna"
let rec v_foldNeighborsCollectFuel = (fun (fuel : int) (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (ms : string Vuna_dCore.t_List) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (comp : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = comp } else (match ms with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = comp }
  | Vuna_dCore.C_List__x58__x58_ (dtb__18, dtb__19) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__18) visited) then (((((v_foldNeighborsCollectFuel (fuel - 1)) adjT) dtb__19) visited) comp) else (match (((((v_dfsCollectFuel (fuel - 1)) adjT) dtb__18) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__18) true) visited)) comp) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__20; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__21 } -> (((((v_foldNeighborsCollectFuel (fuel - 1)) adjT) dtb__19) dtb__20) dtb__21)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 95 "Vuna/Ir/Analysis.vuna"
and v_dfsCollectFuel = (fun (fuel : int) (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (n : string) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (comp : string Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = comp } else (match (((((v_foldNeighborsCollectFuel (fuel - 1)) adjT) ((v_neighborsOf adjT) n)) visited) comp) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (n, dtb__23)) }
  | _ -> failwith "DT: impossible branch"
)))

# 92 "Vuna/Ir/Analysis.vuna"
let v_dfsCollect = (fun (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (n : string) (visited : (string, bool) B_dContainer_dHashMap.t_HashMap) (comp : string Vuna_dCore.t_List) -> (((((v_dfsCollectFuel 100000) adjT) n) visited) comp))

# 103 "Vuna/Ir/Analysis.vuna"
let rec v_collectComps = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : string Vuna_dCore.t_List Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__24, dtb__25) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__24) mc2) then ((((v_collectComps mc0) dtb__25) mc2) mc3) else (match ((((v_dfsCollect mc0) dtb__24) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__24) true) mc2)) Vuna_dCore.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> ((((v_collectComps mc0) dtb__25) dtb__26) (Vuna_dCore.C_List__x58__x58_ (dtb__27, mc3)))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Ir/Analysis.vuna"
let v_componentTblOf = (fun (comps : string Vuna_dCore.t_List Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_concatMap (fun (g : string Vuna_dCore.t_List) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic g) })) (Obj.magic g)))) comps)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 117 "Vuna/Ir/Analysis.vuna"
let rec v_addAllNames = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__28, dtb__29) -> ((v_addAllNames dtb__29) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__28) true) mc1))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vuna/Ir/Analysis.vuna"
let[@tail_mod_cons] rec v_filterNames = (fun (mc0 : (string) -> bool) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (mc0 dtb__30) then (Vuna_dCore.C_List__x58__x58_ (dtb__30, ((v_filterNames mc0) dtb__31))) else ((v_filterNames mc0) dtb__31))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Ir/Analysis.vuna"
let v_groupOf = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__33 with
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ (dtb__32, Vuna_dCore.C_List_Nil))
  | _ -> (let memberTbl = (B_dContainer_dHashMap.v_ofNames mc1) in ((v_filterNames (fun (m : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) m) memberTbl))) mc0))
)
  | _ -> (let memberTbl = (B_dContainer_dHashMap.v_ofNames mc1) in ((v_filterNames (fun (m : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) m) memberTbl))) mc0))
))

# 126 "Vuna/Ir/Analysis.vuna"
let[@tail_mod_cons] rec v_groupsFromCompsGo = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__34, dtb__35) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__34) mc3) then ((((v_groupsFromCompsGo mc0) mc1) dtb__35) mc3) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__34) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (Vuna_dCore.C_List__x58__x58_ (((v_groupOf mc1) dtb__36), ((((v_groupsFromCompsGo mc0) mc1) dtb__35) ((v_addAllNames dtb__36) mc3))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_groupsFromCompsGo mc0) mc1) dtb__35) mc3)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Ir/Analysis.vuna"
let v_groupsFromComps = (fun (comps : string Vuna_dCore.t_List Vuna_dCore.t_List) (names : string Vuna_dCore.t_List) -> ((((v_groupsFromCompsGo (v_componentTblOf comps)) names) names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 172 "Vuna/Ir/Analysis.vuna"
let rec v_indexGroups = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List Vuna_dCore.t_List) (mc2 : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__37, dtb__38) -> (((v_indexGroups (mc0 + 1)) dtb__38) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 }, mc2)))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Ir/Analysis.vuna"
let v_groupIndexTbl = (fun (indexed : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_concatMap (fun (p : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) })) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) indexed)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 188 "Vuna/Ir/Analysis.vuna"
let rec v_groupDepIdxGo = (fun (mc0 : int) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : string Vuna_dCore.t_List) (mc3 : (int, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : int Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__39, dtb__40) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__39) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (if (if (dtb__41 = mc0) then true else ((((B_dContainer_dHashMap.v_member B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) dtb__41) mc3)) then (((((v_groupDepIdxGo mc0) mc1) dtb__40) mc3) mc4) else (((((v_groupDepIdxGo mc0) mc1) dtb__40) (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) dtb__41) true) mc3)) (Vuna_dCore.C_List__x58__x58_ (dtb__41, mc4))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_groupDepIdxGo mc0) mc1) dtb__40) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc4)
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Ir/Analysis.vuna"
let v_groupDepIdx = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> (((((v_groupDepIdxGo dtb__42) mc1) ((B_dData_dList.v_concatMap (v_neighborsOf mc0)) dtb__43)) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Ir/Analysis.vuna"
let v_lookupInt = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (k : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) k) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> dtb__44
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Ir/Analysis.vuna"
let v_lookupNames = (fun (tbl : (int, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (k : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) k) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> dtb__45
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Ir/Analysis.vuna"
let v_lookupDeps = (fun (tbl : (int, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (k : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) k) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> dtb__46
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Ir/Analysis.vuna"
let v_addReverseEdges = (fun (mc0 : (int, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : (int, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__47; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__48 } -> (((B_dData_dList.v_foldl (fun (acc : (int, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (d : int) -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) d) ((B_dData_dList.v_append ((v_lookupDeps acc) d)) (Vuna_dCore.C_List__x58__x58_ (dtb__47, Vuna_dCore.C_List_Nil)))) acc))) mc0) dtb__48)
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Ir/Analysis.vuna"
let v_reverseDepTbl = (fun (pairs : (int, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl v_addReverseEdges) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)) pairs))

# 226 "Vuna/Ir/Analysis.vuna"
let[@tail_mod_cons] rec v_insertReady = (fun (mc0 : int) (mc1 : int Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 <= dtb__49) then (Vuna_dCore.C_List__x58__x58_ (mc0, (Vuna_dCore.C_List__x58__x58_ (dtb__49, dtb__50)))) else (Vuna_dCore.C_List__x58__x58_ (dtb__49, ((v_insertReady mc0) dtb__50))))
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ (mc0, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Ir/Analysis.vuna"
let rec v_orderGroupsGo = (fun (fuel : int) (grpTbl : (int, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (revTbl : (int, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (indeg : (int, int) B_dContainer_dHashMap.t_HashMap) (ready : int Vuna_dCore.t_List) (remaining : int) (acc : string Vuna_dCore.t_List Vuna_dCore.t_List) -> (if (fuel <= 0) then (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_DependencyCycle) else (if (remaining = 0) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse acc))) else (match ready with
  | Vuna_dCore.C_List_Nil -> (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_DependencyCycle)
  | Vuna_dCore.C_List__x58__x58_ (dtb__51, dtb__52) -> (let deps = ((v_lookupDeps revTbl) dtb__51) in (let indeg2 = (((B_dData_dList.v_foldl (fun (acc2 : (int, int) B_dContainer_dHashMap.t_HashMap) (d : int) -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) d) (((v_lookupInt indeg) d) - 1)) acc2))) indeg) deps) in (let ready2 = (((B_dData_dList.v_foldl (fun (r : int Vuna_dCore.t_List) (d : int) -> (if (((v_lookupInt indeg2) d) = 0) then ((v_insertReady d) r) else r))) dtb__52) deps) in (((((((v_orderGroupsGo (fuel - 1)) grpTbl) revTbl) indeg2) ready2) (remaining - 1)) (Vuna_dCore.C_List__x58__x58_ (((v_lookupNames grpTbl) dtb__51), acc))))))
  | _ -> failwith "DT: impossible branch"
))))

# 279 "Vuna/Ir/Analysis.vuna"
let rec v_allCovered = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__53, dtb__54) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__53) mc0) then ((v_allCovered mc0) dtb__54) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vuna/Ir/Analysis.vuna"
let v_checkGroupsCover = (fun (groups : string Vuna_dCore.t_List Vuna_dCore.t_List) (names : string Vuna_dCore.t_List) -> (let covered = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_concatMap (fun (g : string Vuna_dCore.t_List) -> (Obj.magic g))) groups)) in (if ((v_allCovered covered) names) then (Base_dDiagnostic.C_Check_OkC (groups)) else (Base_dDiagnostic.v_icInternal "SCC grouping dropped definitions (DFS budget exhausted?)"))))

# 284 "Vuna/Ir/Analysis.vuna"
let v_groupNeedsRec = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__56 with
  | Vuna_dCore.C_List_Nil -> ((B_dData_dList.v_memName dtb__55) ((v_neighborsOf mc0) dtb__55))
  | _ -> true
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Ir/Analysis.vuna"
let rec v_firstBadRecursiveValue = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__57, dtb__58) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__57) = 0) then (if (Vuna_dIr_dModel.v_irDefRecValueOk dtb__57) then (v_firstBadRecursiveValue dtb__58) else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.v_irDefName dtb__57)))) else (v_firstBadRecursiveValue dtb__58))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Ir/Analysis.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__59, dtb__60) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__59) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__59)) else ((v_findDefByName mc0) dtb__60))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Ir/Analysis.vuna"
let[@tail_mod_cons] rec v_groupDefsOf = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__61, dtb__62) -> (match ((v_findDefByName dtb__61) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_groupDefsOf mc0) dtb__62)
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (Vuna_dCore.C_List__x58__x58_ (dtb__63, ((v_groupDefsOf mc0) dtb__62)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Ir/Analysis.vuna"
let rec v_assembleGroups = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__64, dtb__65) -> (let members = ((v_groupDefsOf mc1) dtb__64) in (let isRec = ((v_groupNeedsRec mc0) dtb__64) in (let checked = (if isRec then (match (v_firstBadRecursiveValue members) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (Obj.magic (match ((v_findDefByName dtb__66) members) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (Obj.magic ((((Base_dErrorCatalog_dCodegen.v_cgErrDefAt (Vuna_dIr_dModel.v_irDefSpan dtb__67)) dtb__66) (Base_dErrorCatalog_dCodegen.C_CgError_RecursiveValueDefinition (dtb__66))) (Vuna_dCore.C_Vec__x58__x58_ (dtb__66, Vuna_dCore.C_Vec_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dCodegen.v_cgErr1 (Base_dErrorCatalog_dCodegen.C_CgError_RecursiveValueDefinition (dtb__66))) dtb__66))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = members }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = members }))) in ((Base_dCheck.v_bind checked) (fun (grp : Vuna_dIr_dModel.t_IrGroup) -> ((Base_dCheck.v_bind (((v_assembleGroups mc0) mc1) dtb__65)) (fun (tail : Vuna_dIr_dModel.t_IrGroup Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (grp, tail)))))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Ir/Analysis.vuna"
let rec v_countList = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__68, dtb__69) -> (1 + (v_countList dtb__69))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Ir/Analysis.vuna"
let v_orderGroups = (fun (adjT : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (groups : string Vuna_dCore.t_List Vuna_dCore.t_List) -> (let indexed = (((v_indexGroups 0) groups) Vuna_dCore.C_List_Nil) in (let groupIdxT = (v_groupIndexTbl indexed) in (let grpTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) ((B_dData_dList.v_map (fun (p : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) indexed)) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)) in (let depPairs = ((B_dData_dList.v_map (fun (p : (int, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_groupDepIdx adjT) groupIdxT) p) })) indexed) in (let revTbl = (v_reverseDepTbl depPairs) in (let indeg = (((B_dData_dList.v_foldl (fun (acc : (int, int) B_dContainer_dHashMap.t_HashMap) (p : (int, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) (v_countList (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) (Obj.magic acc)))) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)) depPairs) in (let ready = ((B_dData_dList.v_filter (fun (n : int) -> (((v_lookupInt indeg) n) = 0))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) indexed)) in (((((((v_orderGroupsGo ((v_countList groups) + 1)) grpTbl) revTbl) indeg) ready) (v_countList groups)) Vuna_dCore.C_List_Nil)))))))))

# 252 "Vuna/Ir/Analysis.vuna"
let v_groupNames = (fun (adj : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (names : string Vuna_dCore.t_List) -> (let nameTbl = (B_dContainer_dHashMap.v_ofNames names) in (let adj2 = ((B_dData_dList.v_map (fun (p : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) nameTbl))) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) adj) in (let adjT = (v_adjTblOf adj2) in (let revT = (v_reverseAdjTbl adj2) in (match ((((v_postOrder adjT) names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 } -> (let comps = ((((v_collectComps revT) dtb__71) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil) in (let groups = ((v_groupsFromComps comps) names) in ((Base_dCheck.v_bind ((v_orderGroups adjT) groups)) (fun (ordered : string Vuna_dCore.t_List Vuna_dCore.t_List) -> ((v_checkGroupsCover ordered) names)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 346 "Vuna/Ir/Analysis.vuna"
let v_depEdgeCount = (fun (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (d : Vuna_dIr_dModel.t_IrDef) -> (acc + (v_countList (Vuna_dIr_dModel.v_irDefDeps d))))) 0) defs))

# 353 "Vuna/Ir/Analysis.vuna"
let rec v_reachableNames = (fun (fuel : int) (pending : string Vuna_dCore.t_List) (defTbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then seen else (match pending with
  | Vuna_dCore.C_List_Nil -> seen
  | Vuna_dCore.C_List__x58__x58_ (dtb__72, dtb__73) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__72) seen) then ((((v_reachableNames (fuel - 1)) dtb__73) defTbl) seen) else (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__72) true) seen) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__72) defTbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_reachableNames (fuel - 1)) dtb__73) defTbl) seen2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> ((((v_reachableNames (fuel - 1)) ((B_dData_dList.v_append (Vuna_dIr_dModel.v_irDefDeps dtb__74)) dtb__73)) defTbl) seen2)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 338 "Vuna/Ir/Analysis.vuna"
let v_reachableDefs = (fun (seeds : string Vuna_dCore.t_List) (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (let defTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) in (let budget = ((8 + (v_countList seeds)) + (v_depEdgeCount defs)) in (let seen = ((((v_reachableNames budget) seeds) defTbl) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) in ((B_dData_dList.v_filter (fun (d : Vuna_dIr_dModel.t_IrDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Vuna_dIr_dModel.v_irDefName d)) seen))) defs)))))

# 375 "Vuna/Ir/Analysis.vuna"
let rec v_irStringsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__75) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__76) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__77) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__78) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__79) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__80) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__81, dtb__82, dtb__83, dtb__84, dtb__85) -> (v_irStringsOf dtb__85)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__86) -> ((B_dData_dList.v_concatMap v_irStringsOf) dtb__86)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__87, dtb__88, dtb__89, dtb__90, dtb__91) -> ((B_dData_dList.v_append (v_irStringsOf dtb__87)) ((B_dData_dList.v_append (v_irStringsOfAltMaybe dtb__89)) ((B_dData_dList.v_append (v_irStringsOfAltMaybe dtb__90)) (v_irStringsOfAltMaybe dtb__91))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__92, dtb__93, dtb__94, dtb__95) -> ((B_dData_dList.v_append (v_irStringsOf dtb__94)) ((B_dData_dList.v_concatMap v_irStringsOfAlt) dtb__95))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__96, dtb__97, dtb__98) -> ((B_dData_dList.v_append (v_irStringsOf dtb__96)) ((B_dData_dList.v_append (v_irStringsOf dtb__97)) (v_irStringsOf dtb__98)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__99) -> (v_irStringsOf dtb__99)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__100, dtb__101, dtb__102) -> ((B_dData_dList.v_append (v_irStringsOf dtb__101)) (v_irStringsOf dtb__102))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__103, dtb__104, dtb__105) -> (v_irStringsOf dtb__105)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__106, dtb__107, dtb__108) -> ((B_dData_dList.v_append (v_irStringsOf dtb__107)) (v_irStringsOf dtb__108))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__109, dtb__110, dtb__111) -> (v_irStringsOf dtb__111)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__112, dtb__113) -> ((B_dData_dList.v_concatMap v_irStringsOf) dtb__113)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__114, dtb__115, dtb__116, dtb__117) -> ((B_dData_dList.v_append (v_irStringsOf dtb__114)) ((B_dData_dList.v_concatMap v_irStringsOfField) dtb__116))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__118, dtb__119, dtb__120, dtb__121) -> (v_irStringsOf dtb__118)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__122, dtb__123, dtb__124, dtb__125) -> ((B_dData_dList.v_concatMap v_irStringsOf) dtb__125)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__126) -> (Vuna_dCore.C_List__x58__x58_ (dtb__126, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 402 "Vuna/Ir/Analysis.vuna"
and v_irStringsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (v_irStringsOf (B_dData_dTuple_dOps.v_secondOf p)))
# 405 "Vuna/Ir/Analysis.vuna"
and v_irStringsOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (v_irStringsOf (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 408 "Vuna/Ir/Analysis.vuna"
and v_irStringsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (v_irStringsOfAlt dtb__127)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Ir/Analysis.vuna"
let rec v_irFloatLitsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__128) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__129) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__130) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__131) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__132) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__133) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> (v_irFloatLitsOf dtb__138)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__139) -> ((B_dData_dList.v_concatMap v_irFloatLitsOf) dtb__139)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__140)) ((B_dData_dList.v_append (v_floatsOfAltMaybe dtb__142)) ((B_dData_dList.v_append (v_floatsOfAltMaybe dtb__143)) (v_floatsOfAltMaybe dtb__144))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__145, dtb__146, dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__147)) ((B_dData_dList.v_concatMap v_floatsOfAlt) dtb__148))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__149, dtb__150, dtb__151) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__149)) ((B_dData_dList.v_append (v_irFloatLitsOf dtb__150)) (v_irFloatLitsOf dtb__151)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__152) -> (v_irFloatLitsOf dtb__152)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__153, dtb__154, dtb__155) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__154)) (v_irFloatLitsOf dtb__155))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__156, dtb__157, dtb__158) -> (v_irFloatLitsOf dtb__158)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__159, dtb__160, dtb__161) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__160)) (v_irFloatLitsOf dtb__161))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__162, dtb__163, dtb__164) -> (v_irFloatLitsOf dtb__164)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__165, dtb__166) -> ((B_dData_dList.v_concatMap v_irFloatLitsOf) dtb__166)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__167, dtb__168, dtb__169, dtb__170) -> ((B_dData_dList.v_append (v_irFloatLitsOf dtb__167)) ((B_dData_dList.v_concatMap v_floatsOfField) dtb__169))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__171, dtb__172, dtb__173, dtb__174) -> (v_irFloatLitsOf dtb__171)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__175, dtb__176, dtb__177, dtb__178) -> ((B_dData_dList.v_concatMap v_irFloatLitsOf) dtb__178)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__179) -> (Vuna_dCore.C_List__x58__x58_ (dtb__179, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 441 "Vuna/Ir/Analysis.vuna"
and v_floatsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (v_irFloatLitsOf (B_dData_dTuple_dOps.v_secondOf p)))
# 444 "Vuna/Ir/Analysis.vuna"
and v_floatsOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (v_irFloatLitsOf (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 447 "Vuna/Ir/Analysis.vuna"
and v_floatsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (v_floatsOfAlt dtb__180)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Ir/Analysis.vuna"
let rec v_flattenApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__181, dtb__182, dtb__183) -> (let p = (v_flattenApp dtb__182) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (Vuna_dCore.C_List__x58__x58_ (dtb__183, Vuna_dCore.C_List_Nil))) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
))

# 460 "Vuna/Ir/Analysis.vuna"
let rec v_irGlobalsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__184) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__185) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__186) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__187) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__188) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__189) -> Vuna_dCore.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__190) -> (v_irGlobalsOf dtb__190)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__191, dtb__192, dtb__193, dtb__194, dtb__195) -> (v_irGlobalsOf dtb__195)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__196) -> ((B_dData_dList.v_concatMap v_irGlobalsOf) dtb__196)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__197)) ((B_dData_dList.v_append (v_globalsOfAltMaybe dtb__199)) ((B_dData_dList.v_append (v_globalsOfAltMaybe dtb__200)) (v_globalsOfAltMaybe dtb__201))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__202, dtb__203, dtb__204, dtb__205) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__204)) ((B_dData_dList.v_concatMap v_globalsOfAlt) dtb__205))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__206, dtb__207, dtb__208) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__206)) ((B_dData_dList.v_append (v_irGlobalsOf dtb__207)) (v_irGlobalsOf dtb__208)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__209, dtb__210, dtb__211) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__210)) (v_irGlobalsOf dtb__211))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__212, dtb__213, dtb__214) -> (v_irGlobalsOf dtb__214)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__215, dtb__216, dtb__217) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__216)) (v_irGlobalsOf dtb__217))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__218, dtb__219, dtb__220) -> (v_irGlobalsOf dtb__220)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__221, dtb__222) -> ((B_dData_dList.v_concatMap v_irGlobalsOf) dtb__222)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__223, dtb__224, dtb__225, dtb__226) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__223)) ((B_dData_dList.v_concatMap v_globalsOfField) dtb__225))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__227, dtb__228, dtb__229, dtb__230) -> (v_irGlobalsOf dtb__227)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__231, dtb__232, dtb__233, dtb__234) -> ((B_dData_dList.v_concatMap v_irGlobalsOf) dtb__234)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__235) -> (Vuna_dCore.C_List__x58__x58_ (dtb__235, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 486 "Vuna/Ir/Analysis.vuna"
and v_globalsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (v_irGlobalsOf (B_dData_dTuple_dOps.v_secondOf p)))
# 489 "Vuna/Ir/Analysis.vuna"
and v_globalsOfAlt = (fun (a : Vuna_dIr_dModel.t_IrAlt) -> (v_irGlobalsOf (Vuna_dIr_dModel.v_irAltBodyOf a)))
# 492 "Vuna/Ir/Analysis.vuna"
and v_globalsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (v_globalsOfAlt dtb__236)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Ir/Analysis.vuna"
let v_bodyRefCount = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (v_countList (v_irGlobalsOf dtb__237))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Ir/Analysis.vuna"
let v_refEdgeCount = (fun (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (d : Vuna_dIr_dModel.t_IrDef) -> ((acc + (v_bodyRefCount (Vuna_dIr_dModel.v_irDefBody d))) + (v_countList (Vuna_dIr_dModel.v_irDefDeps d))))) 0) defs))

# 515 "Vuna/Ir/Analysis.vuna"
let v_refsOfDef = (fun (keepDep : (string) -> bool) (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_filter keepDep) (Vuna_dIr_dModel.v_irDefDeps d))
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> ((B_dData_dList.v_append (v_irGlobalsOf dtb__238)) ((B_dData_dList.v_filter keepDep) (Vuna_dIr_dModel.v_irDefDeps d)))
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Ir/Analysis.vuna"
let rec v_closeRefsByRefs = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (keepDep : (string) -> bool) (work : string Vuna_dCore.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then seen else (match work with
  | Vuna_dCore.C_List_Nil -> seen
  | Vuna_dCore.C_List__x58__x58_ (dtb__239, dtb__240) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__239) seen) then (((((v_closeRefsByRefs (fuel - 1)) tbl) keepDep) dtb__240) seen) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__239) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_closeRefsByRefs (fuel - 1)) tbl) keepDep) dtb__240) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__239) true) seen))
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (((((v_closeRefsByRefs (fuel - 1)) tbl) keepDep) ((B_dData_dList.v_append ((v_refsOfDef keepDep) dtb__241)) dtb__240)) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__239) true) seen))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 499 "Vuna/Ir/Analysis.vuna"
let v_reachableDefsByRefs = (fun (keepDep : (string) -> bool) (fuel : int) (roots : string Vuna_dCore.t_List) (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (let tbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) in (let budget = ((8 + fuel) + (v_refEdgeCount defs)) in (let seen = (((((v_closeRefsByRefs budget) tbl) keepDep) roots) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) in ((B_dData_dList.v_filter (fun (d : Vuna_dIr_dModel.t_IrDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Vuna_dIr_dModel.v_irDefName d)) seen))) defs)))))

# 537 "Vuna/Ir/Analysis.vuna"
let v_irStringsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (v_irStringsOf dtb__242)
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Ir/Analysis.vuna"
let v_irFloatLitsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (v_irFloatLitsOf dtb__243)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Ir/Analysis.vuna"
let rec v_checkUniqueDefNamesGo = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__244, dtb__245) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__244) mc1) then (Base_dDiagnostic.v_icInternal (String.concat "" ["duplicate runtime definition name in IR: `"; dtb__244; "`"])) else ((v_checkUniqueDefNamesGo dtb__245) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__244) true) mc1)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Ir/Analysis.vuna"
let v_checkUniqueDefNames = (fun (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> ((v_checkUniqueDefNamesGo ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 592 "Vuna/Ir/Analysis.vuna"
let rec v_firstBadRecName = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string) -> bool) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__246, dtb__247) -> (if (mc1 dtb__246) then ((v_firstBadRecName dtb__247) mc1) else (B_dData_dMaybe.C_Maybe_Just (dtb__246)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Ir/Analysis.vuna"
let rec v_assembleGo = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List Vuna_dCore.t_List) (mc2 : (string) -> bool) (mc3 : (string) -> Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__248, dtb__249) -> (let isRec = ((v_groupNeedsRec mc0) dtb__248) in (let checked = (if isRec then (match ((v_firstBadRecName dtb__248) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (Obj.magic ((((Base_dErrorCatalog_dCodegen.v_cgErrDefAt (mc3 dtb__250)) dtb__250) (Base_dErrorCatalog_dCodegen.C_CgError_RecursiveValueDefinition (dtb__250))) (Vuna_dCore.C_Vec__x58__x58_ (dtb__250, Vuna_dCore.C_Vec_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__248 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__248 }))) in ((Base_dCheck.v_bind checked) (fun (grp : (bool, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((v_assembleGo mc0) dtb__249) mc2) mc3)) (fun (tail : (bool, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (grp, tail))))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Ir/Analysis.vuna"
let v_groupNamesGo = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List Vuna_dCore.t_List Base_dDiagnostic.t_Check) (mc3 : (string) -> bool) (mc4 : (string) -> Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | Base_dDiagnostic.C_Check_OkC (dtb__251) -> ((((v_assembleGo mc0) dtb__251) mc3) mc4)
  | Base_dDiagnostic.C_Check_ErrC (dtb__252) -> (Base_dDiagnostic.C_Check_ErrC (dtb__252))
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Ir/Analysis.vuna"
let v_assembleGroupNames = (fun (adj : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (names : string Vuna_dCore.t_List) (recOk : (string) -> bool) (spanOf : (string) -> Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (((((v_groupNamesGo (v_adjTblOf adj)) names) ((v_groupNames adj) names)) recOk) spanOf))

# 598 "Vuna/Ir/Analysis.vuna"
let rec v_irMentionsGlobal = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__253, dtb__254, dtb__255, dtb__256, dtb__257) -> ((v_irMentionsGlobal mc0) dtb__257)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__258) -> ((v_anyMentions mc0) dtb__258)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263) -> (if ((v_irMentionsGlobal mc0) dtb__259) then true else (if ((v_anyMentionsAltM mc0) dtb__261) then true else (if ((v_anyMentionsAltM mc0) dtb__262) then true else ((v_anyMentionsAltM mc0) dtb__263))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__264, dtb__265, dtb__266, dtb__267) -> (if ((v_irMentionsGlobal mc0) dtb__266) then true else ((v_anyMentionsAlts mc0) dtb__267))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__268, dtb__269, dtb__270) -> (if ((v_irMentionsGlobal mc0) dtb__268) then true else (if ((v_irMentionsGlobal mc0) dtb__269) then true else ((v_irMentionsGlobal mc0) dtb__270)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__271, dtb__272, dtb__273) -> (if ((v_irMentionsGlobal mc0) dtb__272) then true else ((v_irMentionsGlobal mc0) dtb__273))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__274, dtb__275, dtb__276) -> ((v_irMentionsGlobal mc0) dtb__276)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__277, dtb__278, dtb__279) -> (if ((v_irMentionsGlobal mc0) dtb__278) then true else ((v_irMentionsGlobal mc0) dtb__279))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__280, dtb__281, dtb__282) -> ((v_irMentionsGlobal mc0) dtb__282)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__283, dtb__284) -> ((v_anyMentions mc0) dtb__284)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__285, dtb__286, dtb__287, dtb__288) -> (if ((v_irMentionsGlobal mc0) dtb__285) then true else ((v_anyMentionsFields mc0) dtb__287))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__289, dtb__290, dtb__291, dtb__292) -> ((v_irMentionsGlobal mc0) dtb__289)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__293, dtb__294, dtb__295, dtb__296) -> ((v_anyMentions mc0) dtb__296)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__297) -> (dtb__297 = mc0)
  | _ -> false
))
# 621 "Vuna/Ir/Analysis.vuna"
and v_anyMentions = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__298, dtb__299) -> (if ((v_irMentionsGlobal mc0) dtb__298) then true else ((v_anyMentions mc0) dtb__299))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 625 "Vuna/Ir/Analysis.vuna"
and v_anyMentionsFields = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__300 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__302; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__303 } -> (if ((v_irMentionsGlobal mc0) dtb__303) then true else ((v_anyMentionsFields mc0) dtb__301))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 629 "Vuna/Ir/Analysis.vuna"
and v_anyMentionsAlts = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__304, dtb__305) -> (if ((v_irMentionsGlobal mc0) (Vuna_dIr_dModel.v_irAltBodyOf dtb__304)) then true else ((v_anyMentionsAlts mc0) dtb__305))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 634 "Vuna/Ir/Analysis.vuna"
and v_anyMentionsAltM = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> ((v_irMentionsGlobal mc0) (Vuna_dIr_dModel.v_irAltBodyOf dtb__306))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
