open Vuna_runtime
type 'a0 t_MutRef = ('a0 ref)

# 20 "Base/Container/MutRef.vuna"
let v_cell = (fun mc0 -> (let dtb__0 = mc0 in dtb__0))

# 24 "Base/Container/MutRef.vuna"
let v_new = (fun dtb_u_u7 -> (let dtb_u_u9 = ((fun x -> ref x) dtb_u_u7) in (Obj.repr ((fun (dtb_u_u10 : Vuna_dCore.t_EffUnit) -> dtb_u_u9)))))

# 24 "Base/Container/MutRef.vuna"
let v_new_u_udirect = (fun x _u_ueffTok -> (let dtb_u_u9 = ((fun x -> ref x) x) in dtb_u_u9))

# 28 "Base/Container/MutRef.vuna"
let v_read = (fun dtb_u_u14 -> (B_dEffect_dCore.v_raise ((fun dtio_0 -> Obj.repr (fun (_ : Vuna_dCore.t_EffUnit) -> (fun r -> !r) dtio_0)) (v_cell dtb_u_u14))))

# 28 "Base/Container/MutRef.vuna"
let v_read_u_udirect = (fun m _u_ueffTok -> ((fun r -> !r) (v_cell m)))

# 32 "Base/Container/MutRef.vuna"
let v_write = (fun dtb_u_u18 dtb_u_u19 -> (Obj.repr ((fun (dtb_u_u24 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u27 = (((fun r v -> r := v; 0) (v_cell dtb_u_u18)) dtb_u_u19) in (let dtb_u_u29 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u29))))))

# 32 "Base/Container/MutRef.vuna"
let v_write_u_udirect = (fun m v _u_ueffTok -> (let dtb_u_u27 = (((fun r v -> r := v; 0) (v_cell m)) v) in (let dtb_u_u29 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u29)))

# 39 "Base/Container/MutRef.vuna"
let v_modify = (fun dtb_u_u34 dtb_u_u35 -> (Obj.repr ((fun (dtb_u_u40 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u43 = ((v_read_u_udirect dtb_u_u34) dtb_u_u40) in (((v_write_u_udirect dtb_u_u34) (dtb_u_u35 dtb_u_u43)) dtb_u_u40))))))

# 39 "Base/Container/MutRef.vuna"
let v_modify_u_udirect = (fun m f _u_ueffTok -> (let dtb_u_u43 = ((v_read_u_udirect m) _u_ueffTok) in (((v_write_u_udirect m) (f dtb_u_u43)) _u_ueffTok)))

# 46 "Base/Container/MutRef.vuna"
let v_withMutRef = (fun init body -> (B_dEffect_dCore.v_dropEffHead (body ((fun x -> ref x) init))))

# 46 "Base/Container/MutRef.vuna"
let v_withMutRef_u_udirect = (fun init body _u_ueffTok -> ((B_dEffect_dCore.v_dropEffHead_u_udirect (body ((fun x -> ref x) init))) _u_ueffTok))

# 50 "Base/Container/MutRef.vuna"
let v_withMutRefPure = (fun init body -> (Vuna_dCore.v_runPure ((v_withMutRef init) body)))
