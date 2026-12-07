open Vuna_runtime
# 15 "Vunac/Builtin.vuna"
let v_builtinModuleSources = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "Core"; B_dData_dTuple.f_Tuple2_t2_u1 = CoreSource.v_coreSource }, Core.C_List_Nil))

# 19 "Vunac/Builtin.vuna"
let v_builtinModuleNames = ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) v_builtinModuleSources)

# 23 "Vunac/Builtin.vuna"
let v_isBuiltinModule = (fun (name : string) -> ((B_dData_dList.v_memName name) v_builtinModuleNames))

# 31 "Vunac/Builtin.vuna"
let rec v_lookupBuiltinSource = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> (if (dtb__2 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__3)) else ((v_lookupBuiltinSource mc0) dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vunac/Builtin.vuna"
let v_builtinModuleSourceOf = (fun (name : string) -> ((v_lookupBuiltinSource name) v_builtinModuleSources))
