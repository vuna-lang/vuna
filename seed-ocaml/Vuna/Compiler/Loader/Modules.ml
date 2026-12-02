open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Module_moduleExportsOf : t_ExportEntry B_dData_dList.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Module_moduleReexportsOf : string B_dData_dList.t_List; f_Module_moduleOpaqueOf : string B_dData_dList.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts; f_Module_moduleHasInstances : bool }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectModules : t_Module B_dData_dList.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Project_projectEntryName : string; f_Project_projectEntryModule : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string B_dData_dList.t_List; f_Namespaces_nsCtors : string B_dData_dList.t_List; f_Namespaces_nsTypes : string B_dData_dList.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string B_dData_dList.t_List; f_Namespaces_nsRelease : bool }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 107 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (B_dTrait_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dTrait_dEq.v__x61__x61_ v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

# 72 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleAllImportsOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__8; f_Module_modulePackageOf = dtb__9; f_Module_moduleImportsOf = dtb__10; f_Module_moduleImplicitImportsOf = dtb__11; f_Module_moduleDeclsOf = dtb__12; f_Module_moduleExportsOf = dtb__13; f_Module_moduleFixitiesOf = dtb__14; f_Module_moduleReexportsOf = dtb__15; f_Module_moduleOpaqueOf = dtb__16; f_Module_moduleExportIndexOf = dtb__17; f_Module_moduleFixFactsOf = dtb__18; f_Module_moduleHasInstances = dtb__19 } -> ((B_dData_dList.v_append dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryAllImports = (fun (mc0 : t_Project) -> (match mc0 with
  | { f_Project_projectEntryDecls = dtb__20; f_Project_projectEntryImports = dtb__21; f_Project_projectImplicitImports = dtb__22; f_Project_projectModules = dtb__23; f_Project_projectEntryPkg = dtb__24; f_Project_projectEntryFixities = dtb__25; f_Project_projectEntryName = dtb__26; f_Project_projectEntryModule = dtb__27; f_Project_projectEntryFacts = dtb__28 } -> ((B_dData_dList.v_append dtb__21) dtb__22)
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__29) then true else (Frontend_dLexer.v_isDigit dtb__29)) then (v_allIdentChars dtb__30) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (B_dData_dList.dtp_unpack seg) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (Frontend_dLexer.v_isUpperChar dtb__31) then (v_allIdentChars dtb__32) else false)
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (v_validSegment dtb__33) then (match dtb__34 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__34)
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dSource.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__35 -> (v_allSegmentsValid dtb__35)
))

# 148 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleName = "Main"

# 153 "Vuna/Compiler/Loader/Modules.vuna"
let v_isEntryModulePath = (fun (path : string) -> (let nd_uscrut1 = (B_dData_dList.v_reverse ((Base_dSource.v_splitOnChar 47) path)) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if (dtb__36 = "Main.vuna") then (match dtb__37 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = "app") then true else false)
  | _ -> false
) else false)
  | _ -> false
)))

# 160 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleOfPath = (fun (path : string) -> (if (v_isEntryModulePath path) then v_entryModuleName else ""))

# 164 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppRoot = (fun (root : Frontend_dPackages_dPkg.t_Root) -> (match (Frontend_dPackages_dPkg.v_rootKind root) with
  | Frontend_dPackages_dPkg.C_RootKind_RootApp -> true
  | Frontend_dPackages_dPkg.C_RootKind_RootLib -> false
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppSourcePath = (fun (path : string) -> ((B_dData_dList.v_memName "app") ((Base_dSource.v_splitOnChar 47) path)))

# 175 "Vuna/Compiler/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 193 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 190 "Vuna/Compiler/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 179 "Vuna/Compiler/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 206 "Vuna/Compiler/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 209 "Vuna/Compiler/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 213 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 229 "Vuna/Compiler/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (dtb__40 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__41; B_dData_dPair.f_Pair_second = dtb__42 } -> dtb__42
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 249 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (match (dtb__45).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__46)
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (if (v_validSegment dtb__47) then (v_checkImportAliasSyntax dtb__46) else ((Base_dDiag.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__45))) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_InvalidModuleAlias (dtb__47))) dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Loader/Modules.vuna"
let v_validateImports = (fun (_ulabel : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_checkImportAliasSyntax imports))

