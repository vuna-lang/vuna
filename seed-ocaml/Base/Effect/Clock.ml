open Vuna_runtime
type t_ClockOp = C_ClockOp_Now | C_ClockOp_SleepMicros of (int)

# 19 "Base/Effect/Clock.vuna"
let v_clockNow = (fun (n : string) -> (((((B_dEffect_dCore.v_sendCoreId "clock") n) 363073373) (dtp_effectId n)) C_ClockOp_Now))

# 19 "Base/Effect/Clock.vuna"
let v_clockNow_u_udirect = (fun (n : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "clock") n) 363073373) (dtp_effectId n)) C_ClockOp_Now)) _u_ueffTok))

# 23 "Base/Effect/Clock.vuna"
let v_clockSleepMicros = (fun (n : string) (us : int) -> (((((B_dEffect_dCore.v_sendCoreId "clock") n) 363073373) (dtp_effectId n)) (C_ClockOp_SleepMicros (us))))

# 23 "Base/Effect/Clock.vuna"
let v_clockSleepMicros_u_udirect = (fun (n : string) (us : int) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "clock") n) 363073373) (dtp_effectId n)) (C_ClockOp_SleepMicros (us)))) _u_ueffTok))

# 27 "Base/Effect/Clock.vuna"
let v_handleClock = (fun (n : string) ret opH comp -> (((((((B_dEffect_dCore.v_handleCoreId "clock") n) 363073373) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 27 "Base/Effect/Clock.vuna"
let v_handleClock_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreId "clock") n) 363073373) (dtp_effectId n)) ret) (Obj.magic opH)) comp)) _u_ueffTok))

# 35 "Base/Effect/Clock.vuna"
let v_clockOpHIOHost = (fun (dtb_u_u20 : t_ClockOp) dtb_u_u21 -> (match dtb_u_u20 with
  | C_ClockOp_Now -> (Obj.repr ((fun (dtb_u_u26 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u27 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_timeUs ())))) in (let dtb_u_u29 = (dtb_u_u27 dtb_u_u26) in ((Obj.magic ((Obj.magic dtb_u_u21) dtb_u_u29)) dtb_u_u26))))))
  | C_ClockOp_SleepMicros (dtb_u_u30) -> (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u36 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_sleep dtio_0)) dtb_u_u30)) in (let dtb_u_u38 = (dtb_u_u36 dtb_u_u35) in ((Obj.magic ((Obj.magic dtb_u_u21) 0)) dtb_u_u35))))))
  | _ -> failwith "DT: impossible branch"
))

# 35 "Base/Effect/Clock.vuna"
let v_clockOpHIOHost_u_udirect = (fun (op : t_ClockOp) k _u_ueffTok -> (match op with
  | C_ClockOp_Now -> (let dtb_u_u27 = Obj.obj ((Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_timeUs ())))) in (let dtb_u_u29 = (dtb_u_u27 _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u29)) _u_ueffTok)))
  | C_ClockOp_SleepMicros (dtb_u_u30) -> (let dtb_u_u36 = Obj.obj (((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_sleep dtio_0)) dtb_u_u30)) in (let dtb_u_u38 = (dtb_u_u36 _u_ueffTok) in ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))

# 48 "Base/Effect/Clock.vuna"
let v_handleClockHostHost = (fun (dtb_u_u41 : string) dtb_u_u42 -> (((((((B_dEffect_dCore.v_handleCoreAtId "clock") dtb_u_u41) 363073373) (dtp_effectId dtb_u_u41)) (fun dtb_u_u43 -> (let dtb_u_u45 = (Obj.magic dtb_u_u43) in (Obj.repr ((fun (dtb_u_u46 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u45)))))) v_clockOpHIOHost) dtb_u_u42))

# 48 "Base/Effect/Clock.vuna"
let v_handleClockHostHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreAtId "clock") n) 363073373) (dtp_effectId n)) (fun dtb_u_u43 -> (let dtb_u_u45 = (Obj.magic dtb_u_u43) in (Obj.repr ((fun (dtb_u_u46 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u45)))))) v_clockOpHIOHost) comp)) _u_ueffTok))

# 53 "Base/Effect/Clock.vuna"
let v_runClockHost = (fun comp -> (B_dEffect_dCore.v_joinEff ((v_handleClockHostHost "default") comp)))

# 53 "Base/Effect/Clock.vuna"
let v_runClockHost_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_joinEff ((v_handleClockHostHost "default") comp))) _u_ueffTok))

# 58 "Base/Effect/Clock.vuna"
let v_runClockIn = (fun dtb_u_u52 -> (Obj.repr ((fun (dtb_u_u57 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u60 = (((v_handleClockHostHost_u_udirect "default") dtb_u_u52) dtb_u_u57) in ((Obj.magic (B_dEffect_dHost.v_hostSync dtb_u_u60)) dtb_u_u57))))))

# 58 "Base/Effect/Clock.vuna"
let v_runClockIn_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u60 = (((v_handleClockHostHost_u_udirect "default") comp) _u_ueffTok) in ((Obj.magic (B_dEffect_dHost.v_hostSync dtb_u_u60)) _u_ueffTok)))

# 64 "Base/Effect/Clock.vuna"
let v_runClockEff = (fun comp -> (B_dEffect_dHost.v_hostSync (v_runClockHost comp)))

# 64 "Base/Effect/Clock.vuna"
let v_runClockEff_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic (B_dEffect_dHost.v_hostSync (v_runClockHost comp))) _u_ueffTok))
