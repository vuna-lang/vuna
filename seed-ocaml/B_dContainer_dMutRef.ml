open Vuna_runtime
type 'a0 t_MutRef = ('a0 ref)

# 19 "Base/Container/MutRef.vuna"
let v_cell = (fun mc0 -> (let dtb__0 = mc0 in dtb__0))

# 23 "Base/Container/MutRef.vuna"
let v_new = (fun dtb_u_u7 -> (let dtb_u_u9 = ((fun x -> ref x) dtb_u_u7) in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))))

# 23 "Base/Container/MutRef.vuna"
let v_new_u_udirect = (fun x _u_ueffTok -> (let dtb_u_u9 = ((fun x -> ref x) x) in dtb_u_u9))

# 27 "Base/Container/MutRef.vuna"
let v_read = (fun dtb_u_u14 -> (B_dEffect_dCore.v_raise ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun r -> !r) dtio_0)) (v_cell dtb_u_u14))))

# 27 "Base/Container/MutRef.vuna"
let v_read_u_udirect = (fun m _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_raise ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun r -> !r) dtio_0)) (v_cell m)))) _u_ueffTok))

# 31 "Base/Container/MutRef.vuna"
let v_write = (fun dtb_u_u18 dtb_u_u19 -> (Obj.repr ((fun (dtb_u_u24 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u27 = ((B_dEffect_dCore.v_raise_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun r v -> r := v; 0) dtio_0 dtio_1)) (v_cell dtb_u_u18)) dtb_u_u19)) dtb_u_u24) in (let dtb_u_u29 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u29))))))

# 31 "Base/Container/MutRef.vuna"
let v_write_u_udirect = (fun m v _u_ueffTok -> (let dtb_u_u27 = ((B_dEffect_dCore.v_raise_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun r v -> r := v; 0) dtio_0 dtio_1)) (v_cell m)) v)) _u_ueffTok) in (let dtb_u_u29 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u29)))

# 38 "Base/Container/MutRef.vuna"
let v_modify = (fun dtb_u_u34 dtb_u_u35 -> (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u43 = ((v_read_u_udirect dtb_u_u34) dtb_u_u40) in ((Obj.magic ((v_write dtb_u_u34) (dtb_u_u35 dtb_u_u43))) dtb_u_u40))))))

# 38 "Base/Container/MutRef.vuna"
let v_modify_u_udirect = (fun m f _u_ueffTok -> (let dtb_u_u43 = ((v_read_u_udirect m) _u_ueffTok) in ((Obj.magic ((v_write m) (f dtb_u_u43))) _u_ueffTok)))

# 45 "Base/Container/MutRef.vuna"
let v_withMutRef = (fun init body -> (B_dEffect_dCore.v_dropEffHead (body ((fun x -> ref x) init))))

# 45 "Base/Container/MutRef.vuna"
let v_withMutRef_u_udirect = (fun init body _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_dropEffHead (body ((fun x -> ref x) init)))) _u_ueffTok))

# 49 "Base/Container/MutRef.vuna"
let v_withMutRefPure = (fun init body -> (B_dEffect_dCore.v_runPure ((v_withMutRef init) body)))
