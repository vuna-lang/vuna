open Vuna_runtime
# 19 "Base/Container/ArrayCore.vuna"
let v_fromList = (fun xs -> ((fun xs -> Array.of_list (B_dData_dList.dtp_ocamlOf xs)) xs))

# 23 "Base/Container/ArrayCore.vuna"
let v_toList = (fun a -> ((fun a -> B_dData_dList.dtp_listOf (Array.to_list a)) a))

# 66 "Base/Container/ArrayCore.vuna"
let rec v_Eq_u3a1097edcb32d251_uArray_ua = (fun _uctx0 -> (B_dClass_dEq.C_Eq_Eq ((fun a b -> (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua _uctx0)) (v_toList a)) (v_toList b))), (fun a b -> (if (((B_dClass_dEq.v__x61__x61_ (v_Eq_u3a1097edcb32d251_uArray_ua _uctx0)) a) b) then false else true)))))

# 71 "Base/Container/ArrayCore.vuna"
let v_Show_u5d50346ebccee41e_uArray_ua = (fun _uctx0 -> (B_dClass_dShow.C_Show_Show ((fun a -> ((B_dClass_dShow.v_show (B_dData_dList.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua _uctx0)) (v_toList a))))))

# 27 "Base/Container/ArrayCore.vuna"
let v_length = (fun a -> (bi_natFromInt (Array.length a)))

# 35 "Base/Container/ArrayCore.vuna"
let rec v_foldlFrom = (fun f acc a (i : int) (k : int) -> (if (k <= 0) then acc else (((((v_foldlFrom f) ((f acc) (
# 35 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:35:69" dt_at_exn))) a) (i + 1)) (k - 1))))

# 31 "Base/Container/ArrayCore.vuna"
let v_foldl = (fun f acc a -> (((((v_foldlFrom f) acc) a) 0) (Array.length a)))

# 43 "Base/Container/ArrayCore.vuna"
let rec v_foldrFrom = (fun f acc a (i : int) (k : int) -> (if (k <= 0) then acc else (((((v_foldrFrom f) ((f (
# 43 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:43:65" dt_at_exn)) acc)) a) (i - 1)) (k - 1))))

# 39 "Base/Container/ArrayCore.vuna"
let v_foldr = (fun f acc a -> (((((v_foldrFrom f) acc) a) ((Array.length a) - 1)) (Array.length a)))

# 47 "Base/Container/ArrayCore.vuna"
let v_get = (fun a (i : int) -> (
# 47 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:47:11" dt_at_exn))

# 51 "Base/Container/ArrayCore.vuna"
let v_set = (fun a (i : int) v -> (
# 51 "Base/Container/ArrayCore.vuna"
try (((dtp_arraySet a) i) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:51:13" dt_at_exn))

# 55 "Base/Container/ArrayCore.vuna"
let v_make = (fun (n : int) v -> (
# 55 "Base/Container/ArrayCore.vuna"
try ((Array.make n) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:55:12" dt_at_exn))

# 59 "Base/Container/ArrayCore.vuna"
let v_insertAt = (fun a (i : int) v -> (
# 59 "Base/Container/ArrayCore.vuna"
try (((dtp_arrayInsertAt a) i) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:59:18" dt_at_exn))

# 63 "Base/Container/ArrayCore.vuna"
let v_removeAt = (fun a (i : int) -> (
# 63 "Base/Container/ArrayCore.vuna"
try ((dtp_arrayRemoveAt a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:63:16" dt_at_exn))
