open Vuna_runtime
# 68 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_selectorNameOf = (fun (ctor : string) (field : string) -> (if ((Base_dLoc.v_prefixOfName ctor) = "") then field else (let p = (Base_dLoc.v_prefixOfName ctor) in (String.concat "" [p; "."; field]))))

# 75 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let rec v_fieldNameAt = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_fieldNameAt dtb__1) (mc1 - 1)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_projectedFieldAt = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc2 with
  | Core_dTerm.C_Term_TProj (dtb__2, dtb__3, dtb__4, dtb__5, dtb__6) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__3) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (match ((v_fieldNameAt dtb__7) dtb__6) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (Vuna_dCore.C_List__x58__x58_ (((v_selectorNameOf dtb__3) dtb__8), mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
))

# 52 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_usedNameAt = (fun (fieldTbl : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (acc : string Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> ((Core_dTerm.v_termGlobalNameAt (((v_projectedFieldAt fieldTbl) acc) t)) t))

# 47 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_maybeTermUsedNames = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (((Core_dTerm.v_foldTermPlain (v_usedNameAt mc0)) mc1) dtb__9)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_dtDefUsedNames = (fun (fieldTbl : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (acc : string Vuna_dCore.t_List) (d : Elab_dTypes.t_DtDef) -> (let acc1 = (((v_maybeTermUsedNames fieldTbl) acc) (Elab_dTypes.v_dtDefBody d)) in (((Core_dTerm.v_foldTermPlain (v_usedNameAt fieldTbl)) acc1) (Elab_dTypes.v_dtDefType d))))

# 35 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let rec v_dtDefsUsedNames = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__10, dtb__11) -> (((v_dtDefsUsedNames mc0) dtb__11) (((v_dtDefUsedNames mc0) mc2) dtb__10))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let rec v_warnUnusedDefsTbl = (fun (mc0 : (string) -> bool) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__12, dtb__13) -> (let name = (Elab_dTypes.v_dtDefName dtb__12) in (let skip = (if (if (if (mc0 name) then true else ((Base_dLoc.v_lastSeg name) = "main")) then true else ((B_dData_dString.v_startsWith "_") name)) then true else ((B_dData_dString.v_startsWith "$") name)) in (if skip then (((v_warnUnusedDefsTbl mc0) dtb__13) mc2) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) mc2) then (((v_warnUnusedDefsTbl mc0) dtb__13) mc2) else (match (Elab_dTypes.v_dtDefSpan dtb__12) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (Vuna_dCore.C_List__x58__x58_ (((((Base_dErrorCatalog_dUsage.v_warnDiagAtMod (fun (x : Base_dDiagnostic.t_Diagnostic) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = (String.concat "" ["remove unused definition `"; name; "`"]); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Vuna_dCore.C_List__x58__x58_ ({ Base_dDiagnostic.f_DiagEdit_editSpan = dtb__14; Base_dDiagnostic.f_DiagEdit_editNewText = "" }, Vuna_dCore.C_List_Nil)) }) x))) dtb__14) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedDefinition (name))) (Vuna_dCore.C_Vec__x58__x58_ (name, Vuna_dCore.C_Vec_Nil))), (((v_warnUnusedDefsTbl mc0) dtb__13) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_warnUnusedDefsTbl mc0) dtb__13) mc2)
  | _ -> failwith "DT: impossible branch"
)))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_warnUnusedDefsKeeping = (fun (fieldTbl : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (keep : (string) -> bool) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (((v_warnUnusedDefsTbl keep) defs) (B_dContainer_dHashMap.v_ofNames (((v_dtDefsUsedNames fieldTbl) defs) Vuna_dCore.C_List_Nil))))

# 103 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_ownModuleNamesOf = (fun (pkg : string) (mods : Loader_dModules.t_Module Vuna_dCore.t_List) -> ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) mods)))

# 107 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_packageDefsOf = (fun (pkg : string) (mods : Loader_dModules.t_Module Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let ownSet = (B_dContainer_dHashMap.v_ofNames (Vuna_dCore.C_List__x58__x58_ (Loader_dModules.v_entryModuleName, (Vuna_dCore.C_List__x58__x58_ ("", ((v_ownModuleNamesOf pkg) mods)))))) in ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Base_dLoc.v_prefixOfName (Elab_dTypes.v_dtDefName d))) ownSet))) defs)))

# 114 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_pkgExportedModulesOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match ((Loader_dModules.v_rootOfName (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (dtb__15).Frontend_dPackages_dPkg.f_Root_rootExports
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_exportTargetName = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 122 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_pkgExportedNamesOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let publicMods = (match (v_pkgExportedModulesOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> dtb__16
  | _ -> failwith "DT: impossible branch"
) in (let publicSet = (B_dContainer_dHashMap.v_ofNames publicMods) in (let entries = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleExportsOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Loader_dModules.v_moduleNameOf m)) publicSet))) mods)) in ((B_dData_dList.v_map v_exportTargetName) entries)))))

# 151 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_recordFieldNamesOf = (fun (dd : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName dd); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dd)) })

# 156 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_selectorNamesOf = (fun (dd : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map (fun (f : string) -> ((v_selectorNameOf (Elab_dTypes.v_dtDataName dd)) f))) ((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dd))))

# 140 "Vuna/Compiler/Driver/Dt/Warn.vuna"
let v_unusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dModules.t_Module Vuna_dCore.t_List) (instSyms : string Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let own = (((v_packageDefsOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) mods) defs) in (let pub = ((v_pkgExportedNamesOf ctx) mods) in (let fieldTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map v_recordFieldNamesOf) datas)) in (let selectors = ((B_dData_dList.v_concatMap v_selectorNamesOf) datas) in (let keepTbl = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_append pub) ((B_dData_dList.v_append instSyms) ((B_dData_dList.v_append Base_dIntrinsics.v_runtimeContractNames) selectors)))) in (((v_warnUnusedDefsKeeping fieldTbl) (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) keepTbl))) own)))))))
