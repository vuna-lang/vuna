open Vuna_runtime
# 22 "Base/Effect/Host.vuna"
let v_runHost = (fun e -> (Vuna_dCore.v_runEff e))

# 29 "Base/Effect/Host.vuna"
let v_hostSync = (fun e -> (B_dEffect_dCore.v_raise (B_dEffect_dCore.v_dropEffHead e)))

# 29 "Base/Effect/Host.vuna"
let v_hostSync_u_udirect = (fun e _u_ueffTok -> ((B_dEffect_dCore.v_dropEffHead_u_udirect e) _u_ueffTok))
