open Vuna_runtime
# 70 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let rec v_maxMetaList = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> ((v_maxMetaList (if (dtb__0 > mc0) then dtb__0 else mc0)) dtb__1)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_maxMetaDef = (fun (m : int) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((v_maxMetaList m) (Elab_dMeta.v_termMetasAll dtb__2))
  | B_dData_dMaybe.C_Maybe_Nothing -> m
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_maxMetaCached = (fun (m : int) (cp : Driver_dCache.t_CachedProgram) -> (((B_dData_dList.v_foldl v_maxMetaDef) m) (Driver_dCache.v_cachedDefs cp)))

# 83 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_maxMetaCps = (fun (cps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (((B_dData_dList.v_foldl v_maxMetaCached) (0 - 1)) cps))

# 86 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_cleanStartNext = (fun (cps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let m = (v_maxMetaCps cps) in (if (m < 0) then 0 else (m + 1))))

# 101 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let rec v_dedupKeepLastGo = (fun mc0 mc1 (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) mc3 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (let k = (mc0 dtb__3) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) k) mc2) then ((((v_dedupKeepLastGo mc0) dtb__4) mc2) mc3) else ((((v_dedupKeepLastGo mc0) dtb__4) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) k) true) mc2)) (B_dData_dList.C_List__x58__x58_ (dtb__3, mc3)))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupKeepLast = (fun key xs -> ((((v_dedupKeepLastGo key) (B_dData_dList.v_reverse xs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 116 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDefs = (fun (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDefName) ds))

# 119 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let[@tail_mod_cons] rec v_bodyPairs = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match (Elab_dTypes.v_dtDefBody dtb__5) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__5); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 }, (v_bodyPairs dtb__6)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_bodyPairs dtb__6)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDefBodies = (fun (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (v_bodyPairs (v_dedupDefs ds)))

# 126 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupDatas = (fun (ds : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDataName) ds))

# 129 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupInsts = (fun (ds : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtInstKey) ds))

# 132 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupClasses = (fun (ds : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtClassName) ds))

# 135 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_dedupKeepLast (fun (g : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic g)))) gs))

# 38 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_depStartOfAt = (fun (next : int) (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let datas = (v_dedupDatas ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) progs)) in (let dataKeys = ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) datas)) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) datas)) in (let defGlobals = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dataKeys)) false))) (v_dedupGlobals ((B_dData_dList.v_append Elab_dPrelude.v_preludeGlobals) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) progs)))) in (let globals = ((B_dData_dList.v_append defGlobals) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDataKind d) })) datas)) in (let opaqueNames = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedOpaqueOf) progs)) in (let bodies = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) opaqueNames)))) (v_dedupDefBodies ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) progs))) in (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((Elab_dDriver.v_addDatasEc ec0) datas) in (let ec2 = ((Elab_dDriver.v_addInstsEc ec1) (v_dedupInsts ((B_dData_dList.v_concatMap Driver_dCache.v_cachedInsts) progs))) in (let ec3 = ((Elab_dDriver.v_addClassesEc ec2) (v_dedupClasses ((B_dData_dList.v_concatMap Driver_dCache.v_cachedClasses) progs))) in (let ec4 = ((Elab_dTypes.v_ecPutNext ec3) next) in (let ec5 = ((Elab_dTypes.v_ecPutGlobalsTbl ec4) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) globals)) in (let ec6 = ((Elab_dTypes.v_ecPutDefTbl ec5) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) bodies)) in { B_dData_dTuple.f_Tuple2_t2_u0 = ec6; B_dData_dTuple.f_Tuple2_t2_u1 = globals }))))))))))))))

# 63 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_depStartOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((v_depStartOfAt 0) progs))

# 157 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let rec v_dedupSortedGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> ((v_dedupSortedGo dtb__9) (B_dData_dList.C_List__x58__x58_ (dtb__8, mc1)))
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (dtb__8 = dtb__10) then ((v_dedupSortedGo dtb__9) mc1) else ((v_dedupSortedGo dtb__9) (B_dData_dList.C_List__x58__x58_ (dtb__8, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_dedupSortedNames = (fun (xs : string B_dData_dList.t_List) -> (B_dData_dList.v_reverse ((v_dedupSortedGo xs) B_dData_dList.C_List_Nil)))

# 164 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let[@tail_mod_cons] rec v_nameSlotTbl = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, ((v_nameSlotTbl dtb__13) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_depSlotsOf = (fun (names0 : string B_dData_dList.t_List) -> (let names = (v_dedupSortedNames ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) names0)) in (if ((B_dData_dList.v_length names) <> (B_dData_dList.v_length names0)) then (Base_dDiag.v_icInternal "iface: duplicate dependency module name") else (Base_dDiag.C_Check_OkC (((v_nameSlotTbl names) 0))))))

# 175 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let rec v_shiftedDepProgramsGo = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match ((B_dData_dList.v_lookupPair (Driver_dIface.v_msNameOf dtb__14)) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("iface: dependency module missing from shift table: " ^ (Driver_dIface.v_msNameOf dtb__14)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> ((Base_dCommon.v_bind ((Driver_dCache.v_shiftCachedProgram ((dtb__16 + 1) * Driver_dCache.v_summaryMetaSegment)) (Driver_dIface.v_msCachedOf dtb__14))) (fun (cp : Driver_dCache.t_CachedProgram) -> ((Base_dCommon.v_bind ((v_shiftedDepProgramsGo mc0) dtb__15)) (fun (rest2 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (cp, rest2))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_shiftedDepPrograms = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match (v_depSlotsOf ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) with
  | Base_dDiag.C_Check_ErrC (dtb__17) -> (Base_dDiag.C_Check_ErrC (dtb__17))
  | Base_dDiag.C_Check_OkC (dtb__18) -> ((v_shiftedDepProgramsGo dtb__18) ifaces)
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_moduleOfIface = (fun (mi : Driver_dIface.t_ModuleState) -> { Loader_dModules.f_Module_moduleNameOf = (Driver_dIface.v_msNameOf mi); Loader_dModules.f_Module_modulePackageOf = (Driver_dIface.v_msPackageOf mi); Loader_dModules.f_Module_moduleImportsOf = (Driver_dIface.v_msImportsOf mi); Loader_dModules.f_Module_moduleImplicitImportsOf = (Driver_dIface.v_msImplicitImportsOf mi); Loader_dModules.f_Module_moduleDeclsOf = B_dData_dList.C_List_Nil; Loader_dModules.f_Module_moduleExportsOf = (Driver_dIface.v_msExportsOf mi); Loader_dModules.f_Module_moduleFixitiesOf = (Driver_dIface.v_msFixitiesOf mi); Loader_dModules.f_Module_moduleReexportsOf = B_dData_dList.C_List_Nil; Loader_dModules.f_Module_moduleOpaqueOf = (Driver_dCache.v_cachedOpaqueOf (Driver_dIface.v_msCachedOf mi)); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf (Driver_dIface.v_msExportsOf mi)); Loader_dModules.f_Module_moduleFixFactsOf = Frontend_dCst.v_emptyFixityFacts; Loader_dModules.f_Module_moduleHasInstances = ((B_dData_dList.v_length (Driver_dCache.v_cachedInsts (Driver_dIface.v_msCachedOf mi))) > 0) })

# 190 "Vuna/Compiler/Driver/Dt/ElabStart.vuna"
let v_modulesOfIfaces = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) ifaces)))
