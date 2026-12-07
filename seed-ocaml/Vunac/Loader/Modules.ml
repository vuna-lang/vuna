open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import Core.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import Core.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl Core.t_List; f_Module_moduleExportsOf : t_ExportEntry Core.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl Core.t_List; f_Module_moduleMacrosOf : Frontend_dAst.t_MacroDecl Core.t_List; f_Module_moduleReexportsOf : string Core.t_List; f_Module_moduleOpaqueOf : string Core.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts; f_Module_moduleHasInstances : bool }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl Core.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import Core.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import Core.t_List; f_Project_projectModules : t_Module Core.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl Core.t_List; f_Project_projectEntryMacros : Frontend_dAst.t_MacroDecl Core.t_List; f_Project_projectEntryName : string; f_Project_projectEntryModule : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string Core.t_List; f_Namespaces_nsCtors : string Core.t_List; f_Namespaces_nsTypes : string Core.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string Core.t_List; f_Namespaces_nsOpenIdx : (string, (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List; f_Namespaces_nsRelease : bool; f_Namespaces_nsPackage : string; f_Namespaces_nsEntryModule : string }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 121 "Vunac/Loader/Modules.vuna"
let rec v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (Core.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((Core.v__x61__x61_ v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

# 78 "Vunac/Loader/Modules.vuna"
let v_moduleAllImportsOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__8; f_Module_modulePackageOf = dtb__9; f_Module_moduleImportsOf = dtb__10; f_Module_moduleImplicitImportsOf = dtb__11; f_Module_moduleDeclsOf = dtb__12; f_Module_moduleExportsOf = dtb__13; f_Module_moduleFixitiesOf = dtb__14; f_Module_moduleMacrosOf = dtb__15; f_Module_moduleReexportsOf = dtb__16; f_Module_moduleOpaqueOf = dtb__17; f_Module_moduleExportIndexOf = dtb__18; f_Module_moduleFixFactsOf = dtb__19; f_Module_moduleHasInstances = dtb__20 } -> ((B_dData_dList.v_append dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Loader/Modules.vuna"
let v_projectEntryAllImports = (fun (mc0 : t_Project) -> (match mc0 with
  | { f_Project_projectEntryDecls = dtb__21; f_Project_projectEntryImports = dtb__22; f_Project_projectImplicitImports = dtb__23; f_Project_projectModules = dtb__24; f_Project_projectEntryPkg = dtb__25; f_Project_projectEntryFixities = dtb__26; f_Project_projectEntryMacros = dtb__27; f_Project_projectEntryName = dtb__28; f_Project_projectEntryModule = dtb__29; f_Project_projectEntryFacts = dtb__30 } -> ((B_dData_dList.v_append dtb__22) dtb__23)
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vunac/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__31) then true else (Frontend_dLexer.v_isDigit dtb__31)) then (v_allIdentChars dtb__32) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vunac/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (Core.dtp_unpack seg) with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (Frontend_dLexer.v_isUpperChar dtb__33) then (v_allIdentChars dtb__34) else false)
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vunac/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> (if (v_validSegment dtb__35) then (match dtb__36 with
  | Core.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__36)
) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vunac/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dLoc.v_splitOnDot name) with
  | Core.C_List_Nil -> false
  | dtb__37 -> (v_allSegmentsValid dtb__37)
))

# 162 "Vunac/Loader/Modules.vuna"
let v_entryModuleName = "Main"

# 166 "Vunac/Loader/Modules.vuna"
let v_entryMainName = "main"

# 171 "Vunac/Loader/Modules.vuna"
let v_isEntryModulePath = (fun (path : string) -> (if (path = "app/Main.vuna") then true else ((B_dData_dString.v_endsWith "/app/Main.vuna") path)))

# 175 "Vunac/Loader/Modules.vuna"
let v_entryModuleOfPath = (fun (path : string) -> (if (v_isEntryModulePath path) then v_entryModuleName else ""))

# 179 "Vunac/Loader/Modules.vuna"
let v_isAppRoot = (fun (root : Frontend_dPackages_dPkg.t_Root) -> (match (Frontend_dPackages_dPkg.v_rootKind root) with
  | Frontend_dPackages_dPkg.C_RootKind_RootApp -> true
  | Frontend_dPackages_dPkg.C_RootKind_RootLib -> false
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vunac/Loader/Modules.vuna"
let v_isAppSourcePath = (fun (path : string) -> ((B_dData_dList.v_memName "app") ((Base_dLoc.v_splitOnChar 47) path)))

# 190 "Vunac/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 208 "Vunac/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 205 "Vunac/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 194 "Vunac/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 221 "Vunac/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 224 "Vunac/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import Core.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 228 "Vunac/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dLoc.t_Span) (d : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile sp) = "") then d else ((Base_dDiagnostic.v_withFallbackSpan sp) d)))

# 244 "Vunac/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (dtb__38 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vunac/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 253 "Vunac/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vunac/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import Core.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 262 "Vunac/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match (dtb__41).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__42)
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (if (v_validSegment dtb__43) then (v_checkImportAliasSyntax dtb__42) else ((Base_dDiagnostic.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__41))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidModuleAlias (dtb__43))) dtb__43)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vunac/Loader/Modules.vuna"
let v_validateImports = (fun (_ulabel : string) (imports : Frontend_dAst.t_Import Core.t_List) -> (v_checkImportAliasSyntax imports))

# 277 "Vunac/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__44, dtb__45) -> (if (dtb__44).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__45) else (Core.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__44), (v_openModuleNamesAll dtb__45))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vunac/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import Core.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 286 "Vunac/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__46, dtb__47) -> (if ((Frontend_dAst.v_importName dtb__46) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__46))) else (match (dtb__46).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (if (dtb__48 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__46))) else ((v_findImportModule dtb__47) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__47) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vunac/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (let prefix = (match (dtb__49).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> dtb__51
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__49).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__49))) else ((v_importByPrefix dtb__50) mc1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vunac/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__52, dtb__53, dtb__54) -> ((v_importByPrefix mc0) dtb__52)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__55, dtb__56) -> ((v_importByPrefix mc0) dtb__55)
  | Frontend_dAst.C_ExportItem_XBare (dtb__57, dtb__58) -> ((v_importByPrefix mc0) dtb__57)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 301 "Vunac/Loader/Modules.vuna"
