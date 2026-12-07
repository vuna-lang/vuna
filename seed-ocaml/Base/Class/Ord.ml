open Vuna_runtime
# 6 "Base/Class/Ord.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Bool = (Core.C_Ord_Ord ((fun (mc0 : bool) (mc1 : bool) -> (if mc0 then false else (if mc1 then true else false))), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then mc1 else true)), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then (if mc1 then false else true) else false)), (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then true else mc1))))

# 16 "Base/Class/Ord.vuna"
let rec v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Ordering = (Core.C_Eq_Eq ((fun (mc0 : Core.t_Ordering) (mc1 : Core.t_Ordering) -> (match mc0 with
  | Core.C_Ordering_GT -> (match mc1 with
  | Core.C_Ordering_GT -> true
  | _ -> false
)
  | Core.C_Ordering_EQ -> (match mc1 with
  | Core.C_Ordering_EQ -> true
  | _ -> false
)
  | Core.C_Ordering_LT -> (match mc1 with
  | Core.C_Ordering_LT -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun a b -> (if (((Core.v__x61__x61_ v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Ordering) a) b) then false else true))))

# 23 "Base/Class/Ord.vuna"
let rec v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Ordering = (Core.C_Ord_Ord ((fun a b -> (match a with
  | Core.C_Ordering_LT -> (match b with
  | Core.C_Ordering_LT -> false
  | Core.C_Ordering_EQ -> true
  | Core.C_Ordering_GT -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_Ordering_EQ -> (match b with
  | Core.C_Ordering_LT -> false
  | Core.C_Ordering_EQ -> false
  | Core.C_Ordering_GT -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_Ordering_GT -> false
  | _ -> failwith "DT: impossible branch"
)), (fun a b -> (if (((Core.v__x60_ v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Ordering) a) b) then true else (Core.v_not (((Core.v__x60_ v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Ordering) b) a)))), (fun a b -> (((Core.v__x60_ v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Ordering) b) a)), (fun a b -> (((Core.v__x60__x61_ v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Ordering) b) a))))

# 53 "Base/Class/Ord.vuna"
let v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Ordering = (B_dClass_dHashable.C_Hashable_Hashable ((fun o -> (match o with
  | Core.C_Ordering_LT -> 0
  | Core.C_Ordering_EQ -> 1
  | Core.C_Ordering_GT -> 2
  | _ -> failwith "DT: impossible branch"
))))

# 42 "Base/Class/Ord.vuna"
let v_compare = (fun _uctx0 x y -> (if (((Core.v__x60_ _uctx0) x) y) then Core.C_Ordering_LT else (if (((Core.v__x60_ _uctx0) y) x) then Core.C_Ordering_GT else Core.C_Ordering_EQ)))

# 45 "Base/Class/Ord.vuna"
let v_min = (fun _uctx0 x y -> (if (((Core.v__x60__x61_ _uctx0) x) y) then x else y))

# 48 "Base/Class/Ord.vuna"
let v_max = (fun _uctx0 x y -> (if (((Core.v__x60__x61_ _uctx0) x) y) then y else x))

# 51 "Base/Class/Ord.vuna"
let v_clamp = (fun _uctx0 lo hi x -> (((v_max _uctx0) lo) (((v_min _uctx0) hi) x)))
