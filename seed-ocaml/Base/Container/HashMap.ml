open Vuna_runtime
type ('a0, 'a1) t_Hamt = C_Hamt_HamtNil | C_Hamt_HamtBucket of (int) * (('a0, 'a1) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Hamt_HamtBranch of (int) * ((('a0, 'a1) t_Hamt array)) | C_Hamt_HamtFull of ((('a0, 'a1) t_Hamt array))
and ('a0, 'a1) t_HashMap = C_HashMap_HashMapSmall of (('a0, 'a1) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) | C_HashMap_HashMapTrie of (('a0, 'a1) t_Hamt) * (int)

# 51 "Base/Container/HashMap.vuna"
let v__usmallLimit = 16

# 55 "Base/Container/HashMap.vuna"
let v__usmallShrink = 8

# 59 "Base/Container/HashMap.vuna"
let v__ufullBitmap = 4294967295

# 63 "Base/Container/HashMap.vuna"
let v__ubranchOrFull = (fun (bm : int) kids -> (if (bm = v__ufullBitmap) then (C_Hamt_HamtFull (kids)) else (C_Hamt_HamtBranch (bm, kids))))

# 67 "Base/Container/HashMap.vuna"
let v__ufragOf = (fun (h : int) (shift : int) -> ((B_dData_dBits.v_band ((B_dData_dBits.v_shr h) shift)) 31))

# 71 "Base/Container/HashMap.vuna"
let v__ubitOf = (fun (frag : int) -> ((B_dData_dBits.v_shl 1) frag))

# 75 "Base/Container/HashMap.vuna"
let v__uindexOf = (fun (bm : int) (bit : int) -> (B_dData_dBits.v_popcount32 ((B_dData_dBits.v_band bm) (bit - 1))))

# 79 "Base/Container/HashMap.vuna"
let v__uarrayInsertAt = (fun arr (i : int) v -> (((B_dContainer_dArrayRaw.v_insertAt arr) (bi_natFromInt i)) v))

# 83 "Base/Container/HashMap.vuna"
let v__uarrayRemoveAt = (fun arr (i : int) -> ((B_dContainer_dArrayRaw.v_removeAt arr) (bi_natFromInt i)))

# 87 "Base/Container/HashMap.vuna"
let v__usingleBranch = (fun (frag : int) child -> (C_Hamt_HamtBranch (((B_dData_dBits.v_shl 1) frag), (B_dContainer_dArrayRaw.v_fromList (B_dData_dList.C_List__x58__x58_ (child, B_dData_dList.C_List_Nil))))))

# 91 "Base/Container/HashMap.vuna"
let v__utwoBranch = (fun (f1 : int) c1 (f2 : int) c2 -> (let bm = ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl 1) f1)) ((B_dData_dBits.v_shl 1) f2)) in (if (f1 < f2) then (C_Hamt_HamtBranch (bm, (B_dContainer_dArrayRaw.v_fromList (B_dData_dList.C_List__x58__x58_ (c1, (B_dData_dList.C_List__x58__x58_ (c2, B_dData_dList.C_List_Nil))))))) else (C_Hamt_HamtBranch (bm, (B_dContainer_dArrayRaw.v_fromList (B_dData_dList.C_List__x58__x58_ (c2, (B_dData_dList.C_List__x58__x58_ (c1, B_dData_dList.C_List_Nil))))))))))

# 101 "Base/Container/HashMap.vuna"
let rec v__ubucketPut = (fun _uctx0 mc0 mc1 mc2 -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__2) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__1)) } else (match ((((v__ubucketPut _uctx0) mc0) mc1) dtb__1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 }, dtb__5)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, B_dData_dList.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
))

# 111 "Base/Container/HashMap.vuna"
let rec v__ubucketRemove = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__8) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } else (match (((v__ubucketRemove _uctx0) mc0) dtb__7) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 }, dtb__11)) }
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 121 "Base/Container/HashMap.vuna"
let rec v__ubucketLookup = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__12 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__14; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__15 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__14) then (B_dData_dMaybe.C_Maybe_Just (dtb__15)) else (((v__ubucketLookup _uctx0) mc0) dtb__13))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 126 "Base/Container/HashMap.vuna"
let rec v__ubucketHas = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (match dtb__16 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__18; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__19 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) mc0) dtb__18) then true else (((v__ubucketHas _uctx0) mc0) dtb__17))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 132 "Base/Container/HashMap.vuna"
let rec v__umerge = (fun _uctx0 (shift : int) (fuel : int) (h : int) key v (h2 : int) xs -> (let f = ((v__ufragOf h) shift) in (let f2 = ((v__ufragOf h2) shift) in (if (f = f2) then (if (fuel <= 1) then (C_Hamt_HamtBucket (h2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = v }, xs)))) else ((v__usingleBranch f) ((((((((v__umerge _uctx0) (shift + 5)) (fuel - 1)) h) key) v) h2) xs))) else ((((v__utwoBranch f) (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = v }, B_dData_dList.C_List_Nil))))) f2) (C_Hamt_HamtBucket (h2, xs)))))))

