open Vuna_runtime
type ('a0, 'a1) t_Hamt = C_Hamt_HamtNil | C_Hamt_HamtBucket of (int) * (('a0, 'a1) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Hamt_HamtBranch of (int) * ((('a0, 'a1) t_Hamt array))
and ('a0, 'a1) t_HashMap = C_HashMap_HashMapSmall of (('a0, 'a1) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) | C_HashMap_HashMapTrie of (('a0, 'a1) t_Hamt) * (int)

# 45 "Base/Container/HashMap.vuna"
let v__usmallLimit = 16

# 49 "Base/Container/HashMap.vuna"
let v__usmallShrink = 8

# 53 "Base/Container/HashMap.vuna"
let v__ufragOf = (fun (h : int) (shift : int) -> ((B_dData_dBits.v_band ((B_dData_dBits.v_shr h) shift)) 31))

# 57 "Base/Container/HashMap.vuna"
let v__ubitOf = (fun (frag : int) -> ((B_dData_dBits.v_shl 1) frag))

# 61 "Base/Container/HashMap.vuna"
let v__uindexOf = (fun (bm : int) (bit : int) -> (B_dData_dBits.v_popcount32 ((B_dData_dBits.v_band bm) (bit - 1))))

# 65 "Base/Container/HashMap.vuna"
let[@tail_mod_cons] rec v__ulistInsertAt = (fun mc0 (mc1 : int) mc2 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc1 <= 0) then (B_dData_dList.C_List__x58__x58_ (mc2, (B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1)))) else (B_dData_dList.C_List__x58__x58_ (dtb__0, (((v__ulistInsertAt dtb__1) (mc1 - 1)) mc2))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc2, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 70 "Base/Container/HashMap.vuna"
let[@tail_mod_cons] rec v__ulistRemoveAt = (fun mc0 (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (mc1 <= 0) then dtb__3 else (B_dData_dList.C_List__x58__x58_ (dtb__2, ((v__ulistRemoveAt dtb__3) (mc1 - 1)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 75 "Base/Container/HashMap.vuna"
let v__uarrayInsertAt = (fun arr (i : int) v -> (B_dContainer_dArray.v_fromList (((v__ulistInsertAt (B_dContainer_dArray.v_toList arr)) i) v)))

# 80 "Base/Container/HashMap.vuna"
let v__uarrayRemoveAt = (fun arr (i : int) -> (B_dContainer_dArray.v_fromList ((v__ulistRemoveAt (B_dContainer_dArray.v_toList arr)) i)))

# 85 "Base/Container/HashMap.vuna"
let v__usingleBranch = (fun (frag : int) child -> (C_Hamt_HamtBranch (((B_dData_dBits.v_shl 1) frag), (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (child, B_dData_dList.C_List_Nil))))))

# 89 "Base/Container/HashMap.vuna"
let v__utwoBranch = (fun (f1 : int) c1 (f2 : int) c2 -> (let bm = ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl 1) f1)) ((B_dData_dBits.v_shl 1) f2)) in (if (f1 < f2) then (C_Hamt_HamtBranch (bm, (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (c1, (B_dData_dList.C_List__x58__x58_ (c2, B_dData_dList.C_List_Nil))))))) else (C_Hamt_HamtBranch (bm, (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (c2, (B_dData_dList.C_List__x58__x58_ (c1, B_dData_dList.C_List_Nil))))))))))

# 99 "Base/Container/HashMap.vuna"
let rec v__ubucketPut = (fun _uctx0 mc0 mc1 mc2 -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__4 with
  | { B_dData_dPair.f_Pair_first = dtb__6; B_dData_dPair.f_Pair_second = dtb__7 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__6) then { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__5)) } else (match ((((v__ubucketPut _uctx0) mc0) mc1) dtb__5) with
  | { B_dData_dPair.f_Pair_first = dtb__8; B_dData_dPair.f_Pair_second = dtb__9 } -> { B_dData_dPair.f_Pair_first = dtb__8; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__6; B_dData_dPair.f_Pair_second = dtb__7 }, dtb__9)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, B_dData_dList.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
))

# 109 "Base/Container/HashMap.vuna"
let rec v__ubucketRemove = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dPair.f_Pair_first = dtb__12; B_dData_dPair.f_Pair_second = dtb__13 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__12) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__11 } else (match (((v__ubucketRemove _uctx0) mc0) dtb__11) with
  | { B_dData_dPair.f_Pair_first = dtb__14; B_dData_dPair.f_Pair_second = dtb__15 } -> { B_dData_dPair.f_Pair_first = dtb__14; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__12; B_dData_dPair.f_Pair_second = dtb__13 }, dtb__15)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 119 "Base/Container/HashMap.vuna"
