open Vuna_runtime
# 17 "Vunac/Driver/BuiltinState.vuna"
let v_builtinIfaceNames = (Core.C_List__x58__x58_ ("Core", Core.C_List_Nil))

# 21 "Vunac/Driver/BuiltinState.vuna"
let v_builtinIfaces = (match (Driver_dIface.v_decModuleStateComplete Builtin_dCoreState.v_coreStatePayload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (Core.C_List__x58__x58_ (dtb__0, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)

# 28 "Vunac/Driver/BuiltinState.vuna"
let v_builtinIfaceDigest = Builtin_dCoreState.v_coreStateSrcDigest

# 32 "Vunac/Driver/BuiltinState.vuna"
let v_packageOwnsBuiltin = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((B_dData_dList.v_memName "Core") dtb__2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Driver/BuiltinState.vuna"
let v_builtinIfacesFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (if (v_packageOwnsBuiltin ctx) then Core.C_List_Nil else v_builtinIfaces))

# 46 "Vunac/Driver/BuiltinState.vuna"
let v_builtinModulesFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (Driver_dDt_dElabStart.v_modulesOfIfaces (v_builtinIfacesFor ctx)))

# 71 "Vunac/Driver/BuiltinState.vuna"
let v_isBuiltinName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_builtinIfaceNames))

# 51 "Vunac/Driver/BuiltinState.vuna"
let v_withBuiltinIfaces = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (ifaces : Driver_dIface.t_ModuleState Core.t_List) -> (if (v_packageOwnsBuiltin ctx) then ifaces else (let cleaned = ((B_dData_dList.v_filter (fun (st : Driver_dIface.t_ModuleState) -> (Core.v_not (v_isBuiltinName (Driver_dIface.v_msNameOf st))))) ifaces) in ((B_dData_dList.v_append v_builtinIfaces) cleaned))))

# 61 "Vunac/Driver/BuiltinState.vuna"
let v_withBuiltinModules = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (preloaded : Loader_dModules.t_Module Core.t_List) -> (if (v_packageOwnsBuiltin ctx) then preloaded else (let cleaned = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not (v_isBuiltinName (Loader_dModules.v_moduleNameOf m))))) preloaded) in ((B_dData_dList.v_append (v_builtinModulesFor ctx)) cleaned))))
