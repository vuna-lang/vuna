open Vuna_runtime
# 20 "Base/Container/ArrayCore.vuna"
let v_fromList = (fun xs -> ((fun xs -> Array.of_list (Vuna_dCore.dtp_ocamlOf xs)) xs))

# 24 "Base/Container/ArrayCore.vuna"
let v_toList = (fun a -> ((fun a -> Vuna_dCore.dtp_listOf (Array.to_list a)) a))

# 67 "Base/Container/ArrayCore.vuna"
let rec v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Array_ua = (fun _uctx0 -> (Vuna_dCore.C_Eq_Eq ((fun a b -> (((Vuna_dCore.v__x61__x61_ (B_dData_dList.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua _uctx0)) (v_toList a)) (v_toList b))), (fun a b -> (if (((Vuna_dCore.v__x61__x61_ (v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Array_ua _uctx0)) a) b) then false else true)))))

# 28 "Base/Container/ArrayCore.vuna"
let v_length = (fun a -> (bi_natFromInt (Array.length a)))

# 36 "Base/Container/ArrayCore.vuna"
let rec v_foldlFrom = (fun f acc a (i : int) (k : int) -> (if (k <= 0) then acc else (((((v_foldlFrom f) ((f acc) (
# 36 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:36:69" dt_at_exn))) a) (i + 1)) (k - 1))))

# 32 "Base/Container/ArrayCore.vuna"
let v_foldl = (fun f acc a -> (((((v_foldlFrom f) acc) a) 0) (Array.length a)))

# 44 "Base/Container/ArrayCore.vuna"
let rec v_foldrFrom = (fun f acc a (i : int) (k : int) -> (if (k <= 0) then acc else (((((v_foldrFrom f) ((f (
# 44 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:44:65" dt_at_exn)) acc)) a) (i - 1)) (k - 1))))

# 40 "Base/Container/ArrayCore.vuna"
let v_foldr = (fun f acc a -> (((((v_foldrFrom f) acc) a) ((Array.length a) - 1)) (Array.length a)))

# 48 "Base/Container/ArrayCore.vuna"
let v_get = (fun a (i : int) -> (
# 48 "Base/Container/ArrayCore.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:48:11" dt_at_exn))

# 52 "Base/Container/ArrayCore.vuna"
let v_set = (fun a (i : int) v -> (
# 52 "Base/Container/ArrayCore.vuna"
try (((dtp_arraySet a) i) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:52:13" dt_at_exn))

# 56 "Base/Container/ArrayCore.vuna"
let v_make = (fun (n : int) v -> (
# 56 "Base/Container/ArrayCore.vuna"
try ((Array.make n) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:56:12" dt_at_exn))

# 60 "Base/Container/ArrayCore.vuna"
let v_insertAt = (fun a (i : int) v -> (
# 60 "Base/Container/ArrayCore.vuna"
try (((dtp_arrayInsertAt a) i) v) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:60:18" dt_at_exn))

# 64 "Base/Container/ArrayCore.vuna"
let v_removeAt = (fun a (i : int) -> (
# 64 "Base/Container/ArrayCore.vuna"
try ((dtp_arrayRemoveAt a) i) with dt_at_exn -> dt_at_reraise "Base/Container/ArrayCore.vuna:64:16" dt_at_exn))