let rec v_reexportedImportNamesGo = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : Frontend_dAst.t_ExportItem Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__59 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__61, dtb__62, dtb__63) -> (match ((v_findImportModule mc0) dtb__61) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__60) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (if ((B_dData_dList.v_memName dtb__64) mc2) then (((v_reexportedImportNamesGo mc0) dtb__60) mc2) else (((v_reexportedImportNamesGo mc0) dtb__60) (Core.C_List__x58__x58_ (dtb__64, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportItem_XModule (dtb__65, dtb__66) -> (match ((v_findImportModule mc0) dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__60) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (if ((B_dData_dList.v_memName dtb__67) mc2) then (((v_reexportedImportNamesGo mc0) dtb__60) mc2) else (((v_reexportedImportNamesGo mc0) dtb__60) (Core.C_List__x58__x58_ (dtb__67, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((v_qualifiedItemImport mc0) dtb__59) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__60) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (if ((B_dData_dList.v_memName dtb__68) mc2) then (((v_reexportedImportNamesGo mc0) dtb__60) mc2) else (((v_reexportedImportNamesGo mc0) dtb__60) (Core.C_List__x58__x58_ (dtb__68, mc2))))
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vunac/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import Core.t_List) (items : Frontend_dAst.t_ExportItem Core.t_List) -> (((v_reexportedImportNamesGo imports) items) Core.C_List_Nil))

# 348 "Vunac/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (match dtb__69 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__70; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__71; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__72; Frontend_dAst.f_ModDecl_modDeclExports = dtb__73; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__74; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__75; Frontend_dAst.f_ModDecl_modDeclRef = dtb__76 } -> (if dtb__71 then ((v_reexportedImportNames mc0) dtb__72) else Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> Core.C_List_Nil
))

# 353 "Vunac/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__78 with
  | Core.C_List_Nil -> dtb__77
  | _ -> (String.concat "" [dtb__77; ", "; (v__ujoinNames dtb__78)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vunac/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiagnostic.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 470 "Vunac/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> dtb__79
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 462 "Vunac/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry Core.t_List) (mc1 : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (let tail = ((v_exportIndexOfGo dtb__81) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__80).f_ExportEntry_public) (Core.C_List__x58__x58_ (dtb__80, ((v_entriesByName (dtb__80).f_ExportEntry_public) tail)))) tail))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vunac/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry Core.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 493 "Vunac/Loader/Modules.vuna"
let v_moduleExportIdxOpt = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__82).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vunac/Loader/Modules.vuna"
let v_openIndicesOf = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string Core.t_List) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_moduleExportIdxOpt tbl) n) })) names))

# 504 "Vunac/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string Core.t_List) (mc1 : string) (mc2 : t_ExportEntry Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (if ((B_dData_dList.v_memName (dtb__83).f_ExportEntry_kind) mc0) then ((dtb__83).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__83)) else (((v_lookupExport mc0) mc1) dtb__84))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vunac/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("val", (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))))) name) entries))

# 522 "Vunac/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string Core.t_List) (mc1 : string) (mc2 : t_ExportEntry Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (if (if ((B_dData_dList.v_memName (dtb__85).f_ExportEntry_kind) mc0) then ((dtb__85).f_ExportEntry_public = mc1) else false) then (Core.C_List__x58__x58_ (dtb__85, (((v_filterKinds mc0) mc1) dtb__86))) else (((v_filterKinds mc0) mc1) dtb__86))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vunac/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_filterKinds (Core.C_List__x58__x58_ ("val", (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))))) name) entries))

# 516 "Vunac/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_filterKinds (Core.C_List__x58__x58_ ("type", Core.C_List_Nil))) name) entries))

# 519 "Vunac/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_filterKinds (Core.C_List__x58__x58_ ("module", Core.C_List_Nil))) name) entries))

# 530 "Vunac/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))) name) entries))

# 538 "Vunac/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (if (if ((dtb__87).f_ExportEntry_kind = "ctor") then ((dtb__87).f_ExportEntry_public = mc0) else false) then (Core.C_List__x58__x58_ (dtb__87, ((v_filterCtors mc0) dtb__88))) else ((v_filterCtors mc0) dtb__88))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vunac/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> ((v_filterCtors name) entries))

# 546 "Vunac/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("type", Core.C_List_Nil))) name) entries))

# 550 "Vunac/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry Core.t_List) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("module", Core.C_List_Nil))) name) entries))

