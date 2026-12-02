open Vuna_runtime
type t_EnvOp = C_EnvOp_GetEnv of (string) | C_EnvOp_GetCwd | C_EnvOp_ExecPath | C_EnvOp_RealPath of (string)

# 29 "Base/Effect/Env.vuna"
let v_envGetEnv = (fun (n : string) (k : string) -> (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) (C_EnvOp_GetEnv (k))))

# 29 "Base/Effect/Env.vuna"
let v_envGetEnv_u_udirect = (fun (n : string) (k : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) (C_EnvOp_GetEnv (k)))) _u_ueffTok))

# 34 "Base/Effect/Env.vuna"
let v_envGetEnvNonEmpty = (fun (dtb_u_u5 : string) (dtb_u_u8 : string) -> (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u16 = (((v_envGetEnv_u_udirect dtb_u_u5) dtb_u_u8) dtb_u_u13) in (let dtb_u_u18 = (if (dtb_u_u16 = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u16))) in dtb_u_u18))))))

# 34 "Base/Effect/Env.vuna"
let v_envGetEnvNonEmpty_u_udirect = (fun (n : string) (k : string) _u_ueffTok -> (let dtb_u_u16 = (((v_envGetEnv_u_udirect n) k) _u_ueffTok) in (let dtb_u_u18 = (if (dtb_u_u16 = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u16))) in dtb_u_u18)))

# 41 "Base/Effect/Env.vuna"
let v_envGetCwd = (fun (n : string) -> (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) C_EnvOp_GetCwd))

# 41 "Base/Effect/Env.vuna"
let v_envGetCwd_u_udirect = (fun (n : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) C_EnvOp_GetCwd)) _u_ueffTok))

# 45 "Base/Effect/Env.vuna"
let v_envExecPath = (fun (n : string) -> (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) C_EnvOp_ExecPath))

# 45 "Base/Effect/Env.vuna"
let v_envExecPath_u_udirect = (fun (n : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) C_EnvOp_ExecPath)) _u_ueffTok))

# 50 "Base/Effect/Env.vuna"
let v_envRealPath = (fun (n : string) (path : string) -> (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) (C_EnvOp_RealPath (path))))

# 50 "Base/Effect/Env.vuna"
let v_envRealPath_u_udirect = (fun (n : string) (path : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "env") n) 948865972) (dtp_effectId n)) (C_EnvOp_RealPath (path)))) _u_ueffTok))

# 54 "Base/Effect/Env.vuna"
let v_handleEnv = (fun (n : string) ret opH comp -> (((((((B_dEffect_dCore.v_handleCoreId "env") n) 948865972) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 54 "Base/Effect/Env.vuna"
let v_handleEnv_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreId "env") n) 948865972) (dtp_effectId n)) ret) (Obj.magic opH)) comp)) _u_ueffTok))

# 61 "Base/Effect/Env.vuna"
let v_envOpHIOHost = (fun (dtb_u_u42 : t_EnvOp) dtb_u_u43 -> (match dtb_u_u42 with
  | C_EnvOp_GetEnv (dtb_u_u44) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u50 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_getenv dtio_0)) dtb_u_u44)) in (let dtb_u_u52 = (dtb_u_u50 dtb_u_u49) in ((Obj.magic ((Obj.magic dtb_u_u43) dtb_u_u52)) dtb_u_u49))))))
  | C_EnvOp_GetCwd -> (Obj.repr ((fun (dtb_u_u57 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u58 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_getcwd ())))) in (let dtb_u_u60 = (dtb_u_u58 dtb_u_u57) in ((Obj.magic ((Obj.magic dtb_u_u43) dtb_u_u60)) dtb_u_u57))))))
  | C_EnvOp_ExecPath -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u66 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_execPath ())))) in (let dtb_u_u68 = (dtb_u_u66 dtb_u_u65) in ((Obj.magic ((Obj.magic dtb_u_u43) dtb_u_u68)) dtb_u_u65))))))
  | C_EnvOp_RealPath (dtb_u_u69) -> (Obj.repr ((fun (dtb_u_u74 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u75 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_realPath dtio_0)) dtb_u_u69)) in (let dtb_u_u77 = (dtb_u_u75 dtb_u_u74) in ((Obj.magic ((Obj.magic dtb_u_u43) dtb_u_u77)) dtb_u_u74))))))
  | _ -> failwith "DT: impossible branch"
))

