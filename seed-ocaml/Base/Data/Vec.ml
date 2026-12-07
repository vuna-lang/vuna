open Vuna_runtime
# 45 "Base/Data/Vec.vuna"
let v_Functor_u455773e5ead4bacc_uVuna_x36_46_x36_Core_x36_46_x36_Vec_un = (Vuna_dCore.C_Functor_Functor (((Obj.magic (fun f xs -> ((fun x -> x) ((B_dContainer_dArray.v_map f) ((fun x -> x) xs))))) : Obj.t)))

# 48 "Base/Data/Vec.vuna"
let v_Foldable_u70ed3c8bd287bf69_uVuna_x36_46_x36_Core_x36_46_x36_Vec_un = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z xs -> (((B_dContainer_dArrayCore.v_foldr f) z) ((fun x -> x) xs)))) : Obj.t)))

# 51 "Base/Data/Vec.vuna"
let rec v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (Vuna_dCore.C_Eq_Eq ((fun xs ys -> (((Vuna_dCore.v__x61__x61_ (B_dContainer_dArrayCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Array_ua _uctx0)) ((fun x -> x) xs)) ((fun x -> x) ys))), (fun xs ys -> (if (((Vuna_dCore.v__x61__x61_ (v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Vec_un_ua _uctx0)) xs) ys) then false else true)))))

# 15 "Base/Data/Vec.vuna"
let v_vhead = (fun xs -> (
# 15 "Base/Data/Vec.vuna"
try ((Array.get ((fun x -> x) xs)) 0) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:15:12" dt_at_exn))

# 18 "Base/Data/Vec.vuna"
let v_vtail = (fun xs -> ((fun x -> x) (
# 18 "Base/Data/Vec.vuna"
try ((dtp_arrayRemoveAt ((fun x -> x) xs)) 0) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:18:37" dt_at_exn)))

# 21 "Base/Data/Vec.vuna"
let v_vlen = (fun xs -> (bi_natFromInt (Array.length ((fun x -> x) xs))))

# 24 "Base/Data/Vec.vuna"
let v_get = (fun xs (i : int) -> (
# 24 "Base/Data/Vec.vuna"
try ((Array.get ((fun x -> x) xs)) (bi_natToInt i)) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:24:12" dt_at_exn))

# 27 "Base/Data/Vec.vuna"
let v_getMaybe = (fun xs (n : int) -> (if (n < (Array.length ((fun x -> x) xs))) then (B_dData_dMaybe.C_Maybe_Just ((
# 29 "Base/Data/Vec.vuna"
try ((Array.get ((fun x -> x) xs)) n) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:29:11" dt_at_exn))) else B_dData_dMaybe.C_Maybe_Nothing))

# 38 "Base/Data/Vec.vuna"
let v_finOfNatSucc = (fun (mc0 : int) (mc1 : int) -> (let dtnat__0 = mc0 in (if (dtnat__0 = 0) then (let dtnat__1 = mc1 in (if (dtnat__1 = 0) then 0 else (let dtb__2 = (dtnat__1 - 1) in 0))) else (let dtb__3 = (dtnat__0 - 1) in (let dtnat__4 = mc1 in (if (dtnat__4 = 0) then 0 else (let dtb__5 = (dtnat__4 - 1) in (bi_natSucc (((fun k i -> (if (i > k) then k else i)) dtb__3) dtb__5)))))))))

# 34 "Base/Data/Vec.vuna"
let v_tabulate = (fun (mc0 : int) mc1 -> (let dtnat__6 = mc0 in (if (dtnat__6 = 0) then Vuna_dCore.C_Vec_Nil else (let dtb__7 = (dtnat__6 - 1) in ((fun x -> x) ((B_dContainer_dArray.v_init (bi_natSucc dtb__7)) (fun (i : int) -> (mc1 (((fun k i -> (if (i > k) then k else i)) dtb__7) i)))))))))

# 43 "Base/Data/Vec.vuna"
let v_substTemplate = (fun (template : string) (args : string Vuna_dCore.t_Vec) -> ((Vuna_dCore.dtp_substTemplate template) (Vuna_dCore.v_vecToList args)))