# 553 "Vunac/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("module", Core.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 556 "Vunac/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("val", (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 559 "Vunac/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (Core.C_List__x58__x58_ ("val", (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 562 "Vunac/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (Core.C_List__x58__x58_ ("type", Core.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 565 "Vunac/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("ctor", Core.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 568 "Vunac/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 571 "Vunac/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (Core.C_List__x58__x58_ ("type", Core.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 576 "Vunac/Loader/Modules.vuna"
let rec v_modulesExportingFromIdx = (fun (mc0 : ((string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (string) -> t_ExportEntry Core.t_List) (mc1 : (string, (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (match dtb__92 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule dtb__91)
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (match ((mc0 dtb__93) mc2) with
  | Core.C_List_Nil -> (((v_modulesExportingFromIdx mc0) dtb__90) mc2)
  | dtb__94 -> ((Base_dCheck.v_bind (((v_modulesExportingFromIdx mc0) dtb__90) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__94)) more)))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vunac/Loader/Modules.vuna"
let v_modulesExportingValueFromIdx = (fun (idxs : (string, (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportValuesIn) idxs) name))

# 593 "Vunac/Loader/Modules.vuna"
let v_modulesExportingCtorFromIdx = (fun (idxs : (string, (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportCtorsIn) idxs) name))

# 596 "Vunac/Loader/Modules.vuna"
let v_modulesExportingTypeFromIdx = (fun (idxs : (string, (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportTypesIn) idxs) name))

# 600 "Vunac/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string Core.t_List) (name : string) -> ((v_modulesExportingValueFromIdx ((v_openIndicesOf tbl) names)) name))

# 603 "Vunac/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string Core.t_List) (name : string) -> ((v_modulesExportingCtorFromIdx ((v_openIndicesOf tbl) names)) name))

# 606 "Vunac/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string Core.t_List) (name : string) -> ((v_modulesExportingTypeFromIdx ((v_openIndicesOf tbl) names)) name))

# 610 "Vunac/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (if ((mc0).f_ExportEntry_target = (dtb__98).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__96) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vunac/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> (if ((v_sameTargetRest (B_dData_dTuple_dOps.v_secondOf dtb__99)) dtb__100) then (Base_dDiagnostic.C_Check_OkC (dtb__99)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Core.C_List__x58__x58_ (dtb__99, dtb__100)))) in ((((Base_dErrorCatalog_dResolve.v_rnNoLoc3 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | Core.C_List_Nil -> (Base_dDiagnostic.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 626 "Vunac/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dLoc.v_joinSlashes (Base_dLoc.v_splitOnDot name)); ".vuna"]))

# 630 "Vunac/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__101))
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vunac/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__102) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__102)) else ((v_rootOfName mc0) dtb__103))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vunac/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u263 : string) (dtb_u_u266 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u267 : string) (dtb_u_u268 : string) (dtb_u_u269 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u270 : string Core.t_List) -> (match dtb_u_u266 with
  | Core.C_List__x58__x58_ (dtb_u_u271, dtb_u_u272) -> (let dtb_u_u273 = ((v_modulePath dtb_u_u271) dtb_u_u267) in (Obj.repr ((fun dtb_u_u278 -> (let dtb_u_u281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u263) dtb_u_u273) dtb_u_u278) in (if dtb_u_u281 then (if (((v_rootAllows dtb_u_u268) dtb_u_u271) dtb_u_u267) then (((((((v_collectModuleFiles_u_udirect dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u271 }, dtb_u_u269))) dtb_u_u270) dtb_u_u278) else (((((((v_collectModuleFiles_u_udirect dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) dtb_u_u269) (Core.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u271), dtb_u_u270))) dtb_u_u278)) else (((((((v_collectModuleFiles_u_udirect dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) dtb_u_u269) dtb_u_u270) dtb_u_u278)))))))
  | Core.C_List_Nil -> (let dtb_u_u283 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb_u_u269); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb_u_u270) } in (Obj.repr ((fun dtb_u_u284 -> dtb_u_u283))))
  | _ -> failwith "DT: impossible branch"
))
# 652 "Vunac/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u271, dtb_u_u272) -> (let dtb_u_u273 = ((v_modulePath dtb_u_u271) mc1) in (let dtb_u_u281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u273) _u_ueffTok) in (if dtb_u_u281 then (if (((v_rootAllows mc2) dtb_u_u271) mc1) then (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u272) mc1) mc2) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u271 }, mc3))) mc4) _u_ueffTok) else (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u272) mc1) mc2) mc3) (Core.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u271), mc4))) _u_ueffTok)) else (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u272) mc1) mc2) mc3) mc4) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u283 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc4) } in dtb_u_u283)
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vunac/Loader/Modules.vuna"
let v_joinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 670 "Vunac/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dTuple_dOps.v_secondOf candidate)))

# 674 "Vunac/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dLoc.t_Span) (d : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile sp) = "") then d else ((Base_dDiagnostic.v_withFallbackSpan sp) d)))

# 677 "Vunac/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u289 : string) (dtb_u_u292 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u293 : string) (dtb_u_u294 : string) (dtb_u_u295 : Base_dLoc.t_Span) -> (Obj.repr ((fun dtb_u_u300 -> (let dtb_u_u303 = (((((((v_collectModuleFiles_u_udirect dtb_u_u289) dtb_u_u292) dtb_u_u293) dtb_u_u294) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u300) in (let dtb_u_u304 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u303) in (let dtb_u_u305 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u303) in (let dtb_u_u307 = (let dtb_u_u309 = dtb_u_u304 in (match dtb_u_u309 with
  | Core.C_List__x58__x58_ (dtb_u_u310, dtb_u_u311) -> (match dtb_u_u311 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u310))
  | _ -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (dtb_u_u293, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))) dtb_u_u293) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))
)
  | Core.C_List_Nil -> (match dtb_u_u305 with
  | Core.C_List_Nil -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u293, (v_joinRootDirs dtb_u_u292)))) dtb_u_u293) (v_joinRootDirs dtb_u_u292)))
  | dtb_u_u312 -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u293, (v__ujoinNames dtb_u_u305)))) dtb_u_u293) (v__ujoinNames dtb_u_u305)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u307))))))))

# 677 "Vunac/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dLoc.t_Span) _u_ueffTok -> (let dtb_u_u303 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) Core.C_List_Nil) Core.C_List_Nil) _u_ueffTok) in (let dtb_u_u304 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u303) in (let dtb_u_u305 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u303) in (let dtb_u_u307 = (let dtb_u_u309 = dtb_u_u304 in (match dtb_u_u309 with
  | Core.C_List__x58__x58_ (dtb_u_u310, dtb_u_u311) -> (match dtb_u_u311 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u310))
  | _ -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))
)
  | Core.C_List_Nil -> (match dtb_u_u305 with
  | Core.C_List_Nil -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (name, (v_joinRootDirs roots)))) name) (v_joinRootDirs roots)))
  | dtb_u_u312 -> ((Base_dDiagnostic.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (name, (v__ujoinNames dtb_u_u305)))) name) (v__ujoinNames dtb_u_u305)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u307)))))

