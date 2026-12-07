open Vuna_runtime
# 6 "Base/Class/Ord.vuna"
let v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Bool = (Vuna_dCore.C_Ord_Ord ((fun (mc0 : bool) (mc1 : bool) -> (if mc0 then false else (if mc1 then true else false))), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then mc1 else true)), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then (if mc1 then false else true) else false)), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then true else mc1))))

# 16 "Base/Class/Ord.vuna"
let rec v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Ordering = (Vuna_dCore.C_Eq_Eq ((fun (mc0 : Vuna_dCore.t_Ordering) (mc1 : Vuna_dCore.t_Ordering) -> (match mc0 with
  | Vuna_dCore.C_Ordering_GT -> (match mc1 with
  | Vuna_dCore.C_Ordering_GT -> true
  | _ -> false
)
  | Vuna_dCore.C_Ordering_EQ -> (match mc1 with
  | Vuna_dCore.C_Ordering_EQ -> true
  | _ -> false
)
  | Vuna_dCore.C_Ordering_LT -> (match mc1 with
  | Vuna_dCore.C_Ordering_LT -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun a b -> (if (((Vuna_dCore.v__x61__x61_ v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Ordering) a) b) then false else true))))

# 23 "Base/Class/Ord.vuna"
let rec v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Ordering = (Vuna_dCore.C_Ord_Ord ((fun a b -> (match a with
  | Vuna_dCore.C_Ordering_LT -> (match b with
  | Vuna_dCore.C_Ordering_LT -> false
  | Vuna_dCore.C_Ordering_EQ -> true
  | Vuna_dCore.C_Ordering_GT -> true
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_Ordering_EQ -> (match b with
  | Vuna_dCore.C_Ordering_LT -> false
  | Vuna_dCore.C_Ordering_EQ -> false
  | Vuna_dCore.C_Ordering_GT -> true
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_Ordering_GT -> false
  | _ -> failwith "DT: impossible branch"
)), (fun a b -> (if (((Vuna_dCore.v__x60_ v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Ordering) a) b) then true else (Vuna_dCore.v_not (((Vuna_dCore.v__x60_ v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Ordering) b) a)))), (fun a b -> (((Vuna_dCore.v__x60_ v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Ordering) b) a)), (fun a b -> (((Vuna_dCore.v__x60__x61_ v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Ordering) b) a))))

# 53 "Base/Class/Ord.vuna"
let v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Ordering = (B_dClass_dHashable.C_Hashable_Hashable ((fun o -> (match o with
  | Vuna_dCore.C_Ordering_LT -> 0
  | Vuna_dCore.C_Ordering_EQ -> 1
  | Vuna_dCore.C_Ordering_GT -> 2
  | _ -> failwith "DT: impossible branch"
))))

# 42 "Base/Class/Ord.vuna"
let v_compare = (fun _uctx0 x y -> (if (((Vuna_dCore.v__x60_ _uctx0) x) y) then Vuna_dCore.C_Ordering_LT else (if (((Vuna_dCore.v__x60_ _uctx0) y) x) then Vuna_dCore.C_Ordering_GT else Vuna_dCore.C_Ordering_EQ)))

# 45 "Base/Class/Ord.vuna"
let v_min = (fun _uctx0 x y -> (if (((Vuna_dCore.v__x60__x61_ _uctx0) x) y) then x else y))

# 48 "Base/Class/Ord.vuna"
let v_max = (fun _uctx0 x y -> (if (((Vuna_dCore.v__x60__x61_ _uctx0) x) y) then y else x))

# 51 "Base/Class/Ord.vuna"
let v_clamp = (fun _uctx0 lo hi x -> (((v_max _uctx0) lo) (((v_min _uctx0) hi) x)))
