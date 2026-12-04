open Vuna_runtime
# 8 "Vuna/Compiler/Frontend/Budget.vuna"
let v_linearFuel = (fun (perItem : int) (items : int) (slack : int) -> ((perItem * items) + slack))
