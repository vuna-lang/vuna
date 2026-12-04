open Vuna_runtime
# 13 "Base/Data/Int.vuna"
let v_Eq_u3a1097edcb32d251_uInt = (B_dClass_dEq.C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 17 "Base/Data/Int.vuna"
let v_Ord_u771918f7a616b309_uInt = (B_dClass_dOrd.C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 24 "Base/Data/Int.vuna"
let v_Num_uf3f67c7bfedded4f_uInt = (B_dClass_dNum.C_Num_Num ((fun x y -> (x + y)), (fun x y -> (x - y)), (fun x y -> (x * y)), (fun x y -> (
# 28 "Base/Data/Int.vuna"
try (if y = 0 then failwith "division by zero" else x / y) with dt_at_exn -> dt_at_reraise "Base/Data/Int.vuna:28:15" dt_at_exn))))

# 31 "Base/Data/Int.vuna"
let v_Neg_u46603252eae12454_uInt = (B_dClass_dNeg.C_Neg_Neg ((fun x -> (0 - x))))

# 34 "Base/Data/Int.vuna"
let v_Show_u5d50346ebccee41e_uInt = (B_dClass_dShow.C_Show_Show ((fun x -> (string_of_int x))))

# 38 "Base/Data/Int.vuna"
let v_Hashable_u6a959e8f52297980_uInt = (B_dClass_dHashable.C_Hashable_Hashable ((fun n -> n)))
