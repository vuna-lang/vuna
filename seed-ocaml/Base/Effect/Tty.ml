open Vuna_runtime
type t_TtyOp = C_TtyOp_IsTty

# 22 "Base/Effect/Tty.vuna"
let v_ttyIsTty = (fun (n : string) -> (((((Vuna_dCore.v_sendCoreId "tty") n) 808136164) (dtp_effectId n)) C_TtyOp_IsTty))

# 22 "Base/Effect/Tty.vuna"
let v_ttyIsTty_u_udirect = (fun (n : string) _u_ueffTok -> ((((((Vuna_dCore.v_sendCoreId_u_udirect "tty") n) 808136164) (dtp_effectId n)) C_TtyOp_IsTty) _u_ueffTok))

# 26 "Base/Effect/Tty.vuna"
let v_handleTty = (fun (n : string) ret opH comp -> (((((((Vuna_dCore.v_handleCoreId "tty") n) 808136164) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 26 "Base/Effect/Tty.vuna"
let v_handleTty_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreId_u_udirect "tty") n) 808136164) (dtp_effectId n)) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 33 "Base/Effect/Tty.vuna"
let v_ttyOpHIOHost = (fun (dtb_u_u16 : t_TtyOp) dtb_u_u17 -> (match dtb_u_u16 with
  | C_TtyOp_IsTty -> (Obj.repr ((fun (dtb_u_u22 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u25 = (dtp_isTty ()) in ((Obj.magic ((Obj.magic dtb_u_u17) dtb_u_u25)) dtb_u_u22)))))
  | _ -> failwith "DT: impossible branch"
))

# 33 "Base/Effect/Tty.vuna"
let v_ttyOpHIOHost_u_udirect = (fun (op : t_TtyOp) k _u_ueffTok -> (match op with
  | C_TtyOp_IsTty -> (let dtb_u_u25 = (dtp_isTty ()) in ((Obj.magic ((Obj.magic k) dtb_u_u25)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))

# 42 "Base/Effect/Tty.vuna"
let v_handleTtyHostHost = (fun (dtb_u_u28 : string) dtb_u_u29 -> (((((((Vuna_dCore.v_handleCoreAtId "tty") dtb_u_u28) 808136164) (dtp_effectId dtb_u_u28)) (fun dtb_u_u30 -> (let dtb_u_u32 = (Obj.magic dtb_u_u30) in (Obj.repr ((fun (dtb_u_u33 : Vuna_dCore.t_EffUnit) -> dtb_u_u32)))))) v_ttyOpHIOHost) dtb_u_u29))

# 42 "Base/Effect/Tty.vuna"
let v_handleTtyHostHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreAtId_u_udirect "tty") n) 808136164) (dtp_effectId n)) (fun dtb_u_u30 -> (let dtb_u_u32 = (Obj.magic dtb_u_u30) in (Obj.repr ((fun (dtb_u_u33 : Vuna_dCore.t_EffUnit) -> dtb_u_u32)))))) v_ttyOpHIOHost) comp) _u_ueffTok))

# 46 "Base/Effect/Tty.vuna"
let v_runTtyHost = (fun comp -> (B_dEffect_dCore.v_joinEff ((v_handleTtyHostHost "default") comp)))

# 46 "Base/Effect/Tty.vuna"
let v_runTtyHost_u_udirect = (fun comp _u_ueffTok -> ((B_dEffect_dCore.v_joinEff_u_udirect ((v_handleTtyHostHost "default") comp)) _u_ueffTok))

# 50 "Base/Effect/Tty.vuna"
let v_runTtyEff = (fun comp -> (B_dEffect_dHost.v_hostSync (v_runTtyHost comp)))

# 50 "Base/Effect/Tty.vuna"
let v_runTtyEff_u_udirect = (fun comp _u_ueffTok -> ((B_dEffect_dHost.v_hostSync_u_udirect (v_runTtyHost comp)) _u_ueffTok))
