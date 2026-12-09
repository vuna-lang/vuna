open Vuna_runtime
# 53 "Base/Data/Vec.vuna"
let v_Functor_u1585bd5821564ec3_uCore_x36_46_x36_Vec_un = (Core.C_Functor_Functor (((Obj.magic (fun f xs -> ((B_dContainer_dArray.v_map f) xs))) : Obj.t)))

# 56 "Base/Data/Vec.vuna"
let v_Foldable_u70ed3c8bd287bf69_uCore_x36_46_x36_Vec_un = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z xs -> (((B_dContainer_dArrayCore.v_foldr f) z) xs))) : Obj.t)))

# 59 "Base/Data/Vec.vuna"
let rec v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (Core.C_Eq_Eq ((fun xs ys -> (((Core.v__x61__x61_ (B_dContainer_dArrayCore.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Array_ua _uctx0)) xs) ys)), (fun xs ys -> (if (((Core.v__x61__x61_ (v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Vec_un_ua _uctx0)) xs) ys) then false else true)))))

# 16 "Base/Data/Vec.vuna"
let v_vhead = (fun xs -> (
# 16 "Base/Data/Vec.vuna"
try ((Array.get xs) 0) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:16:12" dt_at_exn))

# 20 "Base/Data/Vec.vuna"
let v_vtail = (fun xs -> (
# 20 "Base/Data/Vec.vuna"
try ((dtp_arrayRemoveAt xs) 0) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:20:37" dt_at_exn))

# 24 "Base/Data/Vec.vuna"
let v_vlen = (fun xs -> (bi_natFromInt (Array.length xs)))

# 28 "Base/Data/Vec.vuna"
let v_get = (fun xs (i : int) -> (
# 28 "Base/Data/Vec.vuna"
try ((Array.get xs) (bi_natToInt i)) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:28:48" dt_at_exn))

# 32 "Base/Data/Vec.vuna"
let v_getMaybe = (fun xs (n : int) -> (if (n < (Array.length xs)) then (B_dData_dMaybe.C_Maybe_Just ((
# 34 "Base/Data/Vec.vuna"
try ((Array.get xs) n) with dt_at_exn -> dt_at_reraise "Base/Data/Vec.vuna:34:10" dt_at_exn))) else B_dData_dMaybe.C_Maybe_Nothing))

# 45 "Base/Data/Vec.vuna"
let v_finOfNatSucc = (fun (mc0 : int) (mc1 : int) -> (let dtnat__0 = mc0 in (if (dtnat__0 = 0) then (let dtnat__1 = mc1 in (if (dtnat__1 = 0) then 0 else (let dtb__2 = (dtnat__1 - 1) in 0))) else (let dtb__3 = (dtnat__0 - 1) in (let dtnat__4 = mc1 in (if (dtnat__4 = 0) then 0 else (let dtb__5 = (dtnat__4 - 1) in (bi_natSucc (((fun k i -> (if (i > k) then k else i)) dtb__3) dtb__5)))))))))

# 40 "Base/Data/Vec.vuna"
let v_tabulate = (fun (mc0 : int) mc1 -> (let dtnat__6 = mc0 in (if (dtnat__6 = 0) then [||] else (let dtb__7 = (dtnat__6 - 1) in ((B_dContainer_dArray.v_init (bi_natSucc dtb__7)) (fun (i : int) -> (mc1 (((fun k i -> (if (i > k) then k else i)) dtb__7) i))))))))

# 51 "Base/Data/Vec.vuna"
let v_substTemplate = (fun (template : string) (args : string Core.t_Vec) -> ((Core.dtp_substTemplate template) (Core.v_vecToList args)))