let rec v__ubucketLookup = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (match dtb__16 with
  | { B_dData_dPair.f_Pair_first = dtb__18; B_dData_dPair.f_Pair_second = dtb__19 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__18) then (B_dData_dMaybe.C_Maybe_Just (dtb__19)) else (((v__ubucketLookup _uctx0) mc0) dtb__17))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 125 "Base/Container/HashMap.vuna"
let rec v__umerge = (fun _uctx0 (shift : int) (fuel : int) (h : int) key v (h2 : int) xs -> (let f = ((v__ufragOf h) shift) in (let f2 = ((v__ufragOf h2) shift) in (if (f = f2) then (if (fuel <= 1) then (C_Hamt_HamtBucket (h2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, xs)))) else ((v__usingleBranch f) ((((((((v__umerge _uctx0) (shift + 5)) (fuel - 1)) h) key) v) h2) xs))) else ((((v__utwoBranch f) (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, B_dData_dList.C_List_Nil))))) f2) (C_Hamt_HamtBucket (h2, xs)))))))

# 139 "Base/Container/HashMap.vuna"
let v__uinsertBottom = (fun _uctx0 (h : int) key v node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, B_dData_dList.C_List_Nil)))) }
  | C_Hamt_HamtBucket (dtb__20, dtb__21) -> (match ((((v__ubucketPut _uctx0) key) v) dtb__21) with
  | { B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = dtb__23 } -> { B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__20, dtb__23)) }
  | _ -> failwith "DT: impossible branch"
)
  | C_Hamt_HamtBranch (dtb__24, dtb__25) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | _ -> failwith "DT: impossible branch"
))

# 150 "Base/Container/HashMap.vuna"
let rec v__uinsertAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 mc5 -> (match mc5 with
  | C_Hamt_HamtBranch (dtb__26, dtb__27) -> (let f = ((v__ufragOf mc2) mc0) in (let bit = (v__ubitOf f) in (let i = ((v__uindexOf dtb__26) bit) in (let idx = (bi_natFromInt i) in (if (((B_dData_dBits.v_band dtb__26) bit) = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (((B_dData_dBits.v_bor dtb__26) bit), (((v__uarrayInsertAt dtb__27) i) (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc4 }, B_dData_dList.C_List_Nil))))))) } else (if (mc1 <= 1) then (match (((((v__uinsertBottom _uctx0) mc2) mc3) mc4) ((B_dContainer_dArray.v_get dtb__27) idx)) with
  | { B_dData_dPair.f_Pair_first = dtb__28; B_dData_dPair.f_Pair_second = dtb__29 } -> { B_dData_dPair.f_Pair_first = dtb__28; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__26, (((B_dContainer_dArray.v_set dtb__27) idx) dtb__29))) }
  | _ -> failwith "DT: impossible branch"
) else (match (((((((v__uinsertAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) ((B_dContainer_dArray.v_get dtb__27) idx)) with
  | { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = dtb__31 } -> { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__26, (((B_dContainer_dArray.v_set dtb__27) idx) dtb__31))) }
  | _ -> failwith "DT: impossible branch"
)))))))
  | C_Hamt_HamtBucket (dtb__32, dtb__33) -> (if (mc2 = dtb__32) then (match ((((v__ubucketPut _uctx0) mc3) mc4) dtb__33) with
  | { B_dData_dPair.f_Pair_first = dtb__34; B_dData_dPair.f_Pair_second = dtb__35 } -> { B_dData_dPair.f_Pair_first = dtb__34; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (mc2, dtb__35)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((((((((v__umerge _uctx0) mc0) mc1) mc2) mc3) mc4) dtb__32) dtb__33) })
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc4 }, B_dData_dList.C_List_Nil)))) }
  | _ -> failwith "DT: impossible branch"
))

# 174 "Base/Container/HashMap.vuna"
let v__utrieInsert = (fun _uctx0 _uctx1 key v root (n : int) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) key)) key) v) root) with
  | { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = dtb__37 } -> { B_dData_dPair.f_Pair_first = dtb__37; B_dData_dPair.f_Pair_second = (if dtb__36 then (n + 1) else n) }
  | _ -> failwith "DT: impossible branch"
))

