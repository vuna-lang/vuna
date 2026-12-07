open Vuna_runtime
# 191 "Base/Data/List.vuna"
let rec v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua = (fun _uctx0 -> (Vuna_dCore.C_Eq_Eq ((fun mc0 mc1 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (((Vuna_dCore.v__x61__x61_ _uctx0) dtb__0) dtb__2) then (((Vuna_dCore.v__x61__x61_ (v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) dtb__1) dtb__3) else false)
  | _ -> false
)
  | Vuna_dCore.C_List_Nil -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun xs ys -> (if (((Vuna_dCore.v__x61__x61_ (v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) xs) ys) then false else true)))))

# 198 "Base/Data/List.vuna"
let rec v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua = (fun _uctx0 -> (Vuna_dCore.C_Ord_Ord ((fun mc0 mc1 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__4, dtb__5) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__6, dtb__7) -> (if (((Vuna_dCore.v__x60_ _uctx0) dtb__4) dtb__6) then true else (if (((Vuna_dCore.v__x60_ _uctx0) dtb__6) dtb__4) then false else (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) dtb__5) dtb__7)))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__8, dtb__9) -> true
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)), (fun xs ys -> (if (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) xs) ys) then true else (Vuna_dCore.v_not (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) ys) xs)))), (fun xs ys -> (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) ys) xs)), (fun xs ys -> (((Vuna_dCore.v__x60__x61_ (v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) ys) xs)))))

# 208 "Base/Data/List.vuna"
let rec v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_List_ua = (fun _uctx0 -> (B_dClass_dHashable.C_Hashable_Hashable ((fun xs -> (match xs with
  | Vuna_dCore.C_List_Nil -> 0
  | Vuna_dCore.C_List__x58__x58_ (dtb__10, dtb__11) -> ((B_dClass_dHashable.v_hashCombine ((B_dClass_dHashable.v_hash _uctx0) dtb__10)) ((B_dClass_dHashable.v_hash (v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) dtb__11))
  | _ -> failwith "DT: impossible branch"
)))))

# 218 "Base/Data/List.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uVuna_x36_46_x36_Core_x36_46_x36_List_ua = (B_dClass_dMonoid.C_Monoid_Monoid (Vuna_dCore.C_List_Nil))

# 225 "Base/Data/List.vuna"
let rec v_Traversable_u8d5b00b732ee433e_uVuna_x36_46_x36_Core_x36_46_x36_List_uf = (fun _uctx0 -> (B_dClass_dTraversable.C_Traversable_Traversable (((Obj.magic (fun fun_ xs -> (match xs with
  | Vuna_dCore.C_List_Nil -> ((Vuna_dCore.v_pure _uctx0) Vuna_dCore.C_List_Nil)
  | Vuna_dCore.C_List__x58__x58_ (dtb__12, dtb__13) -> ((((Vuna_dCore.v_liftA2 _uctx0) (fun y ys -> (Vuna_dCore.C_List__x58__x58_ (y, ys)))) (fun_ dtb__12)) (((B_dClass_dTraversable.v_mapM (v_Traversable_u8d5b00b732ee433e_uVuna_x36_46_x36_Core_x36_46_x36_List_uf _uctx0)) fun_) dtb__13))
  | _ -> failwith "DT: impossible branch"
))) : Obj.t))))

# 27 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_append = (fun mc0 mc1 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__14, dtb__15) -> (Vuna_dCore.C_List__x58__x58_ (dtb__14, ((v_append dtb__15) mc1)))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 215 "Base/Data/List.vuna"
let v_Semigroup_u21c0490139bd4559_uVuna_x36_46_x36_Core_x36_46_x36_List_ua = (B_dClass_dMonoid.C_Semigroup_Semigroup (v_append))

# 32 "Base/Data/List.vuna"
let rec v_reverseOnto = (fun mc0 mc1 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__16, dtb__17) -> ((v_reverseOnto dtb__17) (Vuna_dCore.C_List__x58__x58_ (dtb__16, mc1)))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 37 "Base/Data/List.vuna"
let v_reverse = (fun xs -> ((v_reverseOnto xs) Vuna_dCore.C_List_Nil))

# 46 "Base/Data/List.vuna"
let rec v_lengthInt = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__18, dtb__19) -> (1 + (v_lengthInt dtb__19))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 42 "Base/Data/List.vuna"
let v_length = (fun xs -> (bi_natFromInt (v_lengthInt xs)))

# 51 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_map = (fun mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__20, dtb__21) -> (Vuna_dCore.C_List__x58__x58_ ((mc0 dtb__20), ((v_map mc0) dtb__21)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 177 "Base/Data/List.vuna"
let v_Functor_u455773e5ead4bacc_uVuna_x36_46_x36_Core_x36_46_x36_List = (Vuna_dCore.C_Functor_Functor (((Obj.magic (fun f xs -> ((v_map f) xs))) : Obj.t)))

# 56 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_filter = (fun mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (mc0 dtb__22) then (Vuna_dCore.C_List__x58__x58_ (dtb__22, ((v_filter mc0) dtb__23))) else ((v_filter mc0) dtb__23))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 61 "Base/Data/List.vuna"
let rec v_foldl = (fun mc0 mc1 mc2 -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__24, dtb__25) -> (((v_foldl mc0) ((mc0 mc1) dtb__24)) dtb__25)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 66 "Base/Data/List.vuna"
let rec v_foldr = (fun mc0 mc1 mc2 -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__26, dtb__27) -> ((mc0 dtb__26) (((v_foldr mc0) mc1) dtb__27))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 222 "Base/Data/List.vuna"
let v_Foldable_u70ed3c8bd287bf69_uVuna_x36_46_x36_Core_x36_46_x36_List = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z xs -> (((v_foldr f) z) xs))) : Obj.t)))