# 264 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (dtb__48).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__49) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__48), (v_openModuleNamesAll dtb__49))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 273 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (if ((Frontend_dAst.v_importName dtb__50) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__50))) else (match (dtb__50).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (if (dtb__52 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__50))) else ((v_findImportModule dtb__51) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__51) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (let prefix = (match (dtb__53).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> dtb__55
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__53).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__53))) else ((v_importByPrefix dtb__54) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__56, dtb__57, dtb__58) -> ((v_importByPrefix mc0) dtb__56)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__59, dtb__60) -> ((v_importByPrefix mc0) dtb__59)
  | Frontend_dAst.C_ExportItem_XBare (dtb__61, dtb__62) -> ((v_importByPrefix mc0) dtb__61)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 288 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_reexportedImportNamesGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (match dtb__63 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__65, dtb__66, dtb__67) -> (match ((v_findImportModule mc0) dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__64) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (if ((B_dData_dList.v_memName dtb__68) mc2) then (((v_reexportedImportNamesGo mc0) dtb__64) mc2) else (((v_reexportedImportNamesGo mc0) dtb__64) (B_dData_dList.C_List__x58__x58_ (dtb__68, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportItem_XModule (dtb__69, dtb__70) -> (match ((v_findImportModule mc0) dtb__69) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__64) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (if ((B_dData_dList.v_memName dtb__71) mc2) then (((v_reexportedImportNamesGo mc0) dtb__64) mc2) else (((v_reexportedImportNamesGo mc0) dtb__64) (B_dData_dList.C_List__x58__x58_ (dtb__71, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((v_qualifiedItemImport mc0) dtb__63) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__64) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (if ((B_dData_dList.v_memName dtb__72) mc2) then (((v_reexportedImportNamesGo mc0) dtb__64) mc2) else (((v_reexportedImportNamesGo mc0) dtb__64) (B_dData_dList.C_List__x58__x58_ (dtb__72, mc2))))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (((v_reexportedImportNamesGo imports) items) B_dData_dList.C_List_Nil))

# 335 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (match dtb__73 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__74; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__75; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__76; Frontend_dAst.f_ModDecl_modDeclExports = dtb__77; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__78; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__79; Frontend_dAst.f_ModDecl_modDeclRef = dtb__80 } -> (if dtb__75 then ((v_reexportedImportNames mc0) dtb__76) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 340 "Vuna/Compiler/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List_Nil -> dtb__81
  | _ -> (String.concat "" [dtb__81; ", "; (v__ujoinNames dtb__82)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiag.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 447 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> dtb__83
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (let tail = ((v_exportIndexOfGo dtb__85) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__84).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__84, ((v_entriesByName (dtb__84).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 473 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (if (if ((B_dData_dList.v_memName (dtb__86).f_ExportEntry_kind) mc0) then ((dtb__86).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__86)) else (((v_lookupExport mc0) mc1) dtb__87))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 491 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (if ((B_dData_dList.v_memName (dtb__88).f_ExportEntry_kind) mc0) then ((dtb__88).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__88, (((v_filterKinds mc0) mc1) dtb__89))) else (((v_filterKinds mc0) mc1) dtb__89))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 485 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 488 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 499 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 507 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (if (if ((dtb__90).f_ExportEntry_kind = "ctor") then ((dtb__90).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__90, ((v_filterCtors mc0) dtb__91))) else ((v_filterCtors mc0) dtb__91))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 503 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 515 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 519 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 522 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 525 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 528 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 531 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 534 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 537 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 540 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 543 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingValueFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> ((Base_dCommon.v_bind (mc0 dtb__92)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportValuesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingValueFrom mc0) dtb__93) mc2)
  | dtb__94 -> ((Base_dCommon.v_bind (((v_modulesExportingValueFrom mc0) dtb__93) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__92; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__94)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingCtorFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> ((Base_dCommon.v_bind (mc0 dtb__95)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let found = ((v_findExportCtorsIn idx) mc2) in ((Base_dCommon.v_bind (((v_modulesExportingCtorFrom mc0) dtb__96) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__95; B_dData_dPair.f_Pair_second = (Obj.magic e) })) found)) more))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingTypeFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> ((Base_dCommon.v_bind (mc0 dtb__97)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportTypesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingTypeFrom mc0) dtb__98) mc2)
  | dtb__99 -> ((Base_dCommon.v_bind (((v_modulesExportingTypeFrom mc0) dtb__98) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__97; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__99)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__100 with
  | { B_dData_dPair.f_Pair_first = dtb__102; B_dData_dPair.f_Pair_second = dtb__103 } -> (if ((mc0).f_ExportEntry_target = (dtb__103).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__101) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (if ((v_sameTargetRest (B_dData_dPair.v_secondOf dtb__104)) dtb__105) then (Base_dDiag.C_Check_OkC (dtb__104)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 622 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__106))
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__107) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__107)) else ((v_rootOfName mc0) dtb__108))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u263 : string) (dtb_u_u266 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u267 : string) (dtb_u_u268 : string) (dtb_u_u269 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u270 : string B_dData_dList.t_List) -> (match dtb_u_u266 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u271, dtb_u_u272) -> (let dtb_u_u273 = ((v_modulePath dtb_u_u271) dtb_u_u267) in (Obj.repr ((fun (dtb_u_u278 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u263) dtb_u_u273) dtb_u_u278) in (if dtb_u_u281 then (if (if (v_isAppRoot dtb_u_u271) then (dtb_u_u267 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) dtb_u_u269) dtb_u_u270)) dtb_u_u278) else (if (((v_rootAllows dtb_u_u268) dtb_u_u271) dtb_u_u267) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u273; B_dData_dPair.f_Pair_second = dtb_u_u271 }, dtb_u_u269))) dtb_u_u270)) dtb_u_u278) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) dtb_u_u269) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u271), dtb_u_u270)))) dtb_u_u278))) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u263) dtb_u_u272) dtb_u_u267) dtb_u_u268) dtb_u_u269) dtb_u_u270)) dtb_u_u278)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u283 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb_u_u269); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse dtb_u_u270) } in (Obj.repr ((fun (dtb_u_u284 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u283))))
  | _ -> failwith "DT: impossible branch"
))
# 644 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u271, dtb_u_u272) -> (let dtb_u_u273 = ((v_modulePath dtb_u_u271) mc1) in (let dtb_u_u281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u273) _u_ueffTok) in (if dtb_u_u281 then (if (if (v_isAppRoot dtb_u_u271) then (mc1 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u272) mc1) mc2) mc3) mc4)) _u_ueffTok) else (if (((v_rootAllows mc2) dtb_u_u271) mc1) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u272) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u273; B_dData_dPair.f_Pair_second = dtb_u_u271 }, mc3))) mc4)) _u_ueffTok) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u272) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u271), mc4)))) _u_ueffTok))) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u272) mc1) mc2) mc3) mc4)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u283 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc3); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc4) } in dtb_u_u283)
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Loader/Modules.vuna"
let v_joinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 665 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dPair.v_secondOf candidate)))

