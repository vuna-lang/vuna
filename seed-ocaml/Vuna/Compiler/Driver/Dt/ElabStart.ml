open Vuna_runtime
# 68 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let rec v_dedupKeepLastGo = (fun mc0 mc1 (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) mc3 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (let k = (mc0 dtb__0) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) k) mc2) then ((((v_dedupKeepLastGo mc0) dtb__1) mc2) mc3) else ((((v_dedupKeepLastGo mc0) dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) k) true) mc2)) (Vuna_dCore.C_List__x58__x58_ (dtb__0, mc3)))))
  | Vuna_dCore.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupKeepLast = (fun key xs -> ((((v_dedupKeepLastGo key) (B_dData_dList.v_reverse xs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))

# 83 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDefs = (fun (ds : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDefName) ds))

# 86 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let[@tail_mod_cons] rec v_bodyPairs = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2, dtb__3) -> (match (Elab_dTypes.v_dtDefBody dtb__2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__2); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__4 }, (v_bodyPairs dtb__3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_bodyPairs dtb__3)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDefBodies = (fun (ds : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (v_bodyPairs (v_dedupDefs ds)))

# 93 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDatas = (fun (ds : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDataName) ds))

# 96 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupInsts = (fun (ds : Elab_dTypes.t_DtInst Vuna_dCore.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtInstKey) ds))

# 99 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupClasses = (fun (ds : Elab_dTypes.t_DtClass Vuna_dCore.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtClassName) ds))

# 102 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((v_dedupKeepLast (fun (g : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic g)))) gs))

# 34 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_depStartOf = (fun (progs : Driver_dCache.t_CachedProgram Vuna_dCore.t_List) -> (let datas = (v_dedupDatas ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) progs)) in (let dataKeys = ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) datas)) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) datas)) in (let defGlobals = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (((Vuna_dCore.v__x61__x61_ B_dClass_dEq.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Bool) ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dataKeys)) false))) (v_dedupGlobals ((B_dData_dList.v_append Elab_dPrelude.v_preludeGlobals) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) progs)))) in (let globals = ((B_dData_dList.v_append defGlobals) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDataKind d) })) datas)) in (let opaqueNames = ((B_dData_dList.v_map Loader_dLoad.v_opaqueBaseName) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedOpaqueOf) progs)) in (let bodies = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) opaqueNames)))) (v_dedupDefBodies ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) progs))) in (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((Elab_dDriver.v_addDatasEc ec0) datas) in (let ec2 = ((Elab_dDriver.v_addInstsEc ec1) (v_dedupInsts ((B_dData_dList.v_concatMap Driver_dCache.v_cachedInsts) progs))) in (let ec3 = ((Elab_dDriver.v_addClassesEc ec2) (v_dedupClasses ((B_dData_dList.v_concatMap Driver_dCache.v_cachedClasses) progs))) in (let ec4 = ((Elab_dTypes.v_ecPutNext ec3) 0) in (let ec5 = ((Elab_dTypes.v_ecPutGlobalsTbl ec4) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) globals)) in (let ec6 = ((Elab_dTypes.v_ecPutDefTbl ec5) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) bodies)) in { B_dData_dTuple.f_Tuple2_t2_u0 = ec6; B_dData_dTuple.f_Tuple2_t2_u1 = globals }))))))))))))))

# 106 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_depProgramsOf = (B_dData_dList.v_map Driver_dIface.v_msCachedOf)

# 118 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_moduleOfIface = (fun (mi : Driver_dIface.t_ModuleState) -> { Loader_dModules.f_Module_moduleNameOf = (Driver_dIface.v_msNameOf mi); Loader_dModules.f_Module_modulePackageOf = (Driver_dIface.v_msPackageOf mi); Loader_dModules.f_Module_moduleImportsOf = (Driver_dIface.v_msImportsOf mi); Loader_dModules.f_Module_moduleImplicitImportsOf = (Driver_dIface.v_msImplicitImportsOf mi); Loader_dModules.f_Module_moduleDeclsOf = Vuna_dCore.C_List_Nil; Loader_dModules.f_Module_moduleExportsOf = (Driver_dIface.v_msExportsOf mi); Loader_dModules.f_Module_moduleFixitiesOf = (Driver_dIface.v_msFixitiesOf mi); Loader_dModules.f_Module_moduleMacrosOf = (Driver_dIface.v_msMacrosOf mi); Loader_dModules.f_Module_moduleReexportsOf = Vuna_dCore.C_List_Nil; Loader_dModules.f_Module_moduleOpaqueOf = (Driver_dCache.v_cachedOpaqueOf (Driver_dIface.v_msCachedOf mi)); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf (Driver_dIface.v_msExportsOf mi)); Loader_dModules.f_Module_moduleFixFactsOf = Frontend_dCst.v_emptyFixityFacts; Loader_dModules.f_Module_moduleHasInstances = ((B_dData_dList.v_length (Driver_dCache.v_cachedInsts (Driver_dIface.v_msCachedOf mi))) > 0) })

# 114 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_modulesOfIfaces = (fun (ifaces : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) ifaces)))
