open Vuna_runtime
type ('a0, 'a1) t_Hamt = C_Hamt_HamtNil | C_Hamt_HamtBucket of (int) * (('a0, 'a1) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Hamt_HamtBranch of (int) * ((('a0, 'a1) t_Hamt array)) | C_Hamt_HamtFull of ((('a0, 'a1) t_Hamt array))
and ('a0, 'a1) t_HashMap = C_HashMap_HashMapSmall of (('a0, 'a1) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) | C_HashMap_HashMapTrie of (('a0, 'a1) t_Hamt) * (int)

# 47 "Base/Container/HashMap.vuna"
let v__usmallLimit = 16

# 51 "Base/Container/HashMap.vuna"
let v__usmallShrink = 8

# 55 "Base/Container/HashMap.vuna"
let v__ufullBitmap = 4294967295

# 59 "Base/Container/HashMap.vuna"
let v__ubranchOrFull = (fun (bm : int) kids -> (if (bm = v__ufullBitmap) then (C_Hamt_HamtFull (kids)) else (C_Hamt_HamtBranch (bm, kids))))

# 63 "Base/Container/HashMap.vuna"
let v__ufragOf = (fun (h : int) (shift : int) -> ((B_dData_dBits.v_band ((B_dData_dBits.v_shr h) shift)) 31))

# 67 "Base/Container/HashMap.vuna"
let v__ubitOf = (fun (frag : int) -> ((B_dData_dBits.v_shl 1) frag))

# 71 "Base/Container/HashMap.vuna"
let v__uindexOf = (fun (bm : int) (bit : int) -> (B_dData_dBits.v_popcount32 ((B_dData_dBits.v_band bm) (bit - 1))))

# 75 "Base/Container/HashMap.vuna"
let v__uarrayInsertAt = (fun arr (i : int) v -> (((B_dContainer_dArray.v_insertAt arr) (bi_natFromInt i)) v))

# 79 "Base/Container/HashMap.vuna"
let v__uarrayRemoveAt = (fun arr (i : int) -> ((B_dContainer_dArray.v_removeAt arr) (bi_natFromInt i)))

# 83 "Base/Container/HashMap.vuna"
let v__usingleBranch = (fun (frag : int) child -> (C_Hamt_HamtBranch (((B_dData_dBits.v_shl 1) frag), (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (child, B_dData_dList.C_List_Nil))))))

# 87 "Base/Container/HashMap.vuna"
let v__utwoBranch = (fun (f1 : int) c1 (f2 : int) c2 -> (let bm = ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl 1) f1)) ((B_dData_dBits.v_shl 1) f2)) in (if (f1 < f2) then (C_Hamt_HamtBranch (bm, (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (c1, (B_dData_dList.C_List__x58__x58_ (c2, B_dData_dList.C_List_Nil))))))) else (C_Hamt_HamtBranch (bm, (B_dContainer_dArray.v_fromList (B_dData_dList.C_List__x58__x58_ (c2, (B_dData_dList.C_List__x58__x58_ (c1, B_dData_dList.C_List_Nil))))))))))

# 97 "Base/Container/HashMap.vuna"
let rec v__ubucketPut = (fun _uctx0 mc0 mc1 mc2 -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dPair.f_Pair_first = dtb__2; B_dData_dPair.f_Pair_second = dtb__3 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__2) then { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__1)) } else (match ((((v__ubucketPut _uctx0) mc0) mc1) dtb__1) with
  | { B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = dtb__5 } -> { B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__2; B_dData_dPair.f_Pair_second = dtb__3 }, dtb__5)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, B_dData_dList.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
))

# 107 "Base/Container/HashMap.vuna"
let rec v__ubucketRemove = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dPair.f_Pair_first = dtb__8; B_dData_dPair.f_Pair_second = dtb__9 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__8) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__7 } else (match (((v__ubucketRemove _uctx0) mc0) dtb__7) with
  | { B_dData_dPair.f_Pair_first = dtb__10; B_dData_dPair.f_Pair_second = dtb__11 } -> { B_dData_dPair.f_Pair_first = dtb__10; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__8; B_dData_dPair.f_Pair_second = dtb__9 }, dtb__11)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 117 "Base/Container/HashMap.vuna"