# 146 "Base/Container/HashMap.vuna"
let v__uinsertBottom = (fun _uctx0 (h : int) key v node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = v }, B_dData_dList.C_List_Nil)))) }
  | C_Hamt_HamtBucket (dtb__20, dtb__21) -> (match ((((v__ubucketPut _uctx0) key) v) dtb__21) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (dtb__20, dtb__23)) }
  | _ -> failwith "DT: impossible branch"
)
  | C_Hamt_HamtBranch (dtb__24, dtb__25) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | C_Hamt_HamtFull (dtb__26) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | _ -> failwith "DT: impossible branch"
))

# 158 "Base/Container/HashMap.vuna"
let rec v__uinsertAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 mc5 -> (match mc5 with
  | C_Hamt_HamtFull (dtb__27) -> (let idx = (bi_natFromInt ((v__ufragOf mc2) mc0)) in (let child = ((B_dContainer_dArrayRaw.v_get dtb__27) idx) in (match child with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull (dtb__27)) }
  | _ -> (if (mc1 <= 1) then (match (((((v__uinsertBottom _uctx0) mc2) mc3) mc4) child) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__28; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__29 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__28; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__27) idx) dtb__29))) }
  | _ -> failwith "DT: impossible branch"
) else (match (((((((v__uinsertAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) child) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__27) idx) dtb__31))) }
  | _ -> failwith "DT: impossible branch"
))
)))
  | C_Hamt_HamtBranch (dtb__32, dtb__33) -> (let f = ((v__ufragOf mc2) mc0) in (let bit = (v__ubitOf f) in (let i = ((v__uindexOf dtb__32) bit) in (let idx = (bi_natFromInt i) in (if (((B_dData_dBits.v_band dtb__32) bit) = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((v__ubranchOrFull ((B_dData_dBits.v_bor dtb__32) bit)) (((v__uarrayInsertAt dtb__33) i) (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }, B_dData_dList.C_List_Nil)))))) } else (if (mc1 <= 1) then (match (((((v__uinsertBottom _uctx0) mc2) mc3) mc4) ((B_dContainer_dArrayRaw.v_get dtb__33) idx)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__32, (((B_dContainer_dArrayRaw.v_set dtb__33) idx) dtb__35))) }
  | _ -> failwith "DT: impossible branch"
) else (match (((((((v__uinsertAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) ((B_dContainer_dArrayRaw.v_get dtb__33) idx)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__32, (((B_dContainer_dArrayRaw.v_set dtb__33) idx) dtb__37))) }
  | _ -> failwith "DT: impossible branch"
)))))))
  | C_Hamt_HamtBucket (dtb__38, dtb__39) -> (if (mc2 = dtb__38) then (match ((((v__ubucketPut _uctx0) mc3) mc4) dtb__39) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__41 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (mc2, dtb__41)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((((v__umerge _uctx0) mc0) mc1) mc2) mc3) mc4) dtb__38) dtb__39) })
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }, B_dData_dList.C_List_Nil)))) }
  | _ -> failwith "DT: impossible branch"
))

# 195 "Base/Container/HashMap.vuna"
let v__uinsertBottomNew = (fun _uctx0 (h : int) key v node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (h, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = v }, B_dData_dList.C_List_Nil)))) }
  | C_Hamt_HamtBucket (dtb__42, dtb__43) -> (if (((v__ubucketHas _uctx0) key) dtb__43) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (dtb__42, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = v }, dtb__43)))) })
  | C_Hamt_HamtBranch (dtb__44, dtb__45) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | C_Hamt_HamtFull (dtb__46) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | _ -> failwith "DT: impossible branch"
))