# 703 "Vunac/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__113; f_Module_modulePackageOf = dtb__114; f_Module_moduleImportsOf = dtb__115; f_Module_moduleImplicitImportsOf = dtb__116; f_Module_moduleDeclsOf = dtb__117; f_Module_moduleExportsOf = dtb__118; f_Module_moduleFixitiesOf = dtb__119; f_Module_moduleMacrosOf = dtb__120; f_Module_moduleReexportsOf = dtb__121; f_Module_moduleOpaqueOf = dtb__122; f_Module_moduleExportIndexOf = dtb__123; f_Module_moduleFixFactsOf = dtb__124; f_Module_moduleHasInstances = dtb__125 } -> dtb__123
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vunac/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__126, dtb__127) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__126, ((v_takeSegsLocal (mc0 - 1)) dtb__127))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vunac/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string Core.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dLoc.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__128).f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 734 "Vunac/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__129, dtb__130) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__129, dtb__130)) else ((v_dropFirst (mc0 - 1)) dtb__130))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vunac/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | { f_Module_moduleNameOf = dtb__133; f_Module_modulePackageOf = dtb__134; f_Module_moduleImportsOf = dtb__135; f_Module_moduleImplicitImportsOf = dtb__136; f_Module_moduleDeclsOf = dtb__137; f_Module_moduleExportsOf = dtb__138; f_Module_moduleFixitiesOf = dtb__139; f_Module_moduleMacrosOf = dtb__140; f_Module_moduleReexportsOf = dtb__141; f_Module_moduleOpaqueOf = dtb__142; f_Module_moduleExportIndexOf = dtb__143; f_Module_moduleFixFactsOf = dtb__144; f_Module_moduleHasInstances = dtb__145 } -> (if (dtb__133 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__133; f_Module_modulePackageOf = dtb__134; f_Module_moduleImportsOf = dtb__135; f_Module_moduleImplicitImportsOf = dtb__136; f_Module_moduleDeclsOf = dtb__137; f_Module_moduleExportsOf = dtb__138; f_Module_moduleFixitiesOf = dtb__139; f_Module_moduleMacrosOf = dtb__140; f_Module_moduleReexportsOf = dtb__141; f_Module_moduleOpaqueOf = dtb__142; f_Module_moduleExportIndexOf = dtb__143; f_Module_moduleFixFactsOf = dtb__144; f_Module_moduleHasInstances = dtb__145 })) else ((v_findModule dtb__132) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vunac/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__146, dtb__147) -> (if (if ((dtb__146).f_ExportEntry_kind = "ctor") then ((dtb__146).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__147))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vunac/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> (if ((Frontend_dAst.v_ctorName dtb__148) = mc0) then true else ((v_anyCtorNamed mc0) dtb__149))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vunac/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__150 with
  | Frontend_dAst.C_Decl_DData (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> (if (if (((v_isMangled mc0) dtb__152) mc2) then ((v_anyCtorNamed mc3) dtb__155) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151))
  | Frontend_dAst.C_Decl_DRecord (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168) -> (if (((v_isMangled mc0) dtb__162) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151))
  | Frontend_dAst.C_Decl_DAxiom (dtb__169, dtb__170, dtb__171) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151)
  | Frontend_dAst.C_Decl_DSig (dtb__172, dtb__173, dtb__174, dtb__175) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151)
  | Frontend_dAst.C_Decl_DFun (dtb__176, dtb__177, dtb__178, dtb__179) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151)
  | Frontend_dAst.C_Decl_DClass (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151)
  | Frontend_dAst.C_Decl_DInstance (dtb__185, dtb__186, dtb__187, dtb__188) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__151)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vunac/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 798 "Vunac/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__189, dtb__190) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__189)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__190))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vunac/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 31 "Vunac/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__191; f_Module_modulePackageOf = dtb__192; f_Module_moduleImportsOf = dtb__193; f_Module_moduleImplicitImportsOf = dtb__194; f_Module_moduleDeclsOf = dtb__195; f_Module_moduleExportsOf = dtb__196; f_Module_moduleFixitiesOf = dtb__197; f_Module_moduleMacrosOf = dtb__198; f_Module_moduleReexportsOf = dtb__199; f_Module_moduleOpaqueOf = dtb__200; f_Module_moduleExportIndexOf = dtb__201; f_Module_moduleFixFactsOf = dtb__202; f_Module_moduleHasInstances = dtb__203 } -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vunac/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_moduleNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 706 "Vunac/Loader/Modules.vuna"