let rec v__ubucketLookup = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__12 with
  | { B_dData_dPair.f_Pair_first = dtb__14; B_dData_dPair.f_Pair_second = dtb__15 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__14) then (B_dData_dMaybe.C_Maybe_Just (dtb__15)) else (((v__ubucketLookup _uctx0) mc0) dtb__13))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 123 "Base/Container/HashMap.vuna"
let rec v__umerge = (fun _uctx0 (shift : int) (fuel : int) (h : int) key v (h2 : int) xs -> (let f = ((v__ufragOf h) shift) in (let f2 = ((v__ufragOf h2) shift) in (if (f = f2) then (if (fuel <= 1) then (C_Hamt_HamtBucket (h2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, xs)))) else ((v__usingleBranch f) ((((((((v__umerge _uctx0) (shift + 5)) (fuel - 1)) h) key) v) h2) xs))) else ((((v__utwoBranch f) (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, B_dData_dList.C_List_Nil))))) f2) (C_Hamt_HamtBucket (h2, xs)))))))

# 137 "Base/Container/HashMap.vuna"
let v__uinsertBottom = (fun _uctx0 (h : int) key v node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = key; B_dData_dPair.f_Pair_second = v }, B_dData_dList.C_List_Nil)))) }
  | C_Hamt_HamtBucket (dtb__16, dtb__17) -> (match ((((v__ubucketPut _uctx0) key) v) dtb__17) with
  | { B_dData_dPair.f_Pair_first = dtb__18; B_dData_dPair.f_Pair_second = dtb__19 } -> { B_dData_dPair.f_Pair_first = dtb__18; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__16, dtb__19)) }
  | _ -> failwith "DT: impossible branch"
)
  | C_Hamt_HamtBranch (dtb__20, dtb__21) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | C_Hamt_HamtFull (dtb__22) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | _ -> failwith "DT: impossible branch"
))

# 149 "Base/Container/HashMap.vuna"
let rec v__uinsertAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 mc5 -> (match mc5 with
  | C_Hamt_HamtFull (dtb__23) -> (let idx = (bi_natFromInt ((v__ufragOf mc2) mc0)) in (let child = ((B_dContainer_dArray.v_get dtb__23) idx) in (match child with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull (dtb__23)) }
  | _ -> (if (mc1 <= 1) then (match (((((v__uinsertBottom _uctx0) mc2) mc3) mc4) child) with
  | { B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = dtb__25 } -> { B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull ((((B_dContainer_dArray.v_set dtb__23) idx) dtb__25))) }
  | _ -> failwith "DT: impossible branch"
) else (match (((((((v__uinsertAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) child) with
  | { B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = dtb__27 } -> { B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull ((((B_dContainer_dArray.v_set dtb__23) idx) dtb__27))) }
  | _ -> failwith "DT: impossible branch"
))
)))
  | C_Hamt_HamtBranch (dtb__28, dtb__29) -> (let f = ((v__ufragOf mc2) mc0) in (let bit = (v__ubitOf f) in (let i = ((v__uindexOf dtb__28) bit) in (let idx = (bi_natFromInt i) in (if (((B_dData_dBits.v_band dtb__28) bit) = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((v__ubranchOrFull ((B_dData_dBits.v_bor dtb__28) bit)) (((v__uarrayInsertAt dtb__29) i) (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc4 }, B_dData_dList.C_List_Nil)))))) } else (if (mc1 <= 1) then (match (((((v__uinsertBottom _uctx0) mc2) mc3) mc4) ((B_dContainer_dArray.v_get dtb__29) idx)) with
  | { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = dtb__31 } -> { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__28, (((B_dContainer_dArray.v_set dtb__29) idx) dtb__31))) }
  | _ -> failwith "DT: impossible branch"
) else (match (((((((v__uinsertAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) ((B_dContainer_dArray.v_get dtb__29) idx)) with
  | { B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = dtb__33 } -> { B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__28, (((B_dContainer_dArray.v_set dtb__29) idx) dtb__33))) }
  | _ -> failwith "DT: impossible branch"
)))))))
  | C_Hamt_HamtBucket (dtb__34, dtb__35) -> (if (mc2 = dtb__34) then (match ((((v__ubucketPut _uctx0) mc3) mc4) dtb__35) with
  | { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = dtb__37 } -> { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (mc2, dtb__37)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((((((((v__umerge _uctx0) mc0) mc1) mc2) mc3) mc4) dtb__34) dtb__35) })
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc4 }, B_dData_dList.C_List_Nil)))) }
  | _ -> failwith "DT: impossible branch"
))