# 61 "Base/Effect/Env.vuna"
let v_envOpHIOHost_u_udirect = (fun (op : t_EnvOp) k _u_ueffTok -> (match op with
  | C_EnvOp_GetEnv (dtb_u_u44) -> (let dtb_u_u50 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_getenv dtio_0)) dtb_u_u44)) in (let dtb_u_u52 = (dtb_u_u50 _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u52)) _u_ueffTok)))
  | C_EnvOp_GetCwd -> (let dtb_u_u58 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_getcwd ())))) in (let dtb_u_u60 = (dtb_u_u58 _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u60)) _u_ueffTok)))
  | C_EnvOp_ExecPath -> (let dtb_u_u66 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_execPath ())))) in (let dtb_u_u68 = (dtb_u_u66 _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u68)) _u_ueffTok)))
  | C_EnvOp_RealPath (dtb_u_u69) -> (let dtb_u_u75 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_realPath dtio_0)) dtb_u_u69)) in (let dtb_u_u77 = (dtb_u_u75 _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u77)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))

# 82 "Base/Effect/Env.vuna"
let v_handleEnvHostHost = (fun (dtb_u_u80 : string) dtb_u_u81 -> (((((((B_dEffect_dCore.v_handleCoreAtId "env") dtb_u_u80) 948865972) (dtp_effectId dtb_u_u80)) (fun dtb_u_u82 -> (let dtb_u_u84 = (Obj.magic dtb_u_u82) in (Obj.repr ((fun (dtb_u_u85 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u84)))))) v_envOpHIOHost) dtb_u_u81))

# 82 "Base/Effect/Env.vuna"
let v_handleEnvHostHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreAtId "env") n) 948865972) (dtp_effectId n)) (fun dtb_u_u82 -> (let dtb_u_u84 = (Obj.magic dtb_u_u82) in (Obj.repr ((fun (dtb_u_u85 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u84)))))) v_envOpHIOHost) comp)) _u_ueffTok))

# 86 "Base/Effect/Env.vuna"
let v_runEnvHost = (fun comp -> (B_dEffect_dCore.v_joinEff ((v_handleEnvHostHost "default") comp)))

# 86 "Base/Effect/Env.vuna"
let v_runEnvHost_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_joinEff ((v_handleEnvHostHost "default") comp))) _u_ueffTok))

# 91 "Base/Effect/Env.vuna"
let v_runEnvIn = (fun dtb_u_u91 -> (Obj.repr ((fun (dtb_u_u96 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u99 = (((v_handleEnvHostHost_u_udirect "default") dtb_u_u91) dtb_u_u96) in ((Obj.magic (B_dEffect_dHost.v_hostSync dtb_u_u99)) dtb_u_u96))))))

# 91 "Base/Effect/Env.vuna"
let v_runEnvIn_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u99 = (((v_handleEnvHostHost_u_udirect "default") comp) _u_ueffTok) in ((Obj.magic (B_dEffect_dHost.v_hostSync dtb_u_u99)) _u_ueffTok)))

# 97 "Base/Effect/Env.vuna"
let v_runEnvEff = (fun comp -> (B_dEffect_dHost.v_hostSync (v_runEnvHost comp)))

# 97 "Base/Effect/Env.vuna"
let v_runEnvEff_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic (B_dEffect_dHost.v_hostSync (v_runEnvHost comp))) _u_ueffTok))