# 76 "Base/Data/List.vuna"
let rec v_concatMapGo = (fun mc0 mc1 mc2 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__28, dtb__29) -> (((v_concatMapGo mc0) dtb__29) ((v_append (v_reverse (mc0 dtb__28))) mc2))
  | Vuna_dCore.C_List_Nil -> (v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 72 "Base/Data/List.vuna"
let v_concatMap = (fun f xs -> (((v_concatMapGo f) xs) Vuna_dCore.C_List_Nil))

# 180 "Base/Data/List.vuna"
let v_Monad_u18bce8eb51c93fdf_uVuna_x36_46_x36_Core_x36_46_x36_List = (Vuna_dCore.C_Monad_Monad (((Obj.magic (fun xs f -> ((v_concatMap f) xs))) : Obj.t)))

# 183 "Base/Data/List.vuna"
let v_Applicative_u2b2b444bd70c3f37_uVuna_x36_46_x36_Core_x36_46_x36_List = (Vuna_dCore.C_Applicative_Applicative (((Obj.magic (fun x -> (Vuna_dCore.C_List__x58__x58_ (x, Vuna_dCore.C_List_Nil)))) : Obj.t), ((Obj.magic (fun mf mx -> ((v_concatMap (fun g -> ((v_map (Obj.magic g)) mx))) mf))) : Obj.t), ((Obj.magic (fun f xs ys -> ((v_concatMap (fun a -> ((v_map (fun b -> ((f a) b))) ys))) xs))) : Obj.t)))

# 81 "Base/Data/List.vuna"
let rec v_mem = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (((Vuna_dCore.v__x61__x61_ _uctx0) mc0) dtb__30) then true else (((v_mem _uctx0) mc0) dtb__31))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 86 "Base/Data/List.vuna"
let rec v_memName = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (dtb__32 = mc0) then true else ((v_memName mc0) dtb__33))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 91 "Base/Data/List.vuna"
let rec v_lookupPair = (fun (mc0 : string) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__34, dtb__35) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__34) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__34))) else ((v_lookupPair mc0) dtb__35))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 98 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_nubNames = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((v_memName dtb__36) dtb__37) then (v_nubNames dtb__37) else (Vuna_dCore.C_List__x58__x58_ (dtb__36, (v_nubNames dtb__37))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 103 "Base/Data/List.vuna"
let rec v_allMem = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__38, dtb__39) -> (if ((v_memName dtb__38) mc1) then ((v_allMem dtb__39) mc1) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 108 "Base/Data/List.vuna"
let rec v_anyMem = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__40, dtb__41) -> (if ((v_memName dtb__40) mc1) then true else ((v_anyMem dtb__41) mc1))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 113 "Base/Data/List.vuna"
let rec v_hasDupNames = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__42, dtb__43) -> (if ((v_memName dtb__42) dtb__43) then true else (v_hasDupNames dtb__43))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 118 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_zip = (fun mc0 mc1 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__44, dtb__45) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__46, dtb__47) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__46 }, ((v_zip dtb__45) dtb__47)))
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
))

# 123 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_take = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (dtb__48, ((v_take (mc0 - 1)) dtb__49))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 128 "Base/Data/List.vuna"
let rec v_drop = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__50, dtb__51) -> (if (mc0 <= 0) then (Vuna_dCore.C_List__x58__x58_ (dtb__50, dtb__51)) else ((v_drop (mc0 - 1)) dtb__51))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 137 "Base/Data/List.vuna"
let rec v_nthGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__52, dtb__53) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__52)) else ((v_nthGo (mc0 - 1)) dtb__53))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 133 "Base/Data/List.vuna"
let v_nth = (fun (n : int) xs -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else ((v_nthGo n) xs)))

# 147 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_rangeFrom = (fun (i : int) (k : int) -> (if (k <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (i, ((v_rangeFrom (i + 1)) (k - 1))))))

# 143 "Base/Data/List.vuna"
let v_range = (fun (i : int) (n : int) -> ((v_rangeFrom i) (n - i)))

# 151 "Base/Data/List.vuna"
let[@tail_mod_cons] rec v_mapMaybe = (fun mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__54, dtb__55) -> (match (mc0 dtb__54) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mapMaybe mc0) dtb__55)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (Vuna_dCore.C_List__x58__x58_ (dtb__56, ((v_mapMaybe mc0) dtb__55)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 159 "Base/Data/List.vuna"
let rec v_firstJust = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__57 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just (dtb__59))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_firstJust dtb__58)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 168 "Base/Data/List.vuna"
let rec v_firstSuccess = (fun _uctx0 _hdict0 mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__60, dtb__61) -> (((Vuna_dCore.v__x62__x62__x61_ _uctx0) dtb__60) (fun v -> (match v with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> ((Vuna_dCore.v_pure _hdict0) (B_dData_dMaybe.C_Maybe_Just (dtb__62)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstSuccess _uctx0) _hdict0) dtb__61)
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> ((Vuna_dCore.v_pure _hdict0) B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))
