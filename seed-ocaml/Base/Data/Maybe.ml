open Vuna_runtime
type 'a0 t_Maybe = C_Maybe_Nothing | C_Maybe_Just of ('a0)

# 44 "Base/Data/Maybe.vuna"
let v_Functor_u455773e5ead4bacc_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe = (Vuna_dCore.C_Functor_Functor (((Obj.magic (fun f m -> (match m with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__0) -> (C_Maybe_Just ((f dtb__0)))
  | _ -> failwith "DT: impossible branch"
))) : Obj.t)))

# 50 "Base/Data/Maybe.vuna"
let v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe = (Vuna_dCore.C_Monad_Monad (((Obj.magic (fun m f -> (match m with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__1) -> (f dtb__1)
  | _ -> failwith "DT: impossible branch"
))) : Obj.t)))

# 56 "Base/Data/Maybe.vuna"
let v_Applicative_u2b2b444bd70c3f37_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe = (Vuna_dCore.C_Applicative_Applicative (((Obj.magic (fun x -> (C_Maybe_Just (x)))) : Obj.t), ((Obj.magic (fun mf mx -> (match mf with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__2) -> (match mx with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__3) -> (C_Maybe_Just ((dtb__2 dtb__3)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))) : Obj.t), ((Obj.magic (fun f ma mb -> (match ma with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__4) -> (match mb with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__5) -> (C_Maybe_Just (((f dtb__4) dtb__5)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))) : Obj.t)))

# 76 "Base/Data/Maybe.vuna"
let v_Show_u80a6a2355a295350_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (Vuna_dCore.C_Show_Show ((fun m -> (match m with
  | C_Maybe_Nothing -> "Nothing"
  | C_Maybe_Just (dtb__6) -> ("Just " ^ ((Vuna_dCore.v_show _uctx0) dtb__6))
  | _ -> failwith "DT: impossible branch"
)))))

# 83 "Base/Data/Maybe.vuna"
let rec v_Eq_u3c6ddbeb1f03c880_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (Vuna_dCore.C_Eq_Eq ((fun mc0 mc1 -> (match mc0 with
  | C_Maybe_Just (dtb__7) -> (match mc1 with
  | C_Maybe_Just (dtb__8) -> (((Vuna_dCore.v__x61__x61_ _uctx0) dtb__7) dtb__8)
  | _ -> false
)
  | C_Maybe_Nothing -> (match mc1 with
  | C_Maybe_Nothing -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun m n -> (if (((Vuna_dCore.v__x61__x61_ (v_Eq_u3c6ddbeb1f03c880_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua _uctx0)) m) n) then false else true)))))

# 90 "Base/Data/Maybe.vuna"
let rec v_Ord_ue1b91898e9633cdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (Vuna_dCore.C_Ord_Ord ((fun mc0 mc1 -> (match mc0 with
  | C_Maybe_Just (dtb__9) -> (match mc1 with
  | C_Maybe_Just (dtb__10) -> (((Vuna_dCore.v__x60_ _uctx0) dtb__9) dtb__10)
  | C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | C_Maybe_Nothing -> (match mc1 with
  | C_Maybe_Just (dtb__11) -> true
  | C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)), (fun m n -> (if (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua _uctx0)) m) n) then true else (Vuna_dCore.v_not (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua _uctx0)) n) m)))), (fun m n -> (((Vuna_dCore.v__x60_ (v_Ord_ue1b91898e9633cdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua _uctx0)) n) m)), (fun m n -> (((Vuna_dCore.v__x60__x61_ (v_Ord_ue1b91898e9633cdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua _uctx0)) n) m)))))

# 99 "Base/Data/Maybe.vuna"
let v_Hashable_u6a959e8f52297980_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (B_dClass_dHashable.C_Hashable_Hashable ((fun m -> (match m with
  | C_Maybe_Nothing -> 0
  | C_Maybe_Just (dtb__12) -> ((B_dClass_dHashable.v_hashCombine 1) ((B_dClass_dHashable.v_hash _uctx0) dtb__12))
  | _ -> failwith "DT: impossible branch"
)))))

# 105 "Base/Data/Maybe.vuna"
let v_Semigroup_u21c0490139bd4559_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (B_dClass_dMonoid.C_Semigroup_Semigroup ((fun m n -> (match m with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__13) -> (match n with
  | C_Maybe_Nothing -> C_Maybe_Nothing
  | C_Maybe_Just (dtb__14) -> (C_Maybe_Just ((((B_dClass_dMonoid.v_mappend _uctx0) dtb__13) dtb__14)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 114 "Base/Data/Maybe.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua = (fun _uctx0 -> (B_dClass_dMonoid.C_Monoid_Monoid ((C_Maybe_Just ((B_dClass_dMonoid.v_mempty _uctx0))))))

# 117 "Base/Data/Maybe.vuna"
let v_Foldable_u70ed3c8bd287bf69_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z m -> (match m with
  | C_Maybe_Nothing -> z
  | C_Maybe_Just (dtb__15) -> ((f dtb__15) z)
  | _ -> failwith "DT: impossible branch"
))) : Obj.t)))

# 123 "Base/Data/Maybe.vuna"
let v_Traversable_u8d5b00b732ee433e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_uf = (fun _uctx0 -> (B_dClass_dTraversable.C_Traversable_Traversable (((Obj.magic (fun fun_ m -> (match m with
  | C_Maybe_Nothing -> ((Vuna_dCore.v_pure _uctx0) C_Maybe_Nothing)
  | C_Maybe_Just (dtb__16) -> ((((Vuna_dCore.v_liftA2 _uctx0) (fun y _u -> (C_Maybe_Just (y)))) (fun_ dtb__16)) ((Vuna_dCore.v_pure _uctx0) dtb__16))
  | _ -> failwith "DT: impossible branch"
))) : Obj.t))))

# 25 "Base/Data/Maybe.vuna"
let v_fromMaybe = (fun mc0 mc1 -> (match mc1 with
  | C_Maybe_Just (dtb__17) -> dtb__17
  | C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 30 "Base/Data/Maybe.vuna"
let v_isJust = (fun mc0 -> (match mc0 with
  | C_Maybe_Just (dtb__18) -> true
  | C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 35 "Base/Data/Maybe.vuna"
let v_isNothing = (fun mc0 -> (match mc0 with
  | C_Maybe_Just (dtb__19) -> false
  | C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 40 "Base/Data/Maybe.vuna"
let v_maybe = (fun mc0 mc1 mc2 -> (match mc2 with
  | C_Maybe_Just (dtb__20) -> (mc1 dtb__20)
  | C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
))