# 669 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 672 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u289 : string) (dtb_u_u292 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u293 : string) (dtb_u_u294 : string) (dtb_u_u295 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u303 = (((((((v_collectModuleFiles_u_udirect dtb_u_u289) dtb_u_u292) dtb_u_u293) dtb_u_u294) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u300) in (let dtb_u_u304 = (B_dData_dPair.v_firstOf dtb_u_u303) in (let dtb_u_u305 = (B_dData_dPair.v_secondOf dtb_u_u303) in (let dtb_u_u307 = (let dtb_u_u309 = dtb_u_u304 in (match dtb_u_u309 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u310, dtb_u_u311) -> (match dtb_u_u311 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u310))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u293, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))) dtb_u_u293) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u305 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u293, (v_joinRootDirs dtb_u_u292)))) dtb_u_u293) (v_joinRootDirs dtb_u_u292)))
  | dtb_u_u312 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u295)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u293, (v__ujoinNames dtb_u_u305)))) dtb_u_u293) (v__ujoinNames dtb_u_u305)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u307))))))))

# 672 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u303 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u304 = (B_dData_dPair.v_firstOf dtb_u_u303) in (let dtb_u_u305 = (B_dData_dPair.v_secondOf dtb_u_u303) in (let dtb_u_u307 = (let dtb_u_u309 = dtb_u_u304 in (match dtb_u_u309 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u310, dtb_u_u311) -> (match dtb_u_u311 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u310))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u304))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u305 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v_joinRootDirs roots)))) name) (v_joinRootDirs roots)))
  | dtb_u_u312 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u305)))) name) (v__ujoinNames dtb_u_u305)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u307)))))

