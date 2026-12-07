open Vuna_runtime
# 29 "Base/Data/Nat.vuna"
let v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (Vuna_dCore.C_Eq_Eq ((fun x y -> ((Vuna_dCore.v_toInt x) = (Vuna_dCore.v_toInt y))), (fun x y -> ((Vuna_dCore.v_toInt x) <> (Vuna_dCore.v_toInt y)))))

# 33 "Base/Data/Nat.vuna"
let v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (Vuna_dCore.C_Ord_Ord ((fun x y -> ((Vuna_dCore.v_toInt x) < (Vuna_dCore.v_toInt y))), (fun x y -> ((Vuna_dCore.v_toInt x) <= (Vuna_dCore.v_toInt y))), (fun x y -> ((Vuna_dCore.v_toInt x) > (Vuna_dCore.v_toInt y))), (fun x y -> ((Vuna_dCore.v_toInt x) >= (Vuna_dCore.v_toInt y)))))

# 39 "Base/Data/Nat.vuna"
let v_Num_u0f17b37b18c1daa4_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (Vuna_dCore.C_Num_Num ((fun x y -> (bi_natAdd x y)), (fun x y -> (bi_natSub x y)), (fun x y -> (bi_natMul x y)), (fun x y -> (
# 43 "Base/Data/Nat.vuna"
try (bi_natDiv x y) with dt_at_exn -> dt_at_reraise "Base/Data/Nat.vuna:43:15" dt_at_exn))))

# 45 "Base/Data/Nat.vuna"
let v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (B_dClass_dHashable.C_Hashable_Hashable ((fun n -> (Vuna_dCore.v_toInt n))))

# 48 "Base/Data/Nat.vuna"
let v_Semigroup_u21c0490139bd4559_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (B_dClass_dMonoid.C_Semigroup_Semigroup (Vuna_dCore.v_plus))

# 51 "Base/Data/Nat.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (B_dClass_dMonoid.C_Monoid_Monoid (0))

# 54 "Base/Data/Nat.vuna"
let v_Convert_u64292812f7b3db83_uVuna_x36_46_x36_Core_x36_46_x36_Nat_uVuna_x36_46_x36_Core_x36_46_x36_Int = (B_dClass_dConvert.C_Convert_Convert (Vuna_dCore.v_toInt))

# 15 "Base/Data/Nat.vuna"
let v_fromIntClamp = bi_natFromInt

# 19 "Base/Data/Nat.vuna"
let v_fromIntMaybe = (fun (n : int) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((v_fromIntClamp n)))))

# 57 "Base/Data/Nat.vuna"
let v_ConvertMaybe_u102508585032d032_uVuna_x36_46_x36_Core_x36_46_x36_Int_uVuna_x36_46_x36_Core_x36_46_x36_Nat = (B_dClass_dConvert.C_ConvertMaybe_ConvertMaybe (v_fromIntMaybe))

# 23 "Base/Data/Nat.vuna"
let v_pred = (fun (n : int) -> ((Vuna_dCore.v_minus n) 1))

# 27 "Base/Data/Nat.vuna"
let v_isZero = (fun (n : int) -> ((Vuna_dCore.v_toInt n) = 0))
