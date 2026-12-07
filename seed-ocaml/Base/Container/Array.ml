open Vuna_runtime
# 54 "Base/Container/Array.vuna"
let v_Foldable_u70ed3c8bd287bf69_uVuna_x36_46_x36_Core_x36_46_x36_Array = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z a -> (((B_dContainer_dArrayCore.v_foldr f) z) a))) : Obj.t)))

# 21 "Base/Container/Array.vuna"
let v_fromDynArray = (fun m -> (dtp_dynToArray (B_dContainer_dMutDynArray.v_raw m)))

# 29 "Base/Container/Array.vuna"
let rec v_mapFrom = (fun dtb_u_u10 dtb_u_u11 dtb_u_u12 (dtb_u_u13 : int) (dtb_u_u14 : int) -> (if (dtb_u_u14 <= 0) then (let dtb_u_u16 = (v_fromDynArray dtb_u_u12) in (Obj.repr ((fun (dtb_u_u17 : Vuna_dCore.t_EffUnit) -> dtb_u_u16)))) else (Obj.repr ((fun (dtb_u_u22 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u25 = (((B_dContainer_dMutDynArray.v_push_u_udirect dtb_u_u12) (dtb_u_u10 (
# 34 "Base/Container/Array.vuna"
try ((Array.get dtb_u_u11) dtb_u_u13) with dt_at_exn -> dt_at_reraise "Base/Container/Array.vuna:34:37" dt_at_exn))) dtb_u_u22) in ((((((v_mapFrom_u_udirect dtb_u_u10) dtb_u_u11) dtb_u_u12) (dtb_u_u13 + 1)) (dtb_u_u14 - 1)) dtb_u_u22)))))))
# 29 "Base/Container/Array.vuna"
and v_mapFrom_u_udirect = (fun f a out (i : int) (k : int) _u_ueffTok -> (if (k <= 0) then (let dtb_u_u16 = (v_fromDynArray out) in dtb_u_u16) else (let dtb_u_u25 = (((B_dContainer_dMutDynArray.v_push_u_udirect out) (f (
# 34 "Base/Container/Array.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/Array.vuna:34:37" dt_at_exn))) _u_ueffTok) in ((((((v_mapFrom_u_udirect f) a) out) (i + 1)) (k - 1)) _u_ueffTok))))

# 25 "Base/Container/Array.vuna"
let v_map = (fun f a -> (B_dContainer_dMutDynArray.v_withMutDynArrayPure (fun out -> (((((v_mapFrom f) a) out) 0) (Array.length a)))))

# 51 "Base/Container/Array.vuna"
let v_Functor_u455773e5ead4bacc_uVuna_x36_46_x36_Core_x36_46_x36_Array = (Vuna_dCore.C_Functor_Functor (((Obj.magic (fun f a -> ((v_map f) a))) : Obj.t)))

# 43 "Base/Container/Array.vuna"
let rec v_initFrom = (fun dtb_u_u36 dtb_u_u37 (dtb_u_u38 : int) (dtb_u_u39 : int) -> (if (dtb_u_u39 <= 0) then (let dtb_u_u41 = (v_fromDynArray dtb_u_u37) in (Obj.repr ((fun (dtb_u_u42 : Vuna_dCore.t_EffUnit) -> dtb_u_u41)))) else (Obj.repr ((fun (dtb_u_u47 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u50 = (((B_dContainer_dMutDynArray.v_push_u_udirect dtb_u_u37) (dtb_u_u36 (bi_natFromInt dtb_u_u38))) dtb_u_u47) in (((((v_initFrom_u_udirect dtb_u_u36) dtb_u_u37) (dtb_u_u38 + 1)) (dtb_u_u39 - 1)) dtb_u_u47)))))))
# 43 "Base/Container/Array.vuna"
and v_initFrom_u_udirect = (fun f out (i : int) (k : int) _u_ueffTok -> (if (k <= 0) then (let dtb_u_u41 = (v_fromDynArray out) in dtb_u_u41) else (let dtb_u_u50 = (((B_dContainer_dMutDynArray.v_push_u_udirect out) (f (bi_natFromInt i))) _u_ueffTok) in (((((v_initFrom_u_udirect f) out) (i + 1)) (k - 1)) _u_ueffTok))))

# 39 "Base/Container/Array.vuna"
let v_init = (fun (n : int) f -> (B_dContainer_dMutDynArray.v_withMutDynArrayPure (fun out -> ((((v_initFrom f) out) 0) n))))
