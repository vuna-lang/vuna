open Vuna_runtime
# 12 "Vunac/Builtin.vuna"
let v_builtinModuleNames = (Core.C_List__x58__x58_ ("Core", Core.C_List_Nil))

# 16 "Vunac/Builtin.vuna"
let v_isBuiltinModule = (fun (name : string) -> ((B_dData_dList.v_memName name) v_builtinModuleNames))