# 206 "Base/Container/HashMap.vuna"
let rec v__uinsertAtNew = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 mc5 -> (match mc5 with
  | C_Hamt_HamtFull (dtb__47) -> (let idx = (bi_natFromInt ((v__ufragOf mc2) mc0)) in (let child = ((B_dContainer_dArrayRaw.v_get dtb__47) idx) in (match child with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }
  | _ -> (if (mc1 <= 1) then (let nd_uscrut14 = (((((v__uinsertBottomNew _uctx0) mc2) mc3) mc4) child) in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (if dtb__48 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__47) idx) dtb__49))) } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut14 = (((((((v__uinsertAtNew _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) child) in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (if dtb__50 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__47) idx) dtb__51))) } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })
  | _ -> failwith "DT: impossible branch"
)))
)))
  | C_Hamt_HamtBranch (dtb__52, dtb__53) -> (let f = ((v__ufragOf mc2) mc0) in (let bit = (v__ubitOf f) in (let i = ((v__uindexOf dtb__52) bit) in (let idx = (bi_natFromInt i) in (if (((B_dData_dBits.v_band dtb__52) bit) = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((v__ubranchOrFull ((B_dData_dBits.v_bor dtb__52) bit)) (((v__uarrayInsertAt dtb__53) i) (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }, B_dData_dList.C_List_Nil)))))) } else (if (mc1 <= 1) then (let nd_uscrut17 = (((((v__uinsertBottomNew _uctx0) mc2) mc3) mc4) ((B_dContainer_dArrayRaw.v_get dtb__53) idx)) in (match nd_uscrut17 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if dtb__54 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__52, (((B_dContainer_dArrayRaw.v_set dtb__53) idx) dtb__55))) } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut17 = (((((((v__uinsertAtNew _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) mc4) ((B_dContainer_dArrayRaw.v_get dtb__53) idx)) in (match nd_uscrut17 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if dtb__56 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__52, (((B_dContainer_dArrayRaw.v_set dtb__53) idx) dtb__57))) } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })
  | _ -> failwith "DT: impossible branch"
))))))))
  | C_Hamt_HamtBucket (dtb__58, dtb__59) -> (if (mc2 = dtb__58) then (if (((v__ubucketHas _uctx0) mc3) dtb__59) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }, dtb__59)))) }) else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((((v__umerge _uctx0) mc0) mc1) mc2) mc3) mc4) dtb__58) dtb__59) })
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (mc2, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }, B_dData_dList.C_List_Nil)))) }
  | _ -> failwith "DT: impossible branch"
))

# 246 "Base/Container/HashMap.vuna"
let v__utrieInsert = (fun _uctx0 _uctx1 key v root (n : int) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) key)) key) v) root) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = (if dtb__60 then (n + 1) else n) }
  | _ -> failwith "DT: impossible branch"
))

# 255 "Base/Container/HashMap.vuna"
let rec v__utrieFromListGo = (fun _uctx0 _uctx1 mc0 mc1 (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> (match ((((((v__utrieInsert _uctx0) _uctx1) dtb__64) dtb__65) mc1) mc2) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> (((((v__utrieFromListGo _uctx0) _uctx1) dtb__63) dtb__66) dtb__67)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapTrie (mc1, mc2))
  | _ -> failwith "DT: impossible branch"
))

# 252 "Base/Container/HashMap.vuna"
let v__utrieFromList = (fun _uctx0 _uctx1 xs -> (((((v__utrieFromListGo _uctx0) _uctx1) xs) C_Hamt_HamtNil) 0))

