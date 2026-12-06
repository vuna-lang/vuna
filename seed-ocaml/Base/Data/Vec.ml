open Vuna_runtime
type t__uVecFlatMarker = |
and 'a0 t_Vec = ('a0 array)

# 83 "@builtin/Base.Data.Vec.vuna"
let v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Vec_x36_46_x36_Vec_un = (B_dClass_dFunctor.C_Functor_Functor (((Obj.magic (fun f xs -> ((B_dContainer_dArray.v_map f) xs))) : Obj.t)))

# 86 "@builtin/Base.Data.Vec.vuna"
let v_Foldable_u70ed3c8bd287bf69_uBase_x36_46_x36_Data_x36_46_x36_Vec_x36_46_x36_Vec_un = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z xs -> (((B_dContainer_dArrayCore.v_foldr f) z) xs))) : Obj.t)))

# 89 "@builtin/Base.Data.Vec.vuna"
let rec v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Vec_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (B_dClass_dEq.C_Eq_Eq ((fun xs ys -> (((B_dClass_dEq.v__x61__x61_ (B_dContainer_dArrayCore.v_Eq_u3a1097edcb32d251_uArray_ua _uctx0)) xs) ys)), (fun xs ys -> (if (((B_dClass_dEq.v__x61__x61_ (v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Vec_x36_46_x36_Vec_un_ua _uctx0)) xs) ys) then false else true)))))

# 93 "@builtin/Base.Data.Vec.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Vec_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (B_dClass_dShow.C_Show_Show ((fun xs -> ((B_dClass_dShow.v_show (B_dContainer_dArrayCore.v_Show_u5d50346ebccee41e_uArray_ua _uctx0)) xs)))))

# 35 "@builtin/Base.Data.Vec.vuna"
let v_vhead = (fun xs -> (
# 35 "@builtin/Base.Data.Vec.vuna"
try ((Array.get xs) 0) with dt_at_exn -> dt_at_reraise "@builtin/Base.Data.Vec.vuna:35:12" dt_at_exn))

# 39 "@builtin/Base.Data.Vec.vuna"
let v_vtail = (fun xs -> (
# 39 "@builtin/Base.Data.Vec.vuna"
try ((dtp_arrayRemoveAt xs) 0) with dt_at_exn -> dt_at_reraise "@builtin/Base.Data.Vec.vuna:39:37" dt_at_exn))

# 43 "@builtin/Base.Data.Vec.vuna"
let v_vlen = (fun xs -> (bi_natFromInt (Array.length xs)))

# 47 "@builtin/Base.Data.Vec.vuna"
let v_get = (fun xs (i : int) -> (
# 47 "@builtin/Base.Data.Vec.vuna"
try ((Array.get xs) (bi_natToInt i)) with dt_at_exn -> dt_at_reraise "@builtin/Base.Data.Vec.vuna:47:12" dt_at_exn))

# 51 "@builtin/Base.Data.Vec.vuna"
let v_getMaybe = (fun xs (n : int) -> (if (n < (Array.length xs)) then (B_dData_dMaybe.C_Maybe_Just ((
# 53 "@builtin/Base.Data.Vec.vuna"
try ((Array.get xs) n) with dt_at_exn -> dt_at_reraise "@builtin/Base.Data.Vec.vuna:53:11" dt_at_exn))) else B_dData_dMaybe.C_Maybe_Nothing))

# 66 "@builtin/Base.Data.Vec.vuna"
let v_finOfNatSucc = (fun (mc0 : int) (mc1 : int) -> (let dtnat__0 = mc0 in (if (dtnat__0 = 0) then (let dtnat__1 = mc1 in (if (dtnat__1 = 0) then 0 else (let dtb__2 = (dtnat__1 - 1) in 0))) else (let dtb__3 = (dtnat__0 - 1) in (let dtnat__4 = mc1 in (if (dtnat__4 = 0) then 0 else (let dtb__5 = (dtnat__4 - 1) in (bi_natSucc (((fun k i -> (if (i > k) then k else i)) dtb__3) dtb__5)))))))))

# 59 "@builtin/Base.Data.Vec.vuna"
let v_tabulate = (fun (mc0 : int) mc1 -> (let dtnat__6 = mc0 in (if (dtnat__6 = 0) then [||] else (let dtb__7 = (dtnat__6 - 1) in ((B_dContainer_dArray.v_init (bi_natSucc dtb__7)) (fun (i : int) -> (mc1 (((fun k i -> (if (i > k) then k else i)) dtb__7) i))))))))

# 81 "@builtin/Base.Data.Vec.vuna"
let v_vecToList = (fun xs -> ((fun a -> B_dData_dList.dtp_listOf (Array.to_list a)) xs))

# 77 "@builtin/Base.Data.Vec.vuna"
let v_substTemplate = (fun (template : string) (args : string t_Vec) -> ((B_dData_dList.dtp_substTemplate template) (v_vecToList args)))
