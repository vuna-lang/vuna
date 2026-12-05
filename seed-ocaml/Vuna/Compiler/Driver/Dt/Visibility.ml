open Vuna_runtime
# 14 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 18 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 28 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__0)) + (v_importsEdgeCount dtb__1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 33 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__2) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__3) else (match ((Loader_dModules.v_findModule mc1) dtb__2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__2, mc2))) dtb__3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__2, mc2))) ((B_dData_dList.v_append dtb__3) (v_importsOfModuleNames dtb__4)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Driver/Dt/Visibility.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__5; Loader_dModules.f_Project_projectEntryImports = dtb__6; Loader_dModules.f_Project_projectImplicitImports = dtb__7; Loader_dModules.f_Project_projectModules = dtb__8; Loader_dModules.f_Project_projectEntryPkg = dtb__9; Loader_dModules.f_Project_projectEntryFixities = dtb__10; Loader_dModules.f_Project_projectEntryMacros = dtb__11; Loader_dModules.f_Project_projectEntryName = dtb__12; Loader_dModules.f_Project_projectEntryModule = dtb__13; Loader_dModules.f_Project_projectEntryFacts = dtb__14 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__6) dtb__7)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__8)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__8) starts)) dtb__8) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__8) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__5; Loader_dModules.f_Project_projectEntryImports = dtb__6; Loader_dModules.f_Project_projectImplicitImports = dtb__7; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__9; Loader_dModules.f_Project_projectEntryFixities = dtb__10; Loader_dModules.f_Project_projectEntryMacros = dtb__11; Loader_dModules.f_Project_projectEntryName = dtb__12; Loader_dModules.f_Project_projectEntryModule = dtb__13; Loader_dModules.f_Project_projectEntryFacts = dtb__14 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))
