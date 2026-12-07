open Vuna_runtime
# 15 "Vunac/Driver/Dt/Materialize.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__0) <> mc0) then (((Core.v__x61__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__0)) mc2)) false) else false) then (Core.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__0), (((v_missingDepModules mc0) dtb__1) mc2))) else (((v_missingDepModules mc0) dtb__1) mc2))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vunac/Driver/Dt/Materialize.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState Core.t_List) (mods : Loader_dModules.t_Module Core.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 29 "Vunac/Driver/Dt/Materialize.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl Core.t_List, Loader_dModules.t_Module Core.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState Core.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 36 "Vunac/Driver/Dt/Materialize.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl Core.t_List, Loader_dModules.t_Module Core.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState Core.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 43 "Vunac/Driver/Dt/Materialize.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe Core.C_List_Nil) mm))
