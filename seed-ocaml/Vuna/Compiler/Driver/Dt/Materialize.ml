open Vuna_runtime
# 14 "Vuna/Compiler/Driver/Dt/Materialize.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__0) <> mc0) then (((Vuna_dCore.v__x61__x61_ B_dClass_dEq.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__0)) mc2)) false) else false) then (Vuna_dCore.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__0), (((v_missingDepModules mc0) dtb__1) mc2))) else (((v_missingDepModules mc0) dtb__1) mc2))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Compiler/Driver/Dt/Materialize.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState Vuna_dCore.t_List) (mods : Loader_dModules.t_Module Vuna_dCore.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 28 "Vuna/Compiler/Driver/Dt/Materialize.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl Vuna_dCore.t_List, Loader_dModules.t_Module Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 35 "Vuna/Compiler/Driver/Dt/Materialize.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl Vuna_dCore.t_List, Loader_dModules.t_Module Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 42 "Vuna/Compiler/Driver/Dt/Materialize.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe Vuna_dCore.C_List_Nil) mm))