# 183 "Base/Container/HashMap.vuna"
let rec v__utrieFromListGo = (fun _uctx0 _uctx1 mc0 mc1 (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__38 with
  | { B_dData_dPair.f_Pair_first = dtb__40; B_dData_dPair.f_Pair_second = dtb__41 } -> (match ((((((v__utrieInsert _uctx0) _uctx1) dtb__40) dtb__41) mc1) mc2) with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> (((((v__utrieFromListGo _uctx0) _uctx1) dtb__39) dtb__42) dtb__43)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapTrie (mc1, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 180 "Base/Container/HashMap.vuna"
let v__utrieFromList = (fun _uctx0 _uctx1 xs -> (((((v__utrieFromListGo _uctx0) _uctx1) xs) C_Hamt_HamtNil) 0))

# 190 "Base/Container/HashMap.vuna"
let v_insert = (fun _uctx0 _uctx1 mc0 mc1 mc2 -> (match mc2 with
  | C_HashMap_HashMapTrie (dtb__44, dtb__45) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) mc1) dtb__44) with
  | { B_dData_dPair.f_Pair_first = dtb__46; B_dData_dPair.f_Pair_second = dtb__47 } -> (C_HashMap_HashMapTrie (dtb__47, (if dtb__46 then (dtb__45 + 1) else dtb__45)))
  | _ -> failwith "DT: impossible branch"
)
  | C_HashMap_HashMapSmall (dtb__48, dtb__49) -> (let nd_uscrut11 = ((((v__ubucketPut _uctx1) mc0) mc1) dtb__48) in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__50; B_dData_dPair.f_Pair_second = dtb__51 } -> (if dtb__50 then (if (dtb__49 < v__usmallLimit) then (C_HashMap_HashMapSmall (dtb__51, (dtb__49 + 1))) else (((v__utrieFromList _uctx0) _uctx1) dtb__51)) else (C_HashMap_HashMapSmall (dtb__51, dtb__49)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 200 "Base/Container/HashMap.vuna"
let v__ulookupBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Hamt_HamtBucket (dtb__52, dtb__53) -> (((v__ubucketLookup _uctx0) key) dtb__53)
  | C_Hamt_HamtBranch (dtb__54, dtb__55) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 209 "Base/Container/HashMap.vuna"
let rec v__ulookupAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtBranch (dtb__56, dtb__57) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__56) bit) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let idx = (bi_natFromInt ((v__uindexOf dtb__56) bit)) in (let child = ((B_dContainer_dArray.v_get dtb__57) idx) in (if (mc1 <= 1) then (((v__ulookupBottom _uctx0) mc3) child) else ((((((v__ulookupAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child))))))
  | C_Hamt_HamtBucket (dtb__58, dtb__59) -> (((v__ubucketLookup _uctx0) mc3) dtb__59)
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 224 "Base/Container/HashMap.vuna"
let v_lookup = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__60, dtb__61) -> ((((((v__ulookupAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__60)
  | C_HashMap_HashMapSmall (dtb__62, dtb__63) -> (((v__ubucketLookup _uctx1) mc0) dtb__62)
  | _ -> failwith "DT: impossible branch"
))

# 229 "Base/Container/HashMap.vuna"
let v_member = (fun _uctx0 _uctx1 key t -> (match ((((v_lookup _uctx0) _uctx1) key) t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 236 "Base/Container/HashMap.vuna"
let v__uremoveBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | C_Hamt_HamtBucket (dtb__65, dtb__66) -> (let nd_uscrut9 = (((v__ubucketRemove _uctx0) key) dtb__66) in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = dtb__68 } -> (if dtb__67 then (match dtb__68 with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__65, dtb__68)) }
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtBranch (dtb__69, dtb__70) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | _ -> failwith "DT: impossible branch"
))

# 249 "Base/Container/HashMap.vuna"
let rec v__uremoveAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtBranch (dtb__71, dtb__72) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__71) bit) = 0) then { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, dtb__72)) } else (let i = ((v__uindexOf dtb__71) bit) in (let idx = (bi_natFromInt i) in (let child = ((B_dContainer_dArray.v_get dtb__72) idx) in (if (mc1 <= 1) then (let nd_uscrut16 = (((v__uremoveBottom _uctx0) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__73; B_dData_dPair.f_Pair_second = dtb__74 } -> (if dtb__73 then (match dtb__74 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__71) bit) in (if (bm2 = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil } else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (bm2, ((v__uarrayRemoveAt dtb__72) i))) }))
  | C_Hamt_HamtBucket (dtb__75, dtb__76) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, (((B_dContainer_dArray.v_set dtb__72) idx) dtb__74))) }
  | C_Hamt_HamtBranch (dtb__77, dtb__78) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, (((B_dContainer_dArray.v_set dtb__72) idx) dtb__74))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, dtb__72)) })
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut16 = ((((((v__uremoveAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__79; B_dData_dPair.f_Pair_second = dtb__80 } -> (if dtb__79 then (match dtb__80 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__71) bit) in (if (bm2 = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil } else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (bm2, ((v__uarrayRemoveAt dtb__72) i))) }))
  | C_Hamt_HamtBucket (dtb__81, dtb__82) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, (((B_dContainer_dArray.v_set dtb__72) idx) dtb__80))) }
  | C_Hamt_HamtBranch (dtb__83, dtb__84) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, (((B_dContainer_dArray.v_set dtb__72) idx) dtb__80))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__71, dtb__72)) })
  | _ -> failwith "DT: impossible branch"
))))))))
  | C_Hamt_HamtBucket (dtb__85, dtb__86) -> (let nd_uscrut12 = (((v__ubucketRemove _uctx0) mc3) dtb__86) in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = dtb__88 } -> (if dtb__87 then (match dtb__88 with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__85, dtb__88)) }
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__85, dtb__86)) })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> failwith "DT: impossible branch"
))

