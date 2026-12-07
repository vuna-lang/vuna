open Vuna_runtime
# 29 "Base/Data/Nat.vuna"
let v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Nat = (Core.C_Eq_Eq ((fun x y -> ((Core.v_toInt x) = (Core.v_toInt y))), (fun x y -> ((Core.v_toInt x) <> (Core.v_toInt y)))))

# 33 "Base/Data/Nat.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Nat = (Core.C_Ord_Ord ((fun x y -> ((Core.v_toInt x) < (Core.v_toInt y))), (fun x y -> ((Core.v_toInt x) <= (Core.v_toInt y))), (fun x y -> ((Core.v_toInt x) > (Core.v_toInt y))), (fun x y -> ((Core.v_toInt x) >= (Core.v_toInt y)))))

# 39 "Base/Data/Nat.vuna"
let v_Num_u2439e30f660c6628_uCore_x36_46_x36_Nat = (Core.C_Num_Num ((fun x y -> (bi_natAdd x y)), (fun x y -> (bi_natSub x y)), (fun x y -> (bi_natMul x y)), (fun x y -> (
# 43 "Base/Data/Nat.vuna"
try (bi_natDiv x y) with dt_at_exn -> dt_at_reraise "Base/Data/Nat.vuna:43:15" dt_at_exn))))

# 45 "Base/Data/Nat.vuna"
let v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Nat = (B_dClass_dHashable.C_Hashable_Hashable ((fun n -> (Core.v_toInt n))))

# 48 "Base/Data/Nat.vuna"
let v_Semigroup_u21c0490139bd4559_uCore_x36_46_x36_Nat = (B_dClass_dMonoid.C_Semigroup_Semigroup (Core.v_plus))

# 51 "Base/Data/Nat.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uCore_x36_46_x36_Nat = (B_dClass_dMonoid.C_Monoid_Monoid (0))

# 54 "Base/Data/Nat.vuna"
let v_Convert_u64292812f7b3db83_uCore_x36_46_x36_Nat_uCore_x36_46_x36_Int = (B_dClass_dConvert.C_Convert_Convert (Core.v_toInt))

# 15 "Base/Data/Nat.vuna"
let v_fromIntClamp = bi_natFromInt

# 19 "Base/Data/Nat.vuna"
let v_fromIntMaybe = (fun (n : int) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((v_fromIntClamp n)))))

# 57 "Base/Data/Nat.vuna"
let v_ConvertMaybe_u102508585032d032_uCore_x36_46_x36_Int_uCore_x36_46_x36_Nat = (B_dClass_dConvert.C_ConvertMaybe_ConvertMaybe (v_fromIntMaybe))

# 23 "Base/Data/Nat.vuna"
let v_pred = (fun (n : int) -> ((Core.v_minus n) 1))

# 27 "Base/Data/Nat.vuna"
let v_isZero = (fun (n : int) -> ((Core.v_toInt n) = 0))