# 186 "Base/Container/HashMap.vuna"
let v__utrieInsert = (fun _uctx0 _uctx1 key v root (n : int) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) key)) key) v) root) with
  | { B_dData_dPair.f_Pair_first = dtb__38; B_dData_dPair.f_Pair_second = dtb__39 } -> { B_dData_dPair.f_Pair_first = dtb__39; B_dData_dPair.f_Pair_second = (if dtb__38 then (n + 1) else n) }
  | _ -> failwith "DT: impossible branch"
))

# 195 "Base/Container/HashMap.vuna"
let rec v__utrieFromListGo = (fun _uctx0 _uctx1 mc0 mc1 (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> (match ((((((v__utrieInsert _uctx0) _uctx1) dtb__42) dtb__43) mc1) mc2) with
  | { B_dData_dPair.f_Pair_first = dtb__44; B_dData_dPair.f_Pair_second = dtb__45 } -> (((((v__utrieFromListGo _uctx0) _uctx1) dtb__41) dtb__44) dtb__45)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapTrie (mc1, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 192 "Base/Container/HashMap.vuna"
let v__utrieFromList = (fun _uctx0 _uctx1 xs -> (((((v__utrieFromListGo _uctx0) _uctx1) xs) C_Hamt_HamtNil) 0))

# 202 "Base/Container/HashMap.vuna"
let v_insert = (fun _uctx0 _uctx1 mc0 mc1 mc2 -> (match mc2 with
  | C_HashMap_HashMapTrie (dtb__46, dtb__47) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) mc1) dtb__46) with
  | { B_dData_dPair.f_Pair_first = dtb__48; B_dData_dPair.f_Pair_second = dtb__49 } -> (C_HashMap_HashMapTrie (dtb__49, (if dtb__48 then (dtb__47 + 1) else dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | C_HashMap_HashMapSmall (dtb__50, dtb__51) -> (let nd_uscrut11 = ((((v__ubucketPut _uctx1) mc0) mc1) dtb__50) in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__52; B_dData_dPair.f_Pair_second = dtb__53 } -> (if dtb__52 then (if (dtb__51 < v__usmallLimit) then (C_HashMap_HashMapSmall (dtb__53, (dtb__51 + 1))) else (((v__utrieFromList _uctx0) _uctx1) dtb__53)) else (C_HashMap_HashMapSmall (dtb__53, dtb__51)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 212 "Base/Container/HashMap.vuna"
let v__ulookupBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Hamt_HamtBucket (dtb__54, dtb__55) -> (((v__ubucketLookup _uctx0) key) dtb__55)
  | C_Hamt_HamtBranch (dtb__56, dtb__57) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Hamt_HamtFull (dtb__58) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 222 "Base/Container/HashMap.vuna"
let rec v__ulookupAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtFull (dtb__59) -> (let child = ((B_dContainer_dArray.v_get dtb__59) (bi_natFromInt ((v__ufragOf mc2) mc0))) in (match child with
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (if (mc1 <= 1) then (((v__ulookupBottom _uctx0) mc3) child) else ((((((v__ulookupAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child))
))
  | C_Hamt_HamtBranch (dtb__60, dtb__61) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__60) bit) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let idx = (bi_natFromInt ((v__uindexOf dtb__60) bit)) in (let child = ((B_dContainer_dArray.v_get dtb__61) idx) in (if (mc1 <= 1) then (((v__ulookupBottom _uctx0) mc3) child) else ((((((v__ulookupAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child))))))
  | C_Hamt_HamtBucket (dtb__62, dtb__63) -> (((v__ubucketLookup _uctx0) mc3) dtb__63)
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 243 "Base/Container/HashMap.vuna"
let v_lookup = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__64, dtb__65) -> ((((((v__ulookupAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__64)
  | C_HashMap_HashMapSmall (dtb__66, dtb__67) -> (((v__ubucketLookup _uctx1) mc0) dtb__66)
  | _ -> failwith "DT: impossible branch"
))

# 248 "Base/Container/HashMap.vuna"
let v_member = (fun _uctx0 _uctx1 key t -> (match ((((v_lookup _uctx0) _uctx1) key) t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 255 "Base/Container/HashMap.vuna"
let v__ucollapseKids = (fun (bm : int) kids -> (if ((B_dContainer_dArray.v_length kids) = 1) then (match ((B_dContainer_dArray.v_get kids) 0) with
  | C_Hamt_HamtBucket (dtb__69, dtb__70) -> ((B_dContainer_dArray.v_get kids) 0)
  | _ -> (C_Hamt_HamtBranch (bm, kids))
) else (C_Hamt_HamtBranch (bm, kids))))

# 265 "Base/Container/HashMap.vuna"
let v__uremoveBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | C_Hamt_HamtBucket (dtb__71, dtb__72) -> (let nd_uscrut9 = (((v__ubucketRemove _uctx0) key) dtb__72) in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__73; B_dData_dPair.f_Pair_second = dtb__74 } -> (if dtb__73 then (match dtb__74 with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__71, dtb__74)) }
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtBranch (dtb__75, dtb__76) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | C_Hamt_HamtFull (dtb__77) -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = node }
  | _ -> failwith "DT: impossible branch"
))

# 279 "Base/Container/HashMap.vuna"
let rec v__uremoveAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtFull (dtb__78) -> (let idx = (bi_natFromInt ((v__ufragOf mc2) mc0)) in (let child = ((B_dContainer_dArray.v_get dtb__78) idx) in (match child with
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 }
  | _ -> (let removed = (if (mc1 <= 1) then (((v__uremoveBottom _uctx0) mc3) child) else ((((((v__uremoveAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child)) in (let nd_uscrut14 = removed in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__79; B_dData_dPair.f_Pair_second = dtb__80 } -> (if dtb__79 then (match dtb__80 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor v__ufullBitmap) ((B_dData_dBits.v_shl 1) ((v__ufragOf mc2) mc0))) in { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (bm2, ((v__uarrayRemoveAt dtb__78) idx))) })
  | C_Hamt_HamtBucket (dtb__81, dtb__82) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull ((((B_dContainer_dArray.v_set dtb__78) idx) dtb__80))) }
  | C_Hamt_HamtBranch (dtb__83, dtb__84) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull ((((B_dContainer_dArray.v_set dtb__78) idx) dtb__80))) }
  | C_Hamt_HamtFull (dtb__85) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtFull ((((B_dContainer_dArray.v_set dtb__78) idx) dtb__80))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 })
  | _ -> failwith "DT: impossible branch"
)))
)))
  | C_Hamt_HamtBranch (dtb__86, dtb__87) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__86) bit) = 0) then { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 } else (let i = ((v__uindexOf dtb__86) bit) in (let idx = (bi_natFromInt i) in (let child = ((B_dContainer_dArray.v_get dtb__87) idx) in (if (mc1 <= 1) then (let nd_uscrut16 = (((v__uremoveBottom _uctx0) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__88; B_dData_dPair.f_Pair_second = dtb__89 } -> (if dtb__88 then (match dtb__89 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__86) bit) in (if (bm2 = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil } else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((v__ucollapseKids bm2) ((v__uarrayRemoveAt dtb__87) i)) }))
  | C_Hamt_HamtBucket (dtb__90, dtb__91) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__89))) }
  | C_Hamt_HamtBranch (dtb__92, dtb__93) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__89))) }
  | C_Hamt_HamtFull (dtb__94) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__89))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 })
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut16 = ((((((v__uremoveAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__95; B_dData_dPair.f_Pair_second = dtb__96 } -> (if dtb__95 then (match dtb__96 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__86) bit) in (if (bm2 = 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil } else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = ((v__ucollapseKids bm2) ((v__uarrayRemoveAt dtb__87) i)) }))
  | C_Hamt_HamtBucket (dtb__97, dtb__98) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__96))) }
  | C_Hamt_HamtBranch (dtb__99, dtb__100) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__96))) }
  | C_Hamt_HamtFull (dtb__101) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBranch (dtb__86, (((B_dContainer_dArray.v_set dtb__87) idx) dtb__96))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc4 })
  | _ -> failwith "DT: impossible branch"
))))))))
  | C_Hamt_HamtBucket (dtb__102, dtb__103) -> (let nd_uscrut12 = (((v__ubucketRemove _uctx0) mc3) dtb__103) in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__104; B_dData_dPair.f_Pair_second = dtb__105 } -> (if dtb__104 then (match dtb__105 with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__102, dtb__105)) }
) else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = (C_Hamt_HamtBucket (dtb__102, dtb__103)) })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtNil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_Hamt_HamtNil }
  | _ -> failwith "DT: impossible branch"
))