# 307 "Base/Container/HashMap.vuna"
let rec v_insertAll = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dPair.f_Pair_first = dtb__91; B_dData_dPair.f_Pair_second = dtb__92 } -> ((((v_insertAll _uctx0) _uctx1) dtb__90) (((((v_insert _uctx0) _uctx1) dtb__91) dtb__92) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 312 "Base/Container/HashMap.vuna"
let rec v_fromList = (fun _uctx0 _uctx1 mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (match dtb__93 with
  | { B_dData_dPair.f_Pair_first = dtb__95; B_dData_dPair.f_Pair_second = dtb__96 } -> (((((v_insert _uctx0) _uctx1) dtb__95) dtb__96) (((v_fromList _uctx0) _uctx1) dtb__94))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapSmall (B_dData_dList.C_List_Nil, 0))
  | _ -> failwith "DT: impossible branch"
))

# 317 "Base/Container/HashMap.vuna"
let v_ofNames = (fun (xs : string B_dData_dList.t_List) -> ((((v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dPair.f_Pair_first = (Obj.magic n); B_dData_dPair.f_Pair_second = true })) xs)) (((v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 321 "Base/Container/HashMap.vuna"
let rec v__utoListFuel = (fun (mc0 : int) mc1 -> (match mc1 with
  | C_Hamt_HamtBranch (dtb__97, dtb__98) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_concatMap (fun child -> ((v__utoListFuel (mc0 - 1)) (Obj.magic child)))) (B_dContainer_dArray.v_toList dtb__98)))
  | C_Hamt_HamtBucket (dtb__99, dtb__100) -> dtb__100
  | C_Hamt_HamtNil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 290 "Base/Container/HashMap.vuna"
let v_remove = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__101, dtb__102) -> (if (dtb__102 <= 0) then (C_HashMap_HashMapTrie (dtb__101, dtb__102)) else (let nd_uscrut10 = ((((((v__uremoveAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__101) in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__103; B_dData_dPair.f_Pair_second = dtb__104 } -> (if dtb__103 then (let n2 = (dtb__102 - 1) in (if (n2 <= v__usmallShrink) then (C_HashMap_HashMapSmall (((v__utoListFuel 13) dtb__104), n2)) else (C_HashMap_HashMapTrie (dtb__104, n2)))) else (C_HashMap_HashMapTrie (dtb__101, dtb__102)))
  | _ -> failwith "DT: impossible branch"
)))
  | C_HashMap_HashMapSmall (dtb__105, dtb__106) -> (let nd_uscrut10 = (((v__ubucketRemove _uctx1) mc0) dtb__105) in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__107; B_dData_dPair.f_Pair_second = dtb__108 } -> (if dtb__107 then (C_HashMap_HashMapSmall (dtb__108, (dtb__106 - 1))) else (C_HashMap_HashMapSmall (dtb__105, dtb__106)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 331 "Base/Container/HashMap.vuna"
let v_toList = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__109, dtb__110) -> ((v__utoListFuel 13) dtb__109)
  | C_HashMap_HashMapSmall (dtb__111, dtb__112) -> dtb__111
  | _ -> failwith "DT: impossible branch"
))

# 340 "Base/Container/HashMap.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Container_x36_46_x36_HashMap_x36_46_x36_HashMap_uk_uv = (fun _uctx0 _uctx1 -> (B_dClass_dShow.C_Show_Show ((fun m -> ("fromList " ^ ((B_dClass_dShow.v_show (B_dData_dList.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua ((B_dData_dPair.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Pair_x36_46_x36_Pair_ua_ub _uctx0) _uctx1))) (v_toList m)))))))

# 336 "Base/Container/HashMap.vuna"
let v_size = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__113, dtb__114) -> (bi_natFromInt dtb__114)
  | C_HashMap_HashMapSmall (dtb__115, dtb__116) -> (bi_natFromInt dtb__116)
  | _ -> failwith "DT: impossible branch"
))
