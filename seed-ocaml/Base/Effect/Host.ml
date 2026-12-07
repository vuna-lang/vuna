open Vuna_runtime
# 22 "Base/Effect/Host.vuna"
let v_runHost = (fun e -> (Core.v_runEff e))

# 29 "Base/Effect/Host.vuna"
let v_hostSync = (fun e -> (Core.v_raise (Core.v_dropEffHead e)))

# 29 "Base/Effect/Host.vuna"
let v_hostSync_u_udirect = (fun e _u_ueffTok -> ((Core.v_raise_u_udirect (Core.v_dropEffHead e)) _u_ueffTok))