# 262 "Base/Container/HashMap.vuna"
let v_insert = (fun _uctx0 _uctx1 mc0 mc1 mc2 -> (match mc2 with
  | C_HashMap_HashMapTrie (dtb__68, dtb__69) -> (match (((((((v__uinsertAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) mc1) dtb__68) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 } -> (C_HashMap_HashMapTrie (dtb__71, (if dtb__70 then (dtb__69 + 1) else dtb__69)))
  | _ -> failwith "DT: impossible branch"
)
  | C_HashMap_HashMapSmall (dtb__72, dtb__73) -> (let nd_uscrut11 = ((((v__ubucketPut _uctx1) mc0) mc1) dtb__72) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__74; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__75 } -> (if dtb__74 then (if (dtb__73 < v__usmallLimit) then (C_HashMap_HashMapSmall (dtb__75, (dtb__73 + 1))) else (((v__utrieFromList _uctx0) _uctx1) dtb__75)) else (C_HashMap_HashMapSmall (dtb__75, dtb__73)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 273 "Base/Container/HashMap.vuna"
let v_insertIfAbsent = (fun _uctx0 _uctx1 mc0 mc1 mc2 -> (match mc2 with
  | C_HashMap_HashMapTrie (dtb__76, dtb__77) -> (let nd_uscrut11 = (((((((v__uinsertAtNew _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) mc1) dtb__76) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 } -> (if dtb__78 then (C_HashMap_HashMapTrie (dtb__79, (dtb__77 + 1))) else (C_HashMap_HashMapTrie (dtb__76, dtb__77)))
  | _ -> failwith "DT: impossible branch"
))
  | C_HashMap_HashMapSmall (dtb__80, dtb__81) -> (if (((v__ubucketHas _uctx1) mc0) dtb__80) then (C_HashMap_HashMapSmall (dtb__80, dtb__81)) else (if (dtb__81 < v__usmallLimit) then (C_HashMap_HashMapSmall ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__80)), (dtb__81 + 1))) else (((v__utrieFromList _uctx0) _uctx1) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__80)))))
  | _ -> failwith "DT: impossible branch"
))

# 287 "Base/Container/HashMap.vuna"
let v__ulookupBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Hamt_HamtBucket (dtb__82, dtb__83) -> (((v__ubucketLookup _uctx0) key) dtb__83)
  | C_Hamt_HamtBranch (dtb__84, dtb__85) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Hamt_HamtFull (dtb__86) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 297 "Base/Container/HashMap.vuna"
let rec v__ulookupAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtFull (dtb__87) -> (let child = ((B_dContainer_dArrayRaw.v_get dtb__87) (bi_natFromInt ((v__ufragOf mc2) mc0))) in (match child with
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (if (mc1 <= 1) then (((v__ulookupBottom _uctx0) mc3) child) else ((((((v__ulookupAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child))
))
  | C_Hamt_HamtBranch (dtb__88, dtb__89) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__88) bit) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let idx = (bi_natFromInt ((v__uindexOf dtb__88) bit)) in (let child = ((B_dContainer_dArrayRaw.v_get dtb__89) idx) in (if (mc1 <= 1) then (((v__ulookupBottom _uctx0) mc3) child) else ((((((v__ulookupAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child))))))
  | C_Hamt_HamtBucket (dtb__90, dtb__91) -> (((v__ubucketLookup _uctx0) mc3) dtb__91)
  | C_Hamt_HamtNil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 318 "Base/Container/HashMap.vuna"
let v_lookup = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__92, dtb__93) -> ((((((v__ulookupAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__92)
  | C_HashMap_HashMapSmall (dtb__94, dtb__95) -> (((v__ubucketLookup _uctx1) mc0) dtb__94)
  | _ -> failwith "DT: impossible branch"
))

# 323 "Base/Container/HashMap.vuna"
let v_member = (fun _uctx0 _uctx1 key t -> (match ((((v_lookup _uctx0) _uctx1) key) t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 330 "Base/Container/HashMap.vuna"
let v__ucollapseKids = (fun (bm : int) kids -> (if ((B_dContainer_dArrayRaw.v_length kids) = 1) then (match ((B_dContainer_dArrayRaw.v_get kids) 0) with
  | C_Hamt_HamtBucket (dtb__97, dtb__98) -> ((B_dContainer_dArrayRaw.v_get kids) 0)
  | _ -> (C_Hamt_HamtBranch (bm, kids))
) else (C_Hamt_HamtBranch (bm, kids))))

# 340 "Base/Container/HashMap.vuna"
let v__uremoveBottom = (fun _uctx0 key node -> (match node with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | C_Hamt_HamtBucket (dtb__99, dtb__100) -> (let nd_uscrut9 = (((v__ubucketRemove _uctx0) key) dtb__100) in (match nd_uscrut9 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__102 } -> (if dtb__101 then (match dtb__102 with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_Hamt_HamtNil }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (dtb__99, dtb__102)) }
) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtBranch (dtb__103, dtb__104) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | C_Hamt_HamtFull (dtb__105) -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = node }
  | _ -> failwith "DT: impossible branch"
))

# 354 "Base/Container/HashMap.vuna"
let rec v__uremoveAt = (fun _uctx0 (mc0 : int) (mc1 : int) (mc2 : int) mc3 mc4 -> (match mc4 with
  | C_Hamt_HamtFull (dtb__106) -> (let idx = (bi_natFromInt ((v__ufragOf mc2) mc0)) in (let child = ((B_dContainer_dArrayRaw.v_get dtb__106) idx) in (match child with
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }
  | _ -> (let removed = (if (mc1 <= 1) then (((v__uremoveBottom _uctx0) mc3) child) else ((((((v__uremoveAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child)) in (let nd_uscrut14 = removed in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__107; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__108 } -> (if dtb__107 then (match dtb__108 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor v__ufullBitmap) ((B_dData_dBits.v_shl 1) ((v__ufragOf mc2) mc0))) in { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (bm2, ((v__uarrayRemoveAt dtb__106) idx))) })
  | C_Hamt_HamtBucket (dtb__109, dtb__110) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__106) idx) dtb__108))) }
  | C_Hamt_HamtBranch (dtb__111, dtb__112) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__106) idx) dtb__108))) }
  | C_Hamt_HamtFull (dtb__113) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtFull ((((B_dContainer_dArrayRaw.v_set dtb__106) idx) dtb__108))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 })
  | _ -> failwith "DT: impossible branch"
)))
)))
  | C_Hamt_HamtBranch (dtb__114, dtb__115) -> (let bit = (v__ubitOf ((v__ufragOf mc2) mc0)) in (if (((B_dData_dBits.v_band dtb__114) bit) = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 } else (let i = ((v__uindexOf dtb__114) bit) in (let idx = (bi_natFromInt i) in (let child = ((B_dContainer_dArrayRaw.v_get dtb__115) idx) in (if (mc1 <= 1) then (let nd_uscrut16 = (((v__uremoveBottom _uctx0) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__117 } -> (if dtb__116 then (match dtb__117 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__114) bit) in (if (bm2 = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_Hamt_HamtNil } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((v__ucollapseKids bm2) ((v__uarrayRemoveAt dtb__115) i)) }))
  | C_Hamt_HamtBucket (dtb__118, dtb__119) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__117))) }
  | C_Hamt_HamtBranch (dtb__120, dtb__121) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__117))) }
  | C_Hamt_HamtFull (dtb__122) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__117))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 })
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut16 = ((((((v__uremoveAt _uctx0) (mc0 + 5)) (mc1 - 1)) mc2) mc3) child) in (match nd_uscrut16 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (if dtb__123 then (match dtb__124 with
  | C_Hamt_HamtNil -> (let bm2 = ((B_dData_dBits.v_bxor dtb__114) bit) in (if (bm2 = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_Hamt_HamtNil } else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = ((v__ucollapseKids bm2) ((v__uarrayRemoveAt dtb__115) i)) }))
  | C_Hamt_HamtBucket (dtb__125, dtb__126) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__124))) }
  | C_Hamt_HamtBranch (dtb__127, dtb__128) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__124))) }
  | C_Hamt_HamtFull (dtb__129) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBranch (dtb__114, (((B_dContainer_dArrayRaw.v_set dtb__115) idx) dtb__124))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 })
  | _ -> failwith "DT: impossible branch"
))))))))
  | C_Hamt_HamtBucket (dtb__130, dtb__131) -> (let nd_uscrut12 = (((v__ubucketRemove _uctx0) mc3) dtb__131) in (match nd_uscrut12 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> (if dtb__132 then (match dtb__133 with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_Hamt_HamtNil }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (dtb__130, dtb__133)) }
) else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (C_Hamt_HamtBucket (dtb__130, dtb__131)) })
  | _ -> failwith "DT: impossible branch"
))
  | C_Hamt_HamtNil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = C_Hamt_HamtNil }
  | _ -> failwith "DT: impossible branch"
))