let rec v_walkNamespaceIndexInFuel = (fun (fuel : int) (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__204))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__204)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 } -> ((((v_walkNamespaceIndexInFuel (fuel - 1)) tbl) dtb__206) ((v_dropFirst dtb__207) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 700 "Vunac/Loader/Modules.vuna"
let v_walkNamespaceIndexIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Core.t_List) -> ((((v_walkNamespaceIndexInFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 415 "Vunac/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string Core.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dLoc.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (((v_walkNamespaceIndexIn tbl) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 393 "Vunac/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dLoc.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vunac/Loader/Modules.vuna"
let v_findModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (B_dData_dMaybe.C_Maybe_Just (dtb__210))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dLoc.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__211) tbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vunac/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (Base_dDiagnostic.C_Check_OkC ((dtb__212).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dLoc.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__213) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (Base_dDiagnostic.C_Check_OkC ((dtb__214).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vunac/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module Core.t_List) (m : string) (segs : string Core.t_List) -> (((v_walkNamespaceIndexIn (v_moduleTblOf modules)) m) segs))

# 426 "Vunac/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module Core.t_List) (segs : string Core.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dLoc.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 376 "Vunac/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module Core.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dLoc.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vunac/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module Core.t_List) (mc1 : Frontend_dAst.t_Import Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__217 with
  | { Frontend_dAst.f_Import_importName = dtb__219; Frontend_dAst.f_Import_importIsQualified = dtb__220; Frontend_dAst.f_Import_importAlias = dtb__221; Frontend_dAst.f_Import_importRef = dtb__222 } -> (match ((v_resolveModuleName mc0) dtb__219) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__219; Frontend_dAst.f_Import_importIsQualified = dtb__220; Frontend_dAst.f_Import_importAlias = dtb__221; Frontend_dAst.f_Import_importRef = dtb__222 }, ((v_normalizeImports mc0) dtb__218)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (if (dtb__223 = dtb__219) then (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__219; Frontend_dAst.f_Import_importIsQualified = dtb__220; Frontend_dAst.f_Import_importAlias = dtb__221; Frontend_dAst.f_Import_importRef = dtb__222 }, ((v_normalizeImports mc0) dtb__218))) else (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__223; Frontend_dAst.f_Import_importIsQualified = dtb__220; Frontend_dAst.f_Import_importAlias = dtb__221; Frontend_dAst.f_Import_importRef = dtb__222 }, ((v_normalizeImports mc0) dtb__218))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vunac/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 844 "Vunac/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module Core.t_List) -> (((Loader_dClosureGraph.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 32 "Vunac/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__224; f_Module_modulePackageOf = dtb__225; f_Module_moduleImportsOf = dtb__226; f_Module_moduleImplicitImportsOf = dtb__227; f_Module_moduleDeclsOf = dtb__228; f_Module_moduleExportsOf = dtb__229; f_Module_moduleFixitiesOf = dtb__230; f_Module_moduleMacrosOf = dtb__231; f_Module_moduleReexportsOf = dtb__232; f_Module_moduleOpaqueOf = dtb__233; f_Module_moduleExportIndexOf = dtb__234; f_Module_moduleFixFactsOf = dtb__235; f_Module_moduleHasInstances = dtb__236 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vunac/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (((v_rootAllows importerPkg) dtb__237) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vunac/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__238; f_Module_modulePackageOf = dtb__239; f_Module_moduleImportsOf = dtb__240; f_Module_moduleImplicitImportsOf = dtb__241; f_Module_moduleDeclsOf = dtb__242; f_Module_moduleExportsOf = dtb__243; f_Module_moduleFixitiesOf = dtb__244; f_Module_moduleMacrosOf = dtb__245; f_Module_moduleReexportsOf = dtb__246; f_Module_moduleOpaqueOf = dtb__247; f_Module_moduleExportIndexOf = dtb__248; f_Module_moduleFixFactsOf = dtb__249; f_Module_moduleHasInstances = dtb__250 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vunac/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__251; f_Module_modulePackageOf = dtb__252; f_Module_moduleImportsOf = dtb__253; f_Module_moduleImplicitImportsOf = dtb__254; f_Module_moduleDeclsOf = dtb__255; f_Module_moduleExportsOf = dtb__256; f_Module_moduleFixitiesOf = dtb__257; f_Module_moduleMacrosOf = dtb__258; f_Module_moduleReexportsOf = dtb__259; f_Module_moduleOpaqueOf = dtb__260; f_Module_moduleExportIndexOf = dtb__261; f_Module_moduleFixFactsOf = dtb__262; f_Module_moduleHasInstances = dtb__263 } -> dtb__254
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vunac/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__264; f_Module_modulePackageOf = dtb__265; f_Module_moduleImportsOf = dtb__266; f_Module_moduleImplicitImportsOf = dtb__267; f_Module_moduleDeclsOf = dtb__268; f_Module_moduleExportsOf = dtb__269; f_Module_moduleFixitiesOf = dtb__270; f_Module_moduleMacrosOf = dtb__271; f_Module_moduleReexportsOf = dtb__272; f_Module_moduleOpaqueOf = dtb__273; f_Module_moduleExportIndexOf = dtb__274; f_Module_moduleFixFactsOf = dtb__275; f_Module_moduleHasInstances = dtb__276 } -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vunac/Loader/Modules.vuna"
let v_moduleDeclsIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (Base_dDiagnostic.C_Check_OkC ((v_moduleDeclsOf dtb__277)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 848 "Vunac/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl Core.t_List) (mods : t_Module Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 36 "Vunac/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__278; f_Module_modulePackageOf = dtb__279; f_Module_moduleImportsOf = dtb__280; f_Module_moduleImplicitImportsOf = dtb__281; f_Module_moduleDeclsOf = dtb__282; f_Module_moduleExportsOf = dtb__283; f_Module_moduleFixitiesOf = dtb__284; f_Module_moduleMacrosOf = dtb__285; f_Module_moduleReexportsOf = dtb__286; f_Module_moduleOpaqueOf = dtb__287; f_Module_moduleExportIndexOf = dtb__288; f_Module_moduleFixFactsOf = dtb__289; f_Module_moduleHasInstances = dtb__290 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vunac/Loader/Modules.vuna"
let v_exportsOfIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (Base_dDiagnostic.C_Check_OkC ((v_moduleExportsOf dtb__291)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vunac/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__292, dtb__293) -> (let mname = (v_moduleNameOf dtb__292) in (if (Core.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__293) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__292)) then true else ((((v_anyModuleCtorTarget dtb__293) mc1) mc2) mc3))))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 750 "Vunac/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module Core.t_List) (target : string) -> (let cname = (Base_dLoc.v_lastSeg target) in (let dprefix = (Base_dLoc.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 37 "Vunac/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__294; f_Module_modulePackageOf = dtb__295; f_Module_moduleImportsOf = dtb__296; f_Module_moduleImplicitImportsOf = dtb__297; f_Module_moduleDeclsOf = dtb__298; f_Module_moduleExportsOf = dtb__299; f_Module_moduleFixitiesOf = dtb__300; f_Module_moduleMacrosOf = dtb__301; f_Module_moduleReexportsOf = dtb__302; f_Module_moduleOpaqueOf = dtb__303; f_Module_moduleExportIndexOf = dtb__304; f_Module_moduleFixFactsOf = dtb__305; f_Module_moduleHasInstances = dtb__306 } -> dtb__300
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vunac/Loader/Modules.vuna"
let v_moduleMacrosOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__307; f_Module_modulePackageOf = dtb__308; f_Module_moduleImportsOf = dtb__309; f_Module_moduleImplicitImportsOf = dtb__310; f_Module_moduleDeclsOf = dtb__311; f_Module_moduleExportsOf = dtb__312; f_Module_moduleFixitiesOf = dtb__313; f_Module_moduleMacrosOf = dtb__314; f_Module_moduleReexportsOf = dtb__315; f_Module_moduleOpaqueOf = dtb__316; f_Module_moduleExportIndexOf = dtb__317; f_Module_moduleFixFactsOf = dtb__318; f_Module_moduleHasInstances = dtb__319 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vunac/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__320; f_Module_modulePackageOf = dtb__321; f_Module_moduleImportsOf = dtb__322; f_Module_moduleImplicitImportsOf = dtb__323; f_Module_moduleDeclsOf = dtb__324; f_Module_moduleExportsOf = dtb__325; f_Module_moduleFixitiesOf = dtb__326; f_Module_moduleMacrosOf = dtb__327; f_Module_moduleReexportsOf = dtb__328; f_Module_moduleOpaqueOf = dtb__329; f_Module_moduleExportIndexOf = dtb__330; f_Module_moduleFixFactsOf = dtb__331; f_Module_moduleHasInstances = dtb__332 } -> dtb__328
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vunac/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__333; f_Module_modulePackageOf = dtb__334; f_Module_moduleImportsOf = dtb__335; f_Module_moduleImplicitImportsOf = dtb__336; f_Module_moduleDeclsOf = dtb__337; f_Module_moduleExportsOf = dtb__338; f_Module_moduleFixitiesOf = dtb__339; f_Module_moduleMacrosOf = dtb__340; f_Module_moduleReexportsOf = dtb__341; f_Module_moduleOpaqueOf = dtb__342; f_Module_moduleExportIndexOf = dtb__343; f_Module_moduleFixFactsOf = dtb__344; f_Module_moduleHasInstances = dtb__345 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vunac/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__346; f_Module_modulePackageOf = dtb__347; f_Module_moduleImportsOf = dtb__348; f_Module_moduleImplicitImportsOf = dtb__349; f_Module_moduleDeclsOf = dtb__350; f_Module_moduleExportsOf = dtb__351; f_Module_moduleFixitiesOf = dtb__352; f_Module_moduleMacrosOf = dtb__353; f_Module_moduleReexportsOf = dtb__354; f_Module_moduleOpaqueOf = dtb__355; f_Module_moduleExportIndexOf = dtb__356; f_Module_moduleFixFactsOf = dtb__357; f_Module_moduleHasInstances = dtb__358 } -> dtb__356
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vunac/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__359; f_Module_modulePackageOf = dtb__360; f_Module_moduleImportsOf = dtb__361; f_Module_moduleImplicitImportsOf = dtb__362; f_Module_moduleDeclsOf = dtb__363; f_Module_moduleExportsOf = dtb__364; f_Module_moduleFixitiesOf = dtb__365; f_Module_moduleMacrosOf = dtb__366; f_Module_moduleReexportsOf = dtb__367; f_Module_moduleOpaqueOf = dtb__368; f_Module_moduleExportIndexOf = dtb__369; f_Module_moduleFixFactsOf = dtb__370; f_Module_moduleHasInstances = dtb__371 } -> dtb__370
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vunac/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__372; f_Module_modulePackageOf = dtb__373; f_Module_moduleImportsOf = dtb__374; f_Module_moduleImplicitImportsOf = dtb__375; f_Module_moduleDeclsOf = dtb__376; f_Module_moduleExportsOf = dtb__377; f_Module_moduleFixitiesOf = dtb__378; f_Module_moduleMacrosOf = dtb__379; f_Module_moduleReexportsOf = dtb__380; f_Module_moduleOpaqueOf = dtb__381; f_Module_moduleExportIndexOf = dtb__382; f_Module_moduleFixFactsOf = dtb__383; f_Module_moduleHasInstances = dtb__384 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vunac/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__385; f_Project_projectEntryImports = dtb__386; f_Project_projectImplicitImports = dtb__387; f_Project_projectModules = dtb__388; f_Project_projectEntryPkg = dtb__389; f_Project_projectEntryFixities = dtb__390; f_Project_projectEntryMacros = dtb__391; f_Project_projectEntryName = dtb__392; f_Project_projectEntryModule = dtb__393; f_Project_projectEntryFacts = dtb__394 } -> dtb__385
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__395; f_Project_projectEntryImports = dtb__396; f_Project_projectImplicitImports = dtb__397; f_Project_projectModules = dtb__398; f_Project_projectEntryPkg = dtb__399; f_Project_projectEntryFixities = dtb__400; f_Project_projectEntryMacros = dtb__401; f_Project_projectEntryName = dtb__402; f_Project_projectEntryModule = dtb__403; f_Project_projectEntryFacts = dtb__404 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vunac/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__405; f_Project_projectEntryImports = dtb__406; f_Project_projectImplicitImports = dtb__407; f_Project_projectModules = dtb__408; f_Project_projectEntryPkg = dtb__409; f_Project_projectEntryFixities = dtb__410; f_Project_projectEntryMacros = dtb__411; f_Project_projectEntryName = dtb__412; f_Project_projectEntryModule = dtb__413; f_Project_projectEntryFacts = dtb__414 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__415; f_Project_projectEntryImports = dtb__416; f_Project_projectImplicitImports = dtb__417; f_Project_projectModules = dtb__418; f_Project_projectEntryPkg = dtb__419; f_Project_projectEntryFixities = dtb__420; f_Project_projectEntryMacros = dtb__421; f_Project_projectEntryName = dtb__422; f_Project_projectEntryModule = dtb__423; f_Project_projectEntryFacts = dtb__424 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vunac/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__425; f_Project_projectEntryImports = dtb__426; f_Project_projectImplicitImports = dtb__427; f_Project_projectModules = dtb__428; f_Project_projectEntryPkg = dtb__429; f_Project_projectEntryFixities = dtb__430; f_Project_projectEntryMacros = dtb__431; f_Project_projectEntryName = dtb__432; f_Project_projectEntryModule = dtb__433; f_Project_projectEntryFacts = dtb__434 } -> dtb__429
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vunac/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__435; f_Project_projectEntryImports = dtb__436; f_Project_projectImplicitImports = dtb__437; f_Project_projectModules = dtb__438; f_Project_projectEntryPkg = dtb__439; f_Project_projectEntryFixities = dtb__440; f_Project_projectEntryMacros = dtb__441; f_Project_projectEntryName = dtb__442; f_Project_projectEntryModule = dtb__443; f_Project_projectEntryFacts = dtb__444 } -> dtb__440
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Loader/Modules.vuna"
let v_projectEntryMacros = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__445; f_Project_projectEntryImports = dtb__446; f_Project_projectImplicitImports = dtb__447; f_Project_projectModules = dtb__448; f_Project_projectEntryPkg = dtb__449; f_Project_projectEntryFixities = dtb__450; f_Project_projectEntryMacros = dtb__451; f_Project_projectEntryName = dtb__452; f_Project_projectEntryModule = dtb__453; f_Project_projectEntryFacts = dtb__454 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vunac/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__455; f_Project_projectEntryImports = dtb__456; f_Project_projectImplicitImports = dtb__457; f_Project_projectModules = dtb__458; f_Project_projectEntryPkg = dtb__459; f_Project_projectEntryFixities = dtb__460; f_Project_projectEntryMacros = dtb__461; f_Project_projectEntryName = dtb__462; f_Project_projectEntryModule = dtb__463; f_Project_projectEntryFacts = dtb__464 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vunac/Loader/Modules.vuna"
let v_projectEntryModule = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__465; f_Project_projectEntryImports = dtb__466; f_Project_projectImplicitImports = dtb__467; f_Project_projectModules = dtb__468; f_Project_projectEntryPkg = dtb__469; f_Project_projectEntryFixities = dtb__470; f_Project_projectEntryMacros = dtb__471; f_Project_projectEntryName = dtb__472; f_Project_projectEntryModule = dtb__473; f_Project_projectEntryFacts = dtb__474 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__475; f_Project_projectEntryImports = dtb__476; f_Project_projectImplicitImports = dtb__477; f_Project_projectModules = dtb__478; f_Project_projectEntryPkg = dtb__479; f_Project_projectEntryFixities = dtb__480; f_Project_projectEntryMacros = dtb__481; f_Project_projectEntryName = dtb__482; f_Project_projectEntryModule = dtb__483; f_Project_projectEntryFacts = dtb__484 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vunac/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__485; f_Namespaces_nsCtors = dtb__486; f_Namespaces_nsTypes = dtb__487; f_Namespaces_nsValueSet = dtb__488; f_Namespaces_nsCtorSet = dtb__489; f_Namespaces_nsTypeSet = dtb__490; f_Namespaces_nsCtorCands = dtb__491; f_Namespaces_nsModuleTbl = dtb__492; f_Namespaces_nsOpenNames = dtb__493; f_Namespaces_nsOpenIdx = dtb__494; f_Namespaces_nsRelease = dtb__495; f_Namespaces_nsPackage = dtb__496; f_Namespaces_nsEntryModule = dtb__497 } -> dtb__485
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vunac/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__498; f_Namespaces_nsCtors = dtb__499; f_Namespaces_nsTypes = dtb__500; f_Namespaces_nsValueSet = dtb__501; f_Namespaces_nsCtorSet = dtb__502; f_Namespaces_nsTypeSet = dtb__503; f_Namespaces_nsCtorCands = dtb__504; f_Namespaces_nsModuleTbl = dtb__505; f_Namespaces_nsOpenNames = dtb__506; f_Namespaces_nsOpenIdx = dtb__507; f_Namespaces_nsRelease = dtb__508; f_Namespaces_nsPackage = dtb__509; f_Namespaces_nsEntryModule = dtb__510 } -> dtb__499
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vunac/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__511; f_Namespaces_nsCtors = dtb__512; f_Namespaces_nsTypes = dtb__513; f_Namespaces_nsValueSet = dtb__514; f_Namespaces_nsCtorSet = dtb__515; f_Namespaces_nsTypeSet = dtb__516; f_Namespaces_nsCtorCands = dtb__517; f_Namespaces_nsModuleTbl = dtb__518; f_Namespaces_nsOpenNames = dtb__519; f_Namespaces_nsOpenIdx = dtb__520; f_Namespaces_nsRelease = dtb__521; f_Namespaces_nsPackage = dtb__522; f_Namespaces_nsEntryModule = dtb__523 } -> dtb__513
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__524; f_Namespaces_nsCtors = dtb__525; f_Namespaces_nsTypes = dtb__526; f_Namespaces_nsValueSet = dtb__527; f_Namespaces_nsCtorSet = dtb__528; f_Namespaces_nsTypeSet = dtb__529; f_Namespaces_nsCtorCands = dtb__530; f_Namespaces_nsModuleTbl = dtb__531; f_Namespaces_nsOpenNames = dtb__532; f_Namespaces_nsOpenIdx = dtb__533; f_Namespaces_nsRelease = dtb__534; f_Namespaces_nsPackage = dtb__535; f_Namespaces_nsEntryModule = dtb__536 } -> dtb__527
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vunac/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__537; f_Namespaces_nsCtors = dtb__538; f_Namespaces_nsTypes = dtb__539; f_Namespaces_nsValueSet = dtb__540; f_Namespaces_nsCtorSet = dtb__541; f_Namespaces_nsTypeSet = dtb__542; f_Namespaces_nsCtorCands = dtb__543; f_Namespaces_nsModuleTbl = dtb__544; f_Namespaces_nsOpenNames = dtb__545; f_Namespaces_nsOpenIdx = dtb__546; f_Namespaces_nsRelease = dtb__547; f_Namespaces_nsPackage = dtb__548; f_Namespaces_nsEntryModule = dtb__549 } -> dtb__541
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vunac/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__550; f_Namespaces_nsCtors = dtb__551; f_Namespaces_nsTypes = dtb__552; f_Namespaces_nsValueSet = dtb__553; f_Namespaces_nsCtorSet = dtb__554; f_Namespaces_nsTypeSet = dtb__555; f_Namespaces_nsCtorCands = dtb__556; f_Namespaces_nsModuleTbl = dtb__557; f_Namespaces_nsOpenNames = dtb__558; f_Namespaces_nsOpenIdx = dtb__559; f_Namespaces_nsRelease = dtb__560; f_Namespaces_nsPackage = dtb__561; f_Namespaces_nsEntryModule = dtb__562 } -> dtb__555
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vunac/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__563; f_Namespaces_nsCtors = dtb__564; f_Namespaces_nsTypes = dtb__565; f_Namespaces_nsValueSet = dtb__566; f_Namespaces_nsCtorSet = dtb__567; f_Namespaces_nsTypeSet = dtb__568; f_Namespaces_nsCtorCands = dtb__569; f_Namespaces_nsModuleTbl = dtb__570; f_Namespaces_nsOpenNames = dtb__571; f_Namespaces_nsOpenIdx = dtb__572; f_Namespaces_nsRelease = dtb__573; f_Namespaces_nsPackage = dtb__574; f_Namespaces_nsEntryModule = dtb__575 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vunac/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__576; f_Namespaces_nsCtors = dtb__577; f_Namespaces_nsTypes = dtb__578; f_Namespaces_nsValueSet = dtb__579; f_Namespaces_nsCtorSet = dtb__580; f_Namespaces_nsTypeSet = dtb__581; f_Namespaces_nsCtorCands = dtb__582; f_Namespaces_nsModuleTbl = dtb__583; f_Namespaces_nsOpenNames = dtb__584; f_Namespaces_nsOpenIdx = dtb__585; f_Namespaces_nsRelease = dtb__586; f_Namespaces_nsPackage = dtb__587; f_Namespaces_nsEntryModule = dtb__588 } -> dtb__583
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vunac/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__589; f_Namespaces_nsCtors = dtb__590; f_Namespaces_nsTypes = dtb__591; f_Namespaces_nsValueSet = dtb__592; f_Namespaces_nsCtorSet = dtb__593; f_Namespaces_nsTypeSet = dtb__594; f_Namespaces_nsCtorCands = dtb__595; f_Namespaces_nsModuleTbl = dtb__596; f_Namespaces_nsOpenNames = dtb__597; f_Namespaces_nsOpenIdx = dtb__598; f_Namespaces_nsRelease = dtb__599; f_Namespaces_nsPackage = dtb__600; f_Namespaces_nsEntryModule = dtb__601 } -> dtb__597
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vunac/Loader/Modules.vuna"
let v_nsOpenIdx = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__602; f_Namespaces_nsCtors = dtb__603; f_Namespaces_nsTypes = dtb__604; f_Namespaces_nsValueSet = dtb__605; f_Namespaces_nsCtorSet = dtb__606; f_Namespaces_nsTypeSet = dtb__607; f_Namespaces_nsCtorCands = dtb__608; f_Namespaces_nsModuleTbl = dtb__609; f_Namespaces_nsOpenNames = dtb__610; f_Namespaces_nsOpenIdx = dtb__611; f_Namespaces_nsRelease = dtb__612; f_Namespaces_nsPackage = dtb__613; f_Namespaces_nsEntryModule = dtb__614 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vunac/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__615; f_Namespaces_nsCtors = dtb__616; f_Namespaces_nsTypes = dtb__617; f_Namespaces_nsValueSet = dtb__618; f_Namespaces_nsCtorSet = dtb__619; f_Namespaces_nsTypeSet = dtb__620; f_Namespaces_nsCtorCands = dtb__621; f_Namespaces_nsModuleTbl = dtb__622; f_Namespaces_nsOpenNames = dtb__623; f_Namespaces_nsOpenIdx = dtb__624; f_Namespaces_nsRelease = dtb__625; f_Namespaces_nsPackage = dtb__626; f_Namespaces_nsEntryModule = dtb__627 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vunac/Loader/Modules.vuna"
let v_nsPackage = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__628; f_Namespaces_nsCtors = dtb__629; f_Namespaces_nsTypes = dtb__630; f_Namespaces_nsValueSet = dtb__631; f_Namespaces_nsCtorSet = dtb__632; f_Namespaces_nsTypeSet = dtb__633; f_Namespaces_nsCtorCands = dtb__634; f_Namespaces_nsModuleTbl = dtb__635; f_Namespaces_nsOpenNames = dtb__636; f_Namespaces_nsOpenIdx = dtb__637; f_Namespaces_nsRelease = dtb__638; f_Namespaces_nsPackage = dtb__639; f_Namespaces_nsEntryModule = dtb__640 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vunac/Loader/Modules.vuna"
let v_nsEntryModule = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__641; f_Namespaces_nsCtors = dtb__642; f_Namespaces_nsTypes = dtb__643; f_Namespaces_nsValueSet = dtb__644; f_Namespaces_nsCtorSet = dtb__645; f_Namespaces_nsTypeSet = dtb__646; f_Namespaces_nsCtorCands = dtb__647; f_Namespaces_nsModuleTbl = dtb__648; f_Namespaces_nsOpenNames = dtb__649; f_Namespaces_nsOpenIdx = dtb__650; f_Namespaces_nsRelease = dtb__651; f_Namespaces_nsPackage = dtb__652; f_Namespaces_nsEntryModule = dtb__653 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vunac/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__654; f_ExportEntry_public = dtb__655; f_ExportEntry_target = dtb__656; f_ExportEntry_parent = dtb__657 } -> dtb__654
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vunac/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__658; f_ExportEntry_public = dtb__659; f_ExportEntry_target = dtb__660; f_ExportEntry_parent = dtb__661 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vunac/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__662; f_ExportEntry_public = dtb__663; f_ExportEntry_target = dtb__664; f_ExportEntry_parent = dtb__665 } -> dtb__664
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vunac/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__666; f_ExportEntry_public = dtb__667; f_ExportEntry_target = dtb__668; f_ExportEntry_parent = dtb__669 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vunac/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__670; f_ExportRef_refTarget = dtb__671; f_ExportRef_refParent = dtb__672 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vunac/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__673; f_ExportRef_refTarget = dtb__674; f_ExportRef_refParent = dtb__675 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vunac/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__676; f_ExportRef_refTarget = dtb__677; f_ExportRef_refParent = dtb__678 } -> dtb__678
  | _ -> failwith "DT: impossible branch"
))