# 363 "Base/Container/HashMap.vuna"
let rec v_insertAll = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__106 with
  | { B_dData_dPair.f_Pair_first = dtb__108; B_dData_dPair.f_Pair_second = dtb__109 } -> ((((v_insertAll _uctx0) _uctx1) dtb__107) (((((v_insert _uctx0) _uctx1) dtb__108) dtb__109) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 368 "Base/Container/HashMap.vuna"
let rec v_fromList = (fun _uctx0 _uctx1 mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | { B_dData_dPair.f_Pair_first = dtb__112; B_dData_dPair.f_Pair_second = dtb__113 } -> (((((v_insert _uctx0) _uctx1) dtb__112) dtb__113) (((v_fromList _uctx0) _uctx1) dtb__111))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapSmall (B_dData_dList.C_List_Nil, 0))
  | _ -> failwith "DT: impossible branch"
))

# 373 "Base/Container/HashMap.vuna"
let v_ofNames = (fun (xs : string B_dData_dList.t_List) -> ((((v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dPair.f_Pair_first = (Obj.magic n); B_dData_dPair.f_Pair_second = true })) xs)) (((v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 377 "Base/Container/HashMap.vuna"
let rec v__utoListFuel = (fun (mc0 : int) mc1 -> (match mc1 with
  | C_Hamt_HamtBranch (dtb__114, dtb__115) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_concatMap (fun child -> ((v__utoListFuel (mc0 - 1)) (Obj.magic child)))) (B_dContainer_dArray.v_toList dtb__115)))
  | C_Hamt_HamtFull (dtb__116) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_concatMap (fun child -> ((v__utoListFuel (mc0 - 1)) (Obj.magic child)))) (B_dContainer_dArray.v_toList dtb__116)))
  | C_Hamt_HamtBucket (dtb__117, dtb__118) -> dtb__118
  | C_Hamt_HamtNil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 346 "Base/Container/HashMap.vuna"