# 438 "Base/Container/HashMap.vuna"
let rec v_insertAll = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match dtb__134 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__136; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__137 } -> ((((v_insertAll _uctx0) _uctx1) dtb__135) (((((v_insert _uctx0) _uctx1) dtb__136) dtb__137) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 443 "Base/Container/HashMap.vuna"
let rec v_fromList = (fun _uctx0 _uctx1 mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__138, dtb__139) -> (match dtb__138 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__141 } -> (((((v_insert _uctx0) _uctx1) dtb__140) dtb__141) (((v_fromList _uctx0) _uctx1) dtb__139))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (C_HashMap_HashMapSmall (B_dData_dList.C_List_Nil, 0))
  | _ -> failwith "DT: impossible branch"
))

# 448 "Base/Container/HashMap.vuna"
let v_ofNames = (fun (xs : string B_dData_dList.t_List) -> ((((v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = true })) xs)) (((v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 452 "Base/Container/HashMap.vuna"
let rec v__utoListFuel = (fun (mc0 : int) mc1 -> (match mc1 with
  | C_Hamt_HamtBranch (dtb__142, dtb__143) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_concatMap (fun child -> ((v__utoListFuel (mc0 - 1)) (Obj.magic child)))) (B_dContainer_dArrayRaw.v_toList dtb__143)))
  | C_Hamt_HamtFull (dtb__144) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_concatMap (fun child -> ((v__utoListFuel (mc0 - 1)) (Obj.magic child)))) (B_dContainer_dArrayRaw.v_toList dtb__144)))
  | C_Hamt_HamtBucket (dtb__145, dtb__146) -> dtb__146
  | C_Hamt_HamtNil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 421 "Base/Container/HashMap.vuna"