# 694 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__118; f_Module_modulePackageOf = dtb__119; f_Module_moduleImportsOf = dtb__120; f_Module_moduleImplicitImportsOf = dtb__121; f_Module_moduleDeclsOf = dtb__122; f_Module_moduleExportsOf = dtb__123; f_Module_moduleFixitiesOf = dtb__124; f_Module_moduleReexportsOf = dtb__125; f_Module_moduleOpaqueOf = dtb__126; f_Module_moduleExportIndexOf = dtb__127; f_Module_moduleFixFactsOf = dtb__128; f_Module_moduleHasInstances = dtb__129 } -> dtb__127
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__130, ((v_takeSegsLocal (mc0 - 1)) dtb__131))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (dtb__132).f_ExportEntry_target; B_dData_dPair.f_Pair_second = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 725 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134)) else ((v_dropFirst (mc0 - 1)) dtb__134))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__135 with
  | { f_Module_moduleNameOf = dtb__137; f_Module_modulePackageOf = dtb__138; f_Module_moduleImportsOf = dtb__139; f_Module_moduleImplicitImportsOf = dtb__140; f_Module_moduleDeclsOf = dtb__141; f_Module_moduleExportsOf = dtb__142; f_Module_moduleFixitiesOf = dtb__143; f_Module_moduleReexportsOf = dtb__144; f_Module_moduleOpaqueOf = dtb__145; f_Module_moduleExportIndexOf = dtb__146; f_Module_moduleFixFactsOf = dtb__147; f_Module_moduleHasInstances = dtb__148 } -> (if (dtb__137 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__137; f_Module_modulePackageOf = dtb__138; f_Module_moduleImportsOf = dtb__139; f_Module_moduleImplicitImportsOf = dtb__140; f_Module_moduleDeclsOf = dtb__141; f_Module_moduleExportsOf = dtb__142; f_Module_moduleFixitiesOf = dtb__143; f_Module_moduleReexportsOf = dtb__144; f_Module_moduleOpaqueOf = dtb__145; f_Module_moduleExportIndexOf = dtb__146; f_Module_moduleFixFactsOf = dtb__147; f_Module_moduleHasInstances = dtb__148 })) else ((v_findModule dtb__136) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDecls = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) name) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (match dtb__149 with
  | { f_Module_moduleNameOf = dtb__150; f_Module_modulePackageOf = dtb__151; f_Module_moduleImportsOf = dtb__152; f_Module_moduleImplicitImportsOf = dtb__153; f_Module_moduleDeclsOf = dtb__154; f_Module_moduleExportsOf = dtb__155; f_Module_moduleFixitiesOf = dtb__156; f_Module_moduleReexportsOf = dtb__157; f_Module_moduleOpaqueOf = dtb__158; f_Module_moduleExportIndexOf = dtb__159; f_Module_moduleFixFactsOf = dtb__160; f_Module_moduleHasInstances = dtb__161 } -> (Base_dDiag.C_Check_OkC (dtb__154))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 760 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if ((dtb__162).f_ExportEntry_kind = "ctor") then ((dtb__162).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__163))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 784 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((Frontend_dAst.v_ctorName dtb__164) = mc0) then true else ((v_anyCtorNamed mc0) dtb__165))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match dtb__166 with
  | Frontend_dAst.C_Decl_DData (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172, dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (if (if (((v_isMangled mc0) dtb__168) mc2) then ((v_anyCtorNamed mc3) dtb__171) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167))
  | Frontend_dAst.C_Decl_DRecord (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> (if (((v_isMangled mc0) dtb__178) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167))
  | Frontend_dAst.C_Decl_DAxiom (dtb__185, dtb__186, dtb__187) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | Frontend_dAst.C_Decl_DExtern (dtb__188, dtb__189, dtb__190, dtb__191) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | Frontend_dAst.C_Decl_DSig (dtb__192, dtb__193, dtb__194, dtb__195) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | Frontend_dAst.C_Decl_DFun (dtb__196, dtb__197, dtb__198, dtb__199) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | Frontend_dAst.C_Decl_DTrait (dtb__200, dtb__201, dtb__202, dtb__203, dtb__204) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | Frontend_dAst.C_Decl_DInstance (dtb__205, dtb__206, dtb__207, dtb__208) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__167)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 789 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__209)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__210))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 824 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__211; f_Module_modulePackageOf = dtb__212; f_Module_moduleImportsOf = dtb__213; f_Module_moduleImplicitImportsOf = dtb__214; f_Module_moduleDeclsOf = dtb__215; f_Module_moduleExportsOf = dtb__216; f_Module_moduleFixitiesOf = dtb__217; f_Module_moduleReexportsOf = dtb__218; f_Module_moduleOpaqueOf = dtb__219; f_Module_moduleExportIndexOf = dtb__220; f_Module_moduleFixFactsOf = dtb__221; f_Module_moduleHasInstances = dtb__222 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dPair.f_Pair_first = (v_moduleNameOf m); B_dData_dPair.f_Pair_second = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 697 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexFuel = (fun (fuel : int) (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findModule modules) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__223))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__223)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__224) -> (match dtb__224 with
  | { B_dData_dPair.f_Pair_first = dtb__225; B_dData_dPair.f_Pair_second = dtb__226 } -> ((((v_walkNamespaceIndexFuel (fuel - 1)) modules) dtb__225) ((v_dropFirst dtb__226) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 691 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexFuel (1 + (B_dData_dList.v_length segs))) modules) m) segs))

