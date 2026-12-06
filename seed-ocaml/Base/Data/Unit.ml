open Vuna_runtime
type t_Unit = C_Unit_MkUnit

# 16 "@builtin/Base.Data.Unit.vuna"
let v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dEq.C_Eq_Eq ((fun (mc0 : t_Unit) (mc1 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> (match mc1 with
  | C_Unit_MkUnit -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)), (fun (mc0 : t_Unit) (mc1 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> (match mc1 with
  | C_Unit_MkUnit -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 20 "@builtin/Base.Data.Unit.vuna"
let v_Ord_u771918f7a616b309_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dOrd.C_Ord_Ord ((fun _u _u -> false), (fun _u _u -> true), (fun _u _u -> false), (fun _u _u -> true)))

# 26 "@builtin/Base.Data.Unit.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dShow.C_Show_Show ((fun (mc0 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> "MkUnit"
  | _ -> failwith "DT: impossible branch"
))))

# 29 "@builtin/Base.Data.Unit.vuna"
let v_Hashable_u6a959e8f52297980_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dHashable.C_Hashable_Hashable ((fun (mc0 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> 0
  | _ -> failwith "DT: impossible branch"
))))

# 32 "@builtin/Base.Data.Unit.vuna"
let v_Semigroup_u21c0490139bd4559_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dMonoid.C_Semigroup_Semigroup ((fun (mc0 : t_Unit) (mc1 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> (match mc1 with
  | C_Unit_MkUnit -> C_Unit_MkUnit
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 35 "@builtin/Base.Data.Unit.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uBase_x36_46_x36_Data_x36_46_x36_Unit_x36_46_x36_Unit = (B_dClass_dMonoid.C_Monoid_Monoid (C_Unit_MkUnit))
