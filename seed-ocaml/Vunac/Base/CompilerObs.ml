open Vuna_runtime
# 26 "Vunac/Base/CompilerObs.vuna"
let v_obsLevel = (fun (n : int) -> (dtp_obs_level n))

# 30 "Vunac/Base/CompilerObs.vuna"
let v_obsCounter = (fun (name : string) (v : int) -> ((dtp_obs_counter name) v))

# 34 "Vunac/Base/CompilerObs.vuna"
let v_obsMark = (fun (name : string) -> (dtp_obs_mark name))

# 38 "Vunac/Base/CompilerObs.vuna"
let v_obsSpan = (fun (name : string) (cat : string) f -> (((dtp_obs_span name) cat) f))

# 42 "Vunac/Base/CompilerObs.vuna"
let v_obsSpanEff = (fun (dtb_u_u11 : string) (dtb_u_u12 : string) dtb_u_u13 -> (Obj.repr ((fun (dtb_u_u18 : Core.t_EffUnit) -> (let dtb_u_u19 = Obj.obj ((let dtb_u_u22 = ((dtp_obs_span_begin dtb_u_u11) dtb_u_u12) in (Obj.repr ((fun (dtb_u_u23 : Core.t_EffUnit) -> dtb_u_u22))))) in (let dtb_u_u24 = (dtb_u_u19 dtb_u_u18) in (((B_dEffect_dCore.v_finally_u_udirect dtb_u_u13) (let dtb_u_u26 = (dtp_obs_span_end dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : Core.t_EffUnit) -> dtb_u_u26))))) dtb_u_u18)))))))

# 42 "Vunac/Base/CompilerObs.vuna"
let v_obsSpanEff_u_udirect = (fun (name : string) (cat : string) action _u_ueffTok -> (let dtb_u_u19 = Obj.obj ((let dtb_u_u22 = ((dtp_obs_span_begin name) cat) in (Obj.repr ((fun (dtb_u_u23 : Core.t_EffUnit) -> dtb_u_u22))))) in (let dtb_u_u24 = (dtb_u_u19 _u_ueffTok) in (((B_dEffect_dCore.v_finally_u_udirect action) (let dtb_u_u26 = (dtp_obs_span_end dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : Core.t_EffUnit) -> dtb_u_u26))))) _u_ueffTok))))

# 49 "Vunac/Base/CompilerObs.vuna"
let v_obsSampleStart = (fun (mode : string) (intervalUs : int) -> ((dtp_obs_sample_start mode) intervalUs))

# 53 "Vunac/Base/CompilerObs.vuna"
let v_obsSampleStop = (fun (n : int) -> (dtp_obs_sample_stop n))

# 61 "Vunac/Base/CompilerObs.vuna"
let v_obsCheck = (fun (name : string) f -> (((v_obsSpan name) "vuna.phase") f))

# 66 "Vunac/Base/CompilerObs.vuna"
let v_obsPure = (fun (name : string) f -> (((v_obsSpan name) "vuna.phase") f))

# 72 "Vunac/Base/CompilerObs.vuna"
let v_obsCountAt = (fun (minLevel : int) (name : string) (v : int) -> (if ((v_obsLevel 0) >= minLevel) then ((v_obsCounter name) v) else 0))

# 78 "Vunac/Base/CompilerObs.vuna"
let v_obsDefCheckAt = (fun (minLevel : int) (name : string) (def : string) f -> (if ((v_obsLevel 0) >= minLevel) then ((((dtp_obs_span_lab name) "vuna.def") def) (fun (u : int) -> (f u))) else (f 0)))

# 83 "Vunac/Base/CompilerObs.vuna"
let v_obsDefCheck = (fun (name : string) (def : string) f -> ((((v_obsDefCheckAt 2) name) def) f))

# 87 "Vunac/Base/CompilerObs.vuna"
let v_obsMarkEff = (fun (name : string) -> (Core.v_effPrim (fun (_u : Core.t_EffUnit) -> (v_obsMark name))))

# 87 "Vunac/Base/CompilerObs.vuna"
let v_obsMarkEff_u_udirect = (fun (name : string) _u_ueffTok -> ((Core.v_effPrim_u_udirect (fun (dtb_u_u52 : Core.t_EffUnit) -> (v_obsMark name))) _u_ueffTok))

# 93 "Vunac/Base/CompilerObs.vuna"
let v_obsCountEff = (fun (name : string) (v : int) -> (Core.v_effPrim (fun (_u : Core.t_EffUnit) -> ((v_obsCounter name) v))))

# 93 "Vunac/Base/CompilerObs.vuna"
let v_obsCountEff_u_udirect = (fun (name : string) (v : int) _u_ueffTok -> ((Core.v_effPrim_u_udirect (fun (dtb_u_u56 : Core.t_EffUnit) -> ((v_obsCounter name) v))) _u_ueffTok))
