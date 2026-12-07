open Vuna_runtime
# 14 "Vuna/Compiler/Builtin.vuna"
let v_builtinModuleSources = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "Vuna.Core"; B_dData_dTuple.f_Tuple2_t2_u1 = CoreSource.v_coreSource }, Vuna_dCore.C_List_Nil))

# 18 "Vuna/Compiler/Builtin.vuna"
let v_builtinModuleNames = ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) v_builtinModuleSources)

# 22 "Vuna/Compiler/Builtin.vuna"
let v_isBuiltinModule = (fun (name : string) -> ((B_dData_dList.v_memName name) v_builtinModuleNames))

# 30 "Vuna/Compiler/Builtin.vuna"
let rec v_lookupBuiltinSource = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> (if (dtb__2 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__3)) else ((v_lookupBuiltinSource mc0) dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Builtin.vuna"
let v_builtinModuleSourceOf = (fun (name : string) -> ((v_lookupBuiltinSource name) v_builtinModuleSources))