# 387 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> (((v_walkNamespaceIndex ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dContainer_dHashMap.v_toList tbl))) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 378 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 361 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_resolveModuleName modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> dtb__231
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOf = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) ((v_resolvedName modules) name)) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (match dtb__232 with
  | { f_Module_moduleNameOf = dtb__233; f_Module_modulePackageOf = dtb__234; f_Module_moduleImportsOf = dtb__235; f_Module_moduleImplicitImportsOf = dtb__236; f_Module_moduleDeclsOf = dtb__237; f_Module_moduleExportsOf = dtb__238; f_Module_moduleFixitiesOf = dtb__239; f_Module_moduleReexportsOf = dtb__240; f_Module_moduleOpaqueOf = dtb__241; f_Module_moduleExportIndexOf = dtb__242; f_Module_moduleFixFactsOf = dtb__243; f_Module_moduleHasInstances = dtb__244 } -> (Base_dDiag.C_Check_OkC (dtb__238))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 424 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (match dtb__245 with
  | { Frontend_dAst.f_Import_importName = dtb__247; Frontend_dAst.f_Import_importIsQualified = dtb__248; Frontend_dAst.f_Import_importAlias = dtb__249; Frontend_dAst.f_Import_importRef = dtb__250 } -> (match ((v_resolveModuleName mc0) dtb__247) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__247; Frontend_dAst.f_Import_importIsQualified = dtb__248; Frontend_dAst.f_Import_importAlias = dtb__249; Frontend_dAst.f_Import_importRef = dtb__250 }, ((v_normalizeImports mc0) dtb__246)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (if (dtb__251 = dtb__247) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__247; Frontend_dAst.f_Import_importIsQualified = dtb__248; Frontend_dAst.f_Import_importAlias = dtb__249; Frontend_dAst.f_Import_importRef = dtb__250 }, ((v_normalizeImports mc0) dtb__246))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__251; Frontend_dAst.f_Import_importIsQualified = dtb__248; Frontend_dAst.f_Import_importAlias = dtb__249; Frontend_dAst.f_Import_importRef = dtb__250 }, ((v_normalizeImports mc0) dtb__246))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModule = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) ((v_resolvedName modules) name)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (Base_dDiag.C_Check_OkC ((dtb__252).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> dtb__253
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((v_resolvedNameIn tbl) name)) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> (Base_dDiag.C_Check_OkC ((dtb__254).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValue = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 558 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 573 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtor = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 578 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 593 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 597 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingType = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 827 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 835 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module B_dData_dList.t_List) -> (((Loader_dClosure.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__255; f_Module_modulePackageOf = dtb__256; f_Module_moduleImportsOf = dtb__257; f_Module_moduleImplicitImportsOf = dtb__258; f_Module_moduleDeclsOf = dtb__259; f_Module_moduleExportsOf = dtb__260; f_Module_moduleFixitiesOf = dtb__261; f_Module_moduleReexportsOf = dtb__262; f_Module_moduleOpaqueOf = dtb__263; f_Module_moduleExportIndexOf = dtb__264; f_Module_moduleFixFactsOf = dtb__265; f_Module_moduleHasInstances = dtb__266 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (((v_rootAllows importerPkg) dtb__267) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__268; f_Module_modulePackageOf = dtb__269; f_Module_moduleImportsOf = dtb__270; f_Module_moduleImplicitImportsOf = dtb__271; f_Module_moduleDeclsOf = dtb__272; f_Module_moduleExportsOf = dtb__273; f_Module_moduleFixitiesOf = dtb__274; f_Module_moduleReexportsOf = dtb__275; f_Module_moduleOpaqueOf = dtb__276; f_Module_moduleExportIndexOf = dtb__277; f_Module_moduleFixFactsOf = dtb__278; f_Module_moduleHasInstances = dtb__279 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__280; f_Module_modulePackageOf = dtb__281; f_Module_moduleImportsOf = dtb__282; f_Module_moduleImplicitImportsOf = dtb__283; f_Module_moduleDeclsOf = dtb__284; f_Module_moduleExportsOf = dtb__285; f_Module_moduleFixitiesOf = dtb__286; f_Module_moduleReexportsOf = dtb__287; f_Module_moduleOpaqueOf = dtb__288; f_Module_moduleExportIndexOf = dtb__289; f_Module_moduleFixFactsOf = dtb__290; f_Module_moduleHasInstances = dtb__291 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__292; f_Module_modulePackageOf = dtb__293; f_Module_moduleImportsOf = dtb__294; f_Module_moduleImplicitImportsOf = dtb__295; f_Module_moduleDeclsOf = dtb__296; f_Module_moduleExportsOf = dtb__297; f_Module_moduleFixitiesOf = dtb__298; f_Module_moduleReexportsOf = dtb__299; f_Module_moduleOpaqueOf = dtb__300; f_Module_moduleExportIndexOf = dtb__301; f_Module_moduleFixFactsOf = dtb__302; f_Module_moduleHasInstances = dtb__303 } -> dtb__296
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (mods : t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 35 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__304; f_Module_modulePackageOf = dtb__305; f_Module_moduleImportsOf = dtb__306; f_Module_moduleImplicitImportsOf = dtb__307; f_Module_moduleDeclsOf = dtb__308; f_Module_moduleExportsOf = dtb__309; f_Module_moduleFixitiesOf = dtb__310; f_Module_moduleReexportsOf = dtb__311; f_Module_moduleOpaqueOf = dtb__312; f_Module_moduleExportIndexOf = dtb__313; f_Module_moduleFixFactsOf = dtb__314; f_Module_moduleHasInstances = dtb__315 } -> dtb__309
  | _ -> failwith "DT: impossible branch"
))

# 747 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (let mname = (v_moduleNameOf dtb__316) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__317) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__316)) then true else ((((v_anyModuleCtorTarget dtb__317) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 36 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__318; f_Module_modulePackageOf = dtb__319; f_Module_moduleImportsOf = dtb__320; f_Module_moduleImplicitImportsOf = dtb__321; f_Module_moduleDeclsOf = dtb__322; f_Module_moduleExportsOf = dtb__323; f_Module_moduleFixitiesOf = dtb__324; f_Module_moduleReexportsOf = dtb__325; f_Module_moduleOpaqueOf = dtb__326; f_Module_moduleExportIndexOf = dtb__327; f_Module_moduleFixFactsOf = dtb__328; f_Module_moduleHasInstances = dtb__329 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__330; f_Module_modulePackageOf = dtb__331; f_Module_moduleImportsOf = dtb__332; f_Module_moduleImplicitImportsOf = dtb__333; f_Module_moduleDeclsOf = dtb__334; f_Module_moduleExportsOf = dtb__335; f_Module_moduleFixitiesOf = dtb__336; f_Module_moduleReexportsOf = dtb__337; f_Module_moduleOpaqueOf = dtb__338; f_Module_moduleExportIndexOf = dtb__339; f_Module_moduleFixFactsOf = dtb__340; f_Module_moduleHasInstances = dtb__341 } -> dtb__337
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__342; f_Module_modulePackageOf = dtb__343; f_Module_moduleImportsOf = dtb__344; f_Module_moduleImplicitImportsOf = dtb__345; f_Module_moduleDeclsOf = dtb__346; f_Module_moduleExportsOf = dtb__347; f_Module_moduleFixitiesOf = dtb__348; f_Module_moduleReexportsOf = dtb__349; f_Module_moduleOpaqueOf = dtb__350; f_Module_moduleExportIndexOf = dtb__351; f_Module_moduleFixFactsOf = dtb__352; f_Module_moduleHasInstances = dtb__353 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__354; f_Module_modulePackageOf = dtb__355; f_Module_moduleImportsOf = dtb__356; f_Module_moduleImplicitImportsOf = dtb__357; f_Module_moduleDeclsOf = dtb__358; f_Module_moduleExportsOf = dtb__359; f_Module_moduleFixitiesOf = dtb__360; f_Module_moduleReexportsOf = dtb__361; f_Module_moduleOpaqueOf = dtb__362; f_Module_moduleExportIndexOf = dtb__363; f_Module_moduleFixFactsOf = dtb__364; f_Module_moduleHasInstances = dtb__365 } -> dtb__363
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__366; f_Module_modulePackageOf = dtb__367; f_Module_moduleImportsOf = dtb__368; f_Module_moduleImplicitImportsOf = dtb__369; f_Module_moduleDeclsOf = dtb__370; f_Module_moduleExportsOf = dtb__371; f_Module_moduleFixitiesOf = dtb__372; f_Module_moduleReexportsOf = dtb__373; f_Module_moduleOpaqueOf = dtb__374; f_Module_moduleExportIndexOf = dtb__375; f_Module_moduleFixFactsOf = dtb__376; f_Module_moduleHasInstances = dtb__377 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__378; f_Module_modulePackageOf = dtb__379; f_Module_moduleImportsOf = dtb__380; f_Module_moduleImplicitImportsOf = dtb__381; f_Module_moduleDeclsOf = dtb__382; f_Module_moduleExportsOf = dtb__383; f_Module_moduleFixitiesOf = dtb__384; f_Module_moduleReexportsOf = dtb__385; f_Module_moduleOpaqueOf = dtb__386; f_Module_moduleExportIndexOf = dtb__387; f_Module_moduleFixFactsOf = dtb__388; f_Module_moduleHasInstances = dtb__389 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__390; f_Project_projectEntryImports = dtb__391; f_Project_projectImplicitImports = dtb__392; f_Project_projectModules = dtb__393; f_Project_projectEntryPkg = dtb__394; f_Project_projectEntryFixities = dtb__395; f_Project_projectEntryName = dtb__396; f_Project_projectEntryModule = dtb__397; f_Project_projectEntryFacts = dtb__398 } -> dtb__390
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__399; f_Project_projectEntryImports = dtb__400; f_Project_projectImplicitImports = dtb__401; f_Project_projectModules = dtb__402; f_Project_projectEntryPkg = dtb__403; f_Project_projectEntryFixities = dtb__404; f_Project_projectEntryName = dtb__405; f_Project_projectEntryModule = dtb__406; f_Project_projectEntryFacts = dtb__407 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__408; f_Project_projectEntryImports = dtb__409; f_Project_projectImplicitImports = dtb__410; f_Project_projectModules = dtb__411; f_Project_projectEntryPkg = dtb__412; f_Project_projectEntryFixities = dtb__413; f_Project_projectEntryName = dtb__414; f_Project_projectEntryModule = dtb__415; f_Project_projectEntryFacts = dtb__416 } -> dtb__410
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__417; f_Project_projectEntryImports = dtb__418; f_Project_projectImplicitImports = dtb__419; f_Project_projectModules = dtb__420; f_Project_projectEntryPkg = dtb__421; f_Project_projectEntryFixities = dtb__422; f_Project_projectEntryName = dtb__423; f_Project_projectEntryModule = dtb__424; f_Project_projectEntryFacts = dtb__425 } -> dtb__420
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__426; f_Project_projectEntryImports = dtb__427; f_Project_projectImplicitImports = dtb__428; f_Project_projectModules = dtb__429; f_Project_projectEntryPkg = dtb__430; f_Project_projectEntryFixities = dtb__431; f_Project_projectEntryName = dtb__432; f_Project_projectEntryModule = dtb__433; f_Project_projectEntryFacts = dtb__434 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__435; f_Project_projectEntryImports = dtb__436; f_Project_projectImplicitImports = dtb__437; f_Project_projectModules = dtb__438; f_Project_projectEntryPkg = dtb__439; f_Project_projectEntryFixities = dtb__440; f_Project_projectEntryName = dtb__441; f_Project_projectEntryModule = dtb__442; f_Project_projectEntryFacts = dtb__443 } -> dtb__440
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__444; f_Project_projectEntryImports = dtb__445; f_Project_projectImplicitImports = dtb__446; f_Project_projectModules = dtb__447; f_Project_projectEntryPkg = dtb__448; f_Project_projectEntryFixities = dtb__449; f_Project_projectEntryName = dtb__450; f_Project_projectEntryModule = dtb__451; f_Project_projectEntryFacts = dtb__452 } -> dtb__450
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryModule = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__453; f_Project_projectEntryImports = dtb__454; f_Project_projectImplicitImports = dtb__455; f_Project_projectModules = dtb__456; f_Project_projectEntryPkg = dtb__457; f_Project_projectEntryFixities = dtb__458; f_Project_projectEntryName = dtb__459; f_Project_projectEntryModule = dtb__460; f_Project_projectEntryFacts = dtb__461 } -> dtb__460
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__462; f_Project_projectEntryImports = dtb__463; f_Project_projectImplicitImports = dtb__464; f_Project_projectModules = dtb__465; f_Project_projectEntryPkg = dtb__466; f_Project_projectEntryFixities = dtb__467; f_Project_projectEntryName = dtb__468; f_Project_projectEntryModule = dtb__469; f_Project_projectEntryFacts = dtb__470 } -> dtb__470
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__471; f_Namespaces_nsCtors = dtb__472; f_Namespaces_nsTypes = dtb__473; f_Namespaces_nsValueSet = dtb__474; f_Namespaces_nsCtorSet = dtb__475; f_Namespaces_nsTypeSet = dtb__476; f_Namespaces_nsCtorCands = dtb__477; f_Namespaces_nsModuleTbl = dtb__478; f_Namespaces_nsOpenNames = dtb__479; f_Namespaces_nsRelease = dtb__480 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__481; f_Namespaces_nsCtors = dtb__482; f_Namespaces_nsTypes = dtb__483; f_Namespaces_nsValueSet = dtb__484; f_Namespaces_nsCtorSet = dtb__485; f_Namespaces_nsTypeSet = dtb__486; f_Namespaces_nsCtorCands = dtb__487; f_Namespaces_nsModuleTbl = dtb__488; f_Namespaces_nsOpenNames = dtb__489; f_Namespaces_nsRelease = dtb__490 } -> dtb__482
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__491; f_Namespaces_nsCtors = dtb__492; f_Namespaces_nsTypes = dtb__493; f_Namespaces_nsValueSet = dtb__494; f_Namespaces_nsCtorSet = dtb__495; f_Namespaces_nsTypeSet = dtb__496; f_Namespaces_nsCtorCands = dtb__497; f_Namespaces_nsModuleTbl = dtb__498; f_Namespaces_nsOpenNames = dtb__499; f_Namespaces_nsRelease = dtb__500 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__501; f_Namespaces_nsCtors = dtb__502; f_Namespaces_nsTypes = dtb__503; f_Namespaces_nsValueSet = dtb__504; f_Namespaces_nsCtorSet = dtb__505; f_Namespaces_nsTypeSet = dtb__506; f_Namespaces_nsCtorCands = dtb__507; f_Namespaces_nsModuleTbl = dtb__508; f_Namespaces_nsOpenNames = dtb__509; f_Namespaces_nsRelease = dtb__510 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__511; f_Namespaces_nsCtors = dtb__512; f_Namespaces_nsTypes = dtb__513; f_Namespaces_nsValueSet = dtb__514; f_Namespaces_nsCtorSet = dtb__515; f_Namespaces_nsTypeSet = dtb__516; f_Namespaces_nsCtorCands = dtb__517; f_Namespaces_nsModuleTbl = dtb__518; f_Namespaces_nsOpenNames = dtb__519; f_Namespaces_nsRelease = dtb__520 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__521; f_Namespaces_nsCtors = dtb__522; f_Namespaces_nsTypes = dtb__523; f_Namespaces_nsValueSet = dtb__524; f_Namespaces_nsCtorSet = dtb__525; f_Namespaces_nsTypeSet = dtb__526; f_Namespaces_nsCtorCands = dtb__527; f_Namespaces_nsModuleTbl = dtb__528; f_Namespaces_nsOpenNames = dtb__529; f_Namespaces_nsRelease = dtb__530 } -> dtb__526
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__531; f_Namespaces_nsCtors = dtb__532; f_Namespaces_nsTypes = dtb__533; f_Namespaces_nsValueSet = dtb__534; f_Namespaces_nsCtorSet = dtb__535; f_Namespaces_nsTypeSet = dtb__536; f_Namespaces_nsCtorCands = dtb__537; f_Namespaces_nsModuleTbl = dtb__538; f_Namespaces_nsOpenNames = dtb__539; f_Namespaces_nsRelease = dtb__540 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__541; f_Namespaces_nsCtors = dtb__542; f_Namespaces_nsTypes = dtb__543; f_Namespaces_nsValueSet = dtb__544; f_Namespaces_nsCtorSet = dtb__545; f_Namespaces_nsTypeSet = dtb__546; f_Namespaces_nsCtorCands = dtb__547; f_Namespaces_nsModuleTbl = dtb__548; f_Namespaces_nsOpenNames = dtb__549; f_Namespaces_nsRelease = dtb__550 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__551; f_Namespaces_nsCtors = dtb__552; f_Namespaces_nsTypes = dtb__553; f_Namespaces_nsValueSet = dtb__554; f_Namespaces_nsCtorSet = dtb__555; f_Namespaces_nsTypeSet = dtb__556; f_Namespaces_nsCtorCands = dtb__557; f_Namespaces_nsModuleTbl = dtb__558; f_Namespaces_nsOpenNames = dtb__559; f_Namespaces_nsRelease = dtb__560 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__561; f_Namespaces_nsCtors = dtb__562; f_Namespaces_nsTypes = dtb__563; f_Namespaces_nsValueSet = dtb__564; f_Namespaces_nsCtorSet = dtb__565; f_Namespaces_nsTypeSet = dtb__566; f_Namespaces_nsCtorCands = dtb__567; f_Namespaces_nsModuleTbl = dtb__568; f_Namespaces_nsOpenNames = dtb__569; f_Namespaces_nsRelease = dtb__570 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__571; f_ExportEntry_public = dtb__572; f_ExportEntry_target = dtb__573; f_ExportEntry_parent = dtb__574 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__575; f_ExportEntry_public = dtb__576; f_ExportEntry_target = dtb__577; f_ExportEntry_parent = dtb__578 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__579; f_ExportEntry_public = dtb__580; f_ExportEntry_target = dtb__581; f_ExportEntry_parent = dtb__582 } -> dtb__581
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__583; f_ExportEntry_public = dtb__584; f_ExportEntry_target = dtb__585; f_ExportEntry_parent = dtb__586 } -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__587; f_ExportRef_refTarget = dtb__588; f_ExportRef_refParent = dtb__589 } -> dtb__587
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__590; f_ExportRef_refTarget = dtb__591; f_ExportRef_refParent = dtb__592 } -> dtb__591
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__593; f_ExportRef_refTarget = dtb__594; f_ExportRef_refParent = dtb__595 } -> dtb__595
  | _ -> failwith "DT: impossible branch"
))
