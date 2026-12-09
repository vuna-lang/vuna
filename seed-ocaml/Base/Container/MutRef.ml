open Vuna_runtime
type 'a0 t_MutRef = ('a0 ref)
and 'a0 t_Scoped = ('a0 ref)

# 22 "Base/Container/MutRef.vuna"
let v_cell = (fun mc0 -> (let dtb__0 = mc0 in dtb__0))

# 26 "Base/Container/MutRef.vuna"
let v_new = (fun dtb_u_u7 -> (let dtb_u_u9 = ((fun x -> ref x) dtb_u_u7) in (Obj.repr ((fun dtb_u_u10 -> dtb_u_u9)))))

# 26 "Base/Container/MutRef.vuna"
let v_new_u_udirect = (fun x _u_ueffTok -> (let dtb_u_u9 = ((fun x -> ref x) x) in dtb_u_u9))

# 30 "Base/Container/MutRef.vuna"
let v_read = (fun dtb_u_u14 -> (Core.v_raise ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun r -> !r) dtio_0)) (v_cell dtb_u_u14))))

# 30 "Base/Container/MutRef.vuna"
let v_read_u_udirect = (fun m _u_ueffTok -> ((fun r -> !r) (v_cell m)))

# 34 "Base/Container/MutRef.vuna"
let v_write = (fun dtb_u_u18 dtb_u_u19 -> (Obj.repr ((fun dtb_u_u24 -> (let dtb_u_u27 = (((fun r v -> r := v; 0) (v_cell dtb_u_u18)) dtb_u_u19) in (let dtb_u_u29 = Core.C_Unit_MkUnit in dtb_u_u29))))))

# 34 "Base/Container/MutRef.vuna"
let v_write_u_udirect = (fun m v _u_ueffTok -> (let dtb_u_u27 = (((fun r v -> r := v; 0) (v_cell m)) v) in (let dtb_u_u29 = Core.C_Unit_MkUnit in dtb_u_u29)))

# 41 "Base/Container/MutRef.vuna"
let v_modify = (fun dtb_u_u34 dtb_u_u35 -> (Obj.repr ((fun dtb_u_u40 -> (let dtb_u_u43 = ((v_read_u_udirect dtb_u_u34) dtb_u_u40) in (((v_write_u_udirect dtb_u_u34) (dtb_u_u35 dtb_u_u43)) dtb_u_u40))))))

# 41 "Base/Container/MutRef.vuna"
let v_modify_u_udirect = (fun m f _u_ueffTok -> (let dtb_u_u43 = ((v_read_u_udirect m) _u_ueffTok) in (((v_write_u_udirect m) (f dtb_u_u43)) _u_ueffTok)))

# 48 "Base/Container/MutRef.vuna"
let v_withMutRef = (fun init body -> (Core.v_dropEffHead (body ((fun x -> ref x) init))))

# 48 "Base/Container/MutRef.vuna"
let v_withMutRef_u_udirect = (fun init body _u_ueffTok -> ((Core.v_dropEffHead_u_udirect (body ((fun x -> ref x) init))) _u_ueffTok))

# 52 "Base/Container/MutRef.vuna"
let v_withMutRefPure = (fun init body -> (Core.v_runPure ((v_withMutRef init) body)))

# 64 "Base/Container/MutRef.vuna"
let v_newScoped = (fun (_u : B_dContainer_dScope.t_Scope) init -> ((fun x -> ref x) init))

# 60 "Base/Container/MutRef.vuna"
let v_withScoped = (fun init body -> (B_dContainer_dScope.v_withScope (fun (s : B_dContainer_dScope.t_Scope) -> (body ((v_newScoped s) init)))))

# 68 "Base/Container/MutRef.vuna"
let v_readScoped = (fun dtb_u_u66 -> (let dtb_u_u67 = dtb_u_u66 in (B_dContainer_dScope.C_ScopedRead_MkScopedRead (dtb_u_u67, (Core.v_runPure ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun r -> !r) dtio_0)) dtb_u_u67))))))

# 74 "Base/Container/MutRef.vuna"
let v_writeScoped = (fun dtb_u_u70 dtb_u_u71 -> (let dtb_u_u72 = dtb_u_u70 in (let dtb_u_u73 = (Core.v_runPure (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> (fun r v -> r := v; 0) dtio_0 dtio_1)) dtb_u_u72) dtb_u_u71)) in dtb_u_u72)))

# 83 "Base/Container/MutRef.vuna"
let v_modifyScoped = (fun h f -> (match (v_readScoped h) with
  | B_dContainer_dScope.C_ScopedRead_MkScopedRead (dtb__7, dtb__8) -> ((v_writeScoped dtb__7) (f dtb__8))
  | _ -> failwith "DT: impossible branch"
))

# 89 "Base/Container/MutRef.vuna"
let v_releaseScoped = (fun mc0 -> (let dtb__9 = mc0 in Core.C_Unit_MkUnit))