let v_remove = (fun _uctx0 _uctx1 mc0 mc1 -> (match mc1 with
  | C_HashMap_HashMapTrie (dtb__147, dtb__148) -> (if (dtb__148 <= 0) then (C_HashMap_HashMapTrie (dtb__147, dtb__148)) else (let nd_uscrut10 = ((((((v__uremoveAt _uctx1) 0) 13) ((B_dClass_dHashable.v_hash _uctx0) mc0)) mc0) dtb__147) in (match nd_uscrut10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__149; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__150 } -> (if dtb__149 then (let n2 = (dtb__148 - 1) in (if (n2 <= v__usmallShrink) then (C_HashMap_HashMapSmall (((v__utoListFuel 13) dtb__150), n2)) else (C_HashMap_HashMapTrie (dtb__150, n2)))) else (C_HashMap_HashMapTrie (dtb__147, dtb__148)))
  | _ -> failwith "DT: impossible branch"
)))
  | C_HashMap_HashMapSmall (dtb__151, dtb__152) -> (let nd_uscrut10 = (((v__ubucketRemove _uctx1) mc0) dtb__151) in (match nd_uscrut10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__154 } -> (if dtb__153 then (C_HashMap_HashMapSmall (dtb__154, (dtb__152 - 1))) else (C_HashMap_HashMapSmall (dtb__151, dtb__152)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 467 "Base/Container/HashMap.vuna"
let v_toList = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__155, dtb__156) -> ((v__utoListFuel 13) dtb__155)
  | C_HashMap_HashMapSmall (dtb__157, dtb__158) -> dtb__157
  | _ -> failwith "DT: impossible branch"
))

# 476 "Base/Container/HashMap.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Container_x36_46_x36_HashMap_x36_46_x36_HashMap_uk_uv = (fun _uctx0 _uctx1 -> (B_dClass_dShow.C_Show_Show ((fun m -> ("fromList " ^ ((B_dClass_dShow.v_show (B_dData_dList.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua ((B_dData_dTuple.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Tuple_x36_46_x36_Tuple2_ua_ub _uctx0) _uctx1))) (v_toList m)))))))

# 479 "Base/Container/HashMap.vuna"
let v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Container_x36_46_x36_HashMap_x36_46_x36_HashMap_uk = (fun _uctx0 _uctx1 -> (B_dClass_dFunctor.C_Functor_Functor (((Obj.magic (fun f m -> (((v_fromList _uctx1) _uctx0) ((B_dData_dList.v_map (fun p -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (f (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) (v_toList m))))) : Obj.t))))

# 482 "Base/Container/HashMap.vuna"
let v_Foldable_u70ed3c8bd287bf69_uBase_x36_46_x36_Container_x36_46_x36_HashMap_x36_46_x36_HashMap_uk = (fun _uctx0 _uctx1 -> (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z m -> (((B_dData_dList.v_foldr (fun p acc -> ((f (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) acc))) z) (v_toList m)))) : Obj.t))))

# 472 "Base/Container/HashMap.vuna"
let v_size = (fun mc0 -> (match mc0 with
  | C_HashMap_HashMapTrie (dtb__159, dtb__160) -> (bi_natFromInt dtb__160)
  | C_HashMap_HashMapSmall (dtb__161, dtb__162) -> (bi_natFromInt dtb__162)
  | _ -> failwith "DT: impossible branch"
))
