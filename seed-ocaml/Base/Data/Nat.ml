open Vuna_runtime
# 66 "@builtin/Base.Data.Nat.vuna"
let v_Num_uf3f67c7bfedded4f_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dNum.C_Num_Num ((fun x y -> (bi_natAdd x y)), (fun x y -> (bi_natSub x y)), (fun x y -> (bi_natMul x y)), (fun x y -> (
# 70 "@builtin/Base.Data.Nat.vuna"
try (bi_natDiv x y) with dt_at_exn -> dt_at_reraise "@builtin/Base.Data.Nat.vuna:70:15" dt_at_exn))))

# 81 "@builtin/Base.Data.Nat.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dMonoid.C_Monoid_Monoid (0))

# 25 "@builtin/Base.Data.Nat.vuna"
let v_plus = bi_natAdd

# 78 "@builtin/Base.Data.Nat.vuna"
let v_Semigroup_u21c0490139bd4559_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dMonoid.C_Semigroup_Semigroup (v_plus))

# 29 "@builtin/Base.Data.Nat.vuna"
let v_minus = bi_natSub

# 33 "@builtin/Base.Data.Nat.vuna"
let v_mult = bi_natMul

# 37 "@builtin/Base.Data.Nat.vuna"
let v_toInt = bi_natToInt

# 55 "@builtin/Base.Data.Nat.vuna"
let v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dEq.C_Eq_Eq ((fun x y -> ((v_toInt x) = (v_toInt y))), (fun x y -> ((v_toInt x) <> (v_toInt y)))))

# 59 "@builtin/Base.Data.Nat.vuna"
let v_Ord_u771918f7a616b309_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dOrd.C_Ord_Ord ((fun x y -> ((v_toInt x) < (v_toInt y))), (fun x y -> ((v_toInt x) <= (v_toInt y))), (fun x y -> ((v_toInt x) > (v_toInt y))), (fun x y -> ((v_toInt x) >= (v_toInt y)))))

# 72 "@builtin/Base.Data.Nat.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dShow.C_Show_Show ((fun n -> (string_of_int (v_toInt n)))))

# 75 "@builtin/Base.Data.Nat.vuna"
let v_Hashable_u6a959e8f52297980_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dHashable.C_Hashable_Hashable ((fun n -> (v_toInt n))))

# 85 "@builtin/Base.Data.Nat.vuna"
let v_Convert_u64292812f7b3db83_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat_uInt = (B_dClass_dConvert.C_Convert_Convert (v_toInt))

# 41 "@builtin/Base.Data.Nat.vuna"
let v_fromIntClamp = bi_natFromInt

# 45 "@builtin/Base.Data.Nat.vuna"
let v_fromIntMaybe = (fun (n : int) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((v_fromIntClamp n)))))

# 88 "@builtin/Base.Data.Nat.vuna"
let v_ConvertMaybe_u102508585032d032_uInt_uBase_x36_46_x36_Data_x36_46_x36_Nat_x36_46_x36_Nat = (B_dClass_dConvert.C_ConvertMaybe_ConvertMaybe (v_fromIntMaybe))

# 49 "@builtin/Base.Data.Nat.vuna"
let v_pred = (fun (n : int) -> ((v_minus n) 1))

# 53 "@builtin/Base.Data.Nat.vuna"
let v_isZero = (fun (n : int) -> ((v_toInt n) = 0))