let v_remove = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__119, dtb__120) -> (if (dtb__120 <= 0) then (C_HashMap_HashMapTrie (dtb__119, dtb__120)) else (let nd_uscrut10 = ((((((v__uremoveAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__119) in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__121; B_dData_dPair.f_Pair_second = dtb__122 } -> (if dtb__121 then (let n2 = (dtb__120 - 1) in (if (n2 <= v__usmallShrink) then (C_HashMap_HashMapSmall (((v__utoListFuel 13) dtb__122), n2)) else (C_HashMap_HashMapTrie (dtb__122, n2)))) else (C_HashMap_HashMapTrie (dtb__119, dtb__120)))
  | _ -> failwith "DT: impossible branch"
)))
  | C_HashMap_HashMapSmall (dtb__123, dtb__124) -> (let nd_uscrut10 = (((v__ubucketRemove _uctx1) mc0) dtb__123) in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__125; B_dData_dPair.f_Pair_second = dtb__126 } -> (if dtb__125 then (C_HashMap_HashMapSmall (dtb__126, (dtb__124 - 1))) else (C_HashMap_HashMapSmall (dtb__123, dtb__124)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 392 "Base/Container/HashMap.vuna"
let v_toList = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__127, dtb__128) -> ((v__utoListFuel 13) dtb__127)
  | C_HashMap_HashMapSmall (dtb__129, dtb__130) -> dtb__129
  | _ -> failwith "DT: impossible branch"
))

# 401 "Base/Container/HashMap.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Container_x36_46_x36_HashMap_x36_46_x36_HashMap_uk_uv = (fun _uctx0 _uctx1 -> (B_dClass_dShow.C_Show_Show ((fun m -> ("fromList " ^ ((B_dClass_dShow.v_show (B_dData_dList.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua ((B_dData_dPair.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Pair_x36_46_x36_Pair_ua_ub _uctx0) _uctx1))) (v_toList m)))))))

# 397 "Base/Container/HashMap.vuna"
let v_size = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__131, dtb__132) -> (bi_natFromInt dtb__132)
  | C_HashMap_HashMapSmall (dtb__133, dtb__134) -> (bi_natFromInt dtb__134)
  | _ -> failwith "DT: impossible branch"
))
