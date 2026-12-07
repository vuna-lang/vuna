open Vuna_runtime
# 10 "Vunac/Frontend/Budget.vuna"
let v_linearFuel = (fun (perItem : int) (items : int) (slack : int) -> ((perItem * items) + slack))
