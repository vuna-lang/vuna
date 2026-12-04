open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Module_moduleExportsOf : t_ExportEntry B_dData_dList.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Module_moduleReexportsOf : string B_dData_dList.t_List; f_Module_moduleOpaqueOf : string B_dData_dList.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts; f_Module_moduleHasInstances : bool }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectModules : t_Module B_dData_dList.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Project_projectEntryName : string; f_Project_projectEntryModule : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string B_dData_dList.t_List; f_Namespaces_nsCtors : string B_dData_dList.t_List; f_Namespaces_nsTypes : string B_dData_dList.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string B_dData_dList.t_List; f_Namespaces_nsOpenIdx : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Namespaces_nsRelease : bool; f_Namespaces_nsPackage : string }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 112 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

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

# 125 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__29) then true else (Frontend_dLexer.v_isDigit dtb__29)) then (v_allIdentChars dtb__30) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (B_dData_dList.dtp_unpack seg) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (Frontend_dLexer.v_isUpperChar dtb__31) then (v_allIdentChars dtb__32) else false)
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (v_validSegment dtb__33) then (match dtb__34 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__34)
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dSource.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__35 -> (v_allSegmentsValid dtb__35)
))

# 153 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleName = "Main"

# 158 "Vuna/Compiler/Loader/Modules.vuna"
let v_isEntryModulePath = (fun (path : string) -> (let nd_uscrut1 = (B_dData_dList.v_reverse ((Base_dSource.v_splitOnChar 47) path)) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if (dtb__36 = "Main.vuna") then (match dtb__37 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = "app") then true else false)
  | _ -> false
) else false)
  | _ -> false
)))

# 165 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleOfPath = (fun (path : string) -> (if (v_isEntryModulePath path) then v_entryModuleName else ""))

# 169 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppRoot = (fun (root : Frontend_dPackages_dPkg.t_Root) -> (match (Frontend_dPackages_dPkg.v_rootKind root) with
  | Frontend_dPackages_dPkg.C_RootKind_RootApp -> true
  | Frontend_dPackages_dPkg.C_RootKind_RootLib -> false
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppSourcePath = (fun (path : string) -> ((B_dData_dList.v_memName "app") ((Base_dSource.v_splitOnChar 47) path)))

# 180 "Vuna/Compiler/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 198 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 195 "Vuna/Compiler/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 184 "Vuna/Compiler/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 211 "Vuna/Compiler/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 214 "Vuna/Compiler/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 218 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 234 "Vuna/Compiler/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (dtb__40 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> dtb__42
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 254 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (match (dtb__45).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__46)
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (if (v_validSegment dtb__47) then (v_checkImportAliasSyntax dtb__46) else ((Base_dDiag.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__45))) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_InvalidModuleAlias (dtb__47))) dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Loader/Modules.vuna"
let v_validateImports = (fun (_ulabel : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_checkImportAliasSyntax imports))

# 269 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (dtb__48).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__49) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__48), (v_openModuleNamesAll dtb__49))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 278 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (if ((Frontend_dAst.v_importName dtb__50) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__50))) else (match (dtb__50).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (if (dtb__52 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__50))) else ((v_findImportModule dtb__51) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__51) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (let prefix = (match (dtb__53).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> dtb__55
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__53).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__53))) else ((v_importByPrefix dtb__54) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__56, dtb__57, dtb__58) -> ((v_importByPrefix mc0) dtb__56)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__59, dtb__60) -> ((v_importByPrefix mc0) dtb__59)
  | Frontend_dAst.C_ExportItem_XBare (dtb__61, dtb__62) -> ((v_importByPrefix mc0) dtb__61)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 293 "Vuna/Compiler/Loader/Modules.vuna"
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

# 290 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (((v_reexportedImportNamesGo imports) items) B_dData_dList.C_List_Nil))

# 340 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (match dtb__73 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__74; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__75; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__76; Frontend_dAst.f_ModDecl_modDeclExports = dtb__77; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__78; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__79; Frontend_dAst.f_ModDecl_modDeclRef = dtb__80 } -> (if dtb__75 then ((v_reexportedImportNames mc0) dtb__76) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 345 "Vuna/Compiler/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List_Nil -> dtb__81
  | _ -> (String.concat "" [dtb__81; ", "; (v__ujoinNames dtb__82)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiag.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 462 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> dtb__83
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (let tail = ((v_exportIndexOfGo dtb__85) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__84).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__84, ((v_entriesByName (dtb__84).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 485 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIdxOpt = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__86).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 492 "Vuna/Compiler/Loader/Modules.vuna"
let v_openIndicesOf = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_moduleExportIdxOpt tbl) n) })) names))

# 496 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (if (if ((B_dData_dList.v_memName (dtb__87).f_ExportEntry_kind) mc0) then ((dtb__87).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__87)) else (((v_lookupExport mc0) mc1) dtb__88))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 514 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if ((B_dData_dList.v_memName (dtb__89).f_ExportEntry_kind) mc0) then ((dtb__89).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__89, (((v_filterKinds mc0) mc1) dtb__90))) else (((v_filterKinds mc0) mc1) dtb__90))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 508 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 511 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 522 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 530 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (if ((dtb__91).f_ExportEntry_kind = "ctor") then ((dtb__91).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__91, ((v_filterCtors mc0) dtb__92))) else ((v_filterCtors mc0) dtb__92))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 538 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 542 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 545 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 548 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 551 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 554 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 557 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 560 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 563 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 568 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingFromIdx = (fun (mc0 : ((string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (string) -> t_ExportEntry B_dData_dList.t_List) (mc1 : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (match dtb__93 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__95; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 } -> (match dtb__96 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule dtb__95)
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (match ((mc0 dtb__97) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingFromIdx mc0) dtb__94) mc2)
  | dtb__98 -> ((Base_dCommon.v_bind (((v_modulesExportingFromIdx mc0) dtb__94) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__95; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__98)) more)))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportValuesIn) idxs) name))

# 585 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportCtorsIn) idxs) name))

# 588 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportTypesIn) idxs) name))

# 592 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingValueFromIdx ((v_openIndicesOf tbl) names)) name))

# 595 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingCtorFromIdx ((v_openIndicesOf tbl) names)) name))

# 598 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingTypeFromIdx ((v_openIndicesOf tbl) names)) name))

# 602 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (match dtb__99 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__102 } -> (if ((mc0).f_ExportEntry_target = (dtb__102).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__100) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (if ((v_sameTargetRest (B_dData_dTuple_dOps.v_secondOf dtb__103)) dtb__104) then (Base_dDiag.C_Check_OkC (dtb__103)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 622 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__105))
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__106) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__106)) else ((v_rootOfName mc0) dtb__107))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u268 : string) (dtb_u_u271 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u272 : string) (dtb_u_u273 : string) (dtb_u_u274 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u275 : string B_dData_dList.t_List) -> (match dtb_u_u271 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u276, dtb_u_u277) -> (let dtb_u_u278 = ((v_modulePath dtb_u_u276) dtb_u_u272) in (Obj.repr ((fun (dtb_u_u283 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u286 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u268) dtb_u_u278) dtb_u_u283) in (if dtb_u_u286 then (if (if (v_isAppRoot dtb_u_u276) then (dtb_u_u272 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u268) dtb_u_u277) dtb_u_u272) dtb_u_u273) dtb_u_u274) dtb_u_u275)) dtb_u_u283) else (if (((v_rootAllows dtb_u_u273) dtb_u_u276) dtb_u_u272) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u268) dtb_u_u277) dtb_u_u272) dtb_u_u273) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u278; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u276 }, dtb_u_u274))) dtb_u_u275)) dtb_u_u283) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u268) dtb_u_u277) dtb_u_u272) dtb_u_u273) dtb_u_u274) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u276), dtb_u_u275)))) dtb_u_u283))) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u268) dtb_u_u277) dtb_u_u272) dtb_u_u273) dtb_u_u274) dtb_u_u275)) dtb_u_u283)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u288 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb_u_u274); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb_u_u275) } in (Obj.repr ((fun (dtb_u_u289 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u288))))
  | _ -> failwith "DT: impossible branch"
))
# 644 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u276, dtb_u_u277) -> (let dtb_u_u278 = ((v_modulePath dtb_u_u276) mc1) in (let dtb_u_u286 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u278) _u_ueffTok) in (if dtb_u_u286 then (if (if (v_isAppRoot dtb_u_u276) then (mc1 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u277) mc1) mc2) mc3) mc4)) _u_ueffTok) else (if (((v_rootAllows mc2) dtb_u_u276) mc1) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u277) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u278; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u276 }, mc3))) mc4)) _u_ueffTok) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u277) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u276), mc4)))) _u_ueffTok))) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u277) mc1) mc2) mc3) mc4)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u288 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc4) } in dtb_u_u288)
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Loader/Modules.vuna"
let v_joinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 665 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dTuple_dOps.v_secondOf candidate)))

# 669 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 672 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u294 : string) (dtb_u_u297 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u298 : string) (dtb_u_u299 : string) (dtb_u_u300 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u305 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u308 = (((((((v_collectModuleFiles_u_udirect dtb_u_u294) dtb_u_u297) dtb_u_u298) dtb_u_u299) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u305) in (let dtb_u_u309 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u308) in (let dtb_u_u310 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u308) in (let dtb_u_u312 = (let dtb_u_u314 = dtb_u_u309 in (match dtb_u_u314 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u315, dtb_u_u316) -> (match dtb_u_u316 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u315))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u300)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u298, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u309))))) dtb_u_u298) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u309))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u310 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u300)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u298, (v_joinRootDirs dtb_u_u297)))) dtb_u_u298) (v_joinRootDirs dtb_u_u297)))
  | dtb_u_u317 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u300)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u298, (v__ujoinNames dtb_u_u310)))) dtb_u_u298) (v__ujoinNames dtb_u_u310)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u312))))))))

# 672 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u308 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u309 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u308) in (let dtb_u_u310 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u308) in (let dtb_u_u312 = (let dtb_u_u314 = dtb_u_u309 in (match dtb_u_u314 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u315, dtb_u_u316) -> (match dtb_u_u316 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u315))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u309))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u309))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u310 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v_joinRootDirs roots)))) name) (v_joinRootDirs roots)))
  | dtb_u_u317 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u310)))) name) (v__ujoinNames dtb_u_u310)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u312)))))

# 698 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__117; f_Module_modulePackageOf = dtb__118; f_Module_moduleImportsOf = dtb__119; f_Module_moduleImplicitImportsOf = dtb__120; f_Module_moduleDeclsOf = dtb__121; f_Module_moduleExportsOf = dtb__122; f_Module_moduleFixitiesOf = dtb__123; f_Module_moduleReexportsOf = dtb__124; f_Module_moduleOpaqueOf = dtb__125; f_Module_moduleExportIndexOf = dtb__126; f_Module_moduleFixFactsOf = dtb__127; f_Module_moduleHasInstances = dtb__128 } -> dtb__126
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__129, ((v_takeSegsLocal (mc0 - 1)) dtb__130))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__131).f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 729 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133)) else ((v_dropFirst (mc0 - 1)) dtb__133))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match dtb__134 with
  | { f_Module_moduleNameOf = dtb__136; f_Module_modulePackageOf = dtb__137; f_Module_moduleImportsOf = dtb__138; f_Module_moduleImplicitImportsOf = dtb__139; f_Module_moduleDeclsOf = dtb__140; f_Module_moduleExportsOf = dtb__141; f_Module_moduleFixitiesOf = dtb__142; f_Module_moduleReexportsOf = dtb__143; f_Module_moduleOpaqueOf = dtb__144; f_Module_moduleExportIndexOf = dtb__145; f_Module_moduleFixFactsOf = dtb__146; f_Module_moduleHasInstances = dtb__147 } -> (if (dtb__136 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__136; f_Module_modulePackageOf = dtb__137; f_Module_moduleImportsOf = dtb__138; f_Module_moduleImplicitImportsOf = dtb__139; f_Module_moduleDeclsOf = dtb__140; f_Module_moduleExportsOf = dtb__141; f_Module_moduleFixitiesOf = dtb__142; f_Module_moduleReexportsOf = dtb__143; f_Module_moduleOpaqueOf = dtb__144; f_Module_moduleExportIndexOf = dtb__145; f_Module_moduleFixFactsOf = dtb__146; f_Module_moduleHasInstances = dtb__147 })) else ((v_findModule dtb__135) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 764 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (if (if ((dtb__148).f_ExportEntry_kind = "ctor") then ((dtb__148).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__149))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> (if ((Frontend_dAst.v_ctorName dtb__150) = mc0) then true else ((v_anyCtorNamed mc0) dtb__151))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__152 with
  | Frontend_dAst.C_Decl_DData (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163) -> (if (if (((v_isMangled mc0) dtb__154) mc2) then ((v_anyCtorNamed mc3) dtb__157) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153))
  | Frontend_dAst.C_Decl_DRecord (dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170) -> (if (((v_isMangled mc0) dtb__164) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153))
  | Frontend_dAst.C_Decl_DAxiom (dtb__171, dtb__172, dtb__173) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | Frontend_dAst.C_Decl_DExtern (dtb__174, dtb__175, dtb__176, dtb__177) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | Frontend_dAst.C_Decl_DSig (dtb__178, dtb__179, dtb__180, dtb__181) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | Frontend_dAst.C_Decl_DFun (dtb__182, dtb__183, dtb__184, dtb__185) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | Frontend_dAst.C_Decl_DClass (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | Frontend_dAst.C_Decl_DInstance (dtb__191, dtb__192, dtb__193, dtb__194) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__153)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 799 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 793 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__195)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__196))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 828 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__197; f_Module_modulePackageOf = dtb__198; f_Module_moduleImportsOf = dtb__199; f_Module_moduleImplicitImportsOf = dtb__200; f_Module_moduleDeclsOf = dtb__201; f_Module_moduleExportsOf = dtb__202; f_Module_moduleFixitiesOf = dtb__203; f_Module_moduleReexportsOf = dtb__204; f_Module_moduleOpaqueOf = dtb__205; f_Module_moduleExportIndexOf = dtb__206; f_Module_moduleFixFactsOf = dtb__207; f_Module_moduleHasInstances = dtb__208 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_moduleNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 701 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexInFuel = (fun (fuel : int) (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__209))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__209)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (match dtb__210 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> ((((v_walkNamespaceIndexInFuel (fuel - 1)) tbl) dtb__211) ((v_dropFirst dtb__212) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 695 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndexIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexInFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 407 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> (((v_walkNamespaceIndexIn tbl) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 385 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (B_dData_dMaybe.C_Maybe_Just (dtb__215))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__216) tbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (Base_dDiag.C_Check_OkC ((dtb__217).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__218) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (Base_dDiag.C_Check_OkC ((dtb__219).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (((v_walkNamespaceIndexIn (v_moduleTblOf modules)) m) segs))

# 418 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 368 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | { Frontend_dAst.f_Import_importName = dtb__224; Frontend_dAst.f_Import_importIsQualified = dtb__225; Frontend_dAst.f_Import_importAlias = dtb__226; Frontend_dAst.f_Import_importRef = dtb__227 } -> (match ((v_resolveModuleName mc0) dtb__224) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__224; Frontend_dAst.f_Import_importIsQualified = dtb__225; Frontend_dAst.f_Import_importAlias = dtb__226; Frontend_dAst.f_Import_importRef = dtb__227 }, ((v_normalizeImports mc0) dtb__223)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (if (dtb__228 = dtb__224) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__224; Frontend_dAst.f_Import_importIsQualified = dtb__225; Frontend_dAst.f_Import_importAlias = dtb__226; Frontend_dAst.f_Import_importRef = dtb__227 }, ((v_normalizeImports mc0) dtb__223))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__228; Frontend_dAst.f_Import_importIsQualified = dtb__225; Frontend_dAst.f_Import_importAlias = dtb__226; Frontend_dAst.f_Import_importRef = dtb__227 }, ((v_normalizeImports mc0) dtb__223))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 831 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 839 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module B_dData_dList.t_List) -> (((Loader_dClosure.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__229; f_Module_modulePackageOf = dtb__230; f_Module_moduleImportsOf = dtb__231; f_Module_moduleImplicitImportsOf = dtb__232; f_Module_moduleDeclsOf = dtb__233; f_Module_moduleExportsOf = dtb__234; f_Module_moduleFixitiesOf = dtb__235; f_Module_moduleReexportsOf = dtb__236; f_Module_moduleOpaqueOf = dtb__237; f_Module_moduleExportIndexOf = dtb__238; f_Module_moduleFixFactsOf = dtb__239; f_Module_moduleHasInstances = dtb__240 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (((v_rootAllows importerPkg) dtb__241) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__242; f_Module_modulePackageOf = dtb__243; f_Module_moduleImportsOf = dtb__244; f_Module_moduleImplicitImportsOf = dtb__245; f_Module_moduleDeclsOf = dtb__246; f_Module_moduleExportsOf = dtb__247; f_Module_moduleFixitiesOf = dtb__248; f_Module_moduleReexportsOf = dtb__249; f_Module_moduleOpaqueOf = dtb__250; f_Module_moduleExportIndexOf = dtb__251; f_Module_moduleFixFactsOf = dtb__252; f_Module_moduleHasInstances = dtb__253 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__254; f_Module_modulePackageOf = dtb__255; f_Module_moduleImportsOf = dtb__256; f_Module_moduleImplicitImportsOf = dtb__257; f_Module_moduleDeclsOf = dtb__258; f_Module_moduleExportsOf = dtb__259; f_Module_moduleFixitiesOf = dtb__260; f_Module_moduleReexportsOf = dtb__261; f_Module_moduleOpaqueOf = dtb__262; f_Module_moduleExportIndexOf = dtb__263; f_Module_moduleFixFactsOf = dtb__264; f_Module_moduleHasInstances = dtb__265 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__266; f_Module_modulePackageOf = dtb__267; f_Module_moduleImportsOf = dtb__268; f_Module_moduleImplicitImportsOf = dtb__269; f_Module_moduleDeclsOf = dtb__270; f_Module_moduleExportsOf = dtb__271; f_Module_moduleFixitiesOf = dtb__272; f_Module_moduleReexportsOf = dtb__273; f_Module_moduleOpaqueOf = dtb__274; f_Module_moduleExportIndexOf = dtb__275; f_Module_moduleFixFactsOf = dtb__276; f_Module_moduleHasInstances = dtb__277 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (Base_dDiag.C_Check_OkC ((v_moduleDeclsOf dtb__278)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 843 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (mods : t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 35 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__279; f_Module_modulePackageOf = dtb__280; f_Module_moduleImportsOf = dtb__281; f_Module_moduleImplicitImportsOf = dtb__282; f_Module_moduleDeclsOf = dtb__283; f_Module_moduleExportsOf = dtb__284; f_Module_moduleFixitiesOf = dtb__285; f_Module_moduleReexportsOf = dtb__286; f_Module_moduleOpaqueOf = dtb__287; f_Module_moduleExportIndexOf = dtb__288; f_Module_moduleFixFactsOf = dtb__289; f_Module_moduleHasInstances = dtb__290 } -> dtb__284
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOfIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (Base_dDiag.C_Check_OkC ((v_moduleExportsOf dtb__291)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (let mname = (v_moduleNameOf dtb__292) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__293) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__292)) then true else ((((v_anyModuleCtorTarget dtb__293) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 36 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__294; f_Module_modulePackageOf = dtb__295; f_Module_moduleImportsOf = dtb__296; f_Module_moduleImplicitImportsOf = dtb__297; f_Module_moduleDeclsOf = dtb__298; f_Module_moduleExportsOf = dtb__299; f_Module_moduleFixitiesOf = dtb__300; f_Module_moduleReexportsOf = dtb__301; f_Module_moduleOpaqueOf = dtb__302; f_Module_moduleExportIndexOf = dtb__303; f_Module_moduleFixFactsOf = dtb__304; f_Module_moduleHasInstances = dtb__305 } -> dtb__300
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__306; f_Module_modulePackageOf = dtb__307; f_Module_moduleImportsOf = dtb__308; f_Module_moduleImplicitImportsOf = dtb__309; f_Module_moduleDeclsOf = dtb__310; f_Module_moduleExportsOf = dtb__311; f_Module_moduleFixitiesOf = dtb__312; f_Module_moduleReexportsOf = dtb__313; f_Module_moduleOpaqueOf = dtb__314; f_Module_moduleExportIndexOf = dtb__315; f_Module_moduleFixFactsOf = dtb__316; f_Module_moduleHasInstances = dtb__317 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__318; f_Module_modulePackageOf = dtb__319; f_Module_moduleImportsOf = dtb__320; f_Module_moduleImplicitImportsOf = dtb__321; f_Module_moduleDeclsOf = dtb__322; f_Module_moduleExportsOf = dtb__323; f_Module_moduleFixitiesOf = dtb__324; f_Module_moduleReexportsOf = dtb__325; f_Module_moduleOpaqueOf = dtb__326; f_Module_moduleExportIndexOf = dtb__327; f_Module_moduleFixFactsOf = dtb__328; f_Module_moduleHasInstances = dtb__329 } -> dtb__326
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__330; f_Module_modulePackageOf = dtb__331; f_Module_moduleImportsOf = dtb__332; f_Module_moduleImplicitImportsOf = dtb__333; f_Module_moduleDeclsOf = dtb__334; f_Module_moduleExportsOf = dtb__335; f_Module_moduleFixitiesOf = dtb__336; f_Module_moduleReexportsOf = dtb__337; f_Module_moduleOpaqueOf = dtb__338; f_Module_moduleExportIndexOf = dtb__339; f_Module_moduleFixFactsOf = dtb__340; f_Module_moduleHasInstances = dtb__341 } -> dtb__339
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__342; f_Module_modulePackageOf = dtb__343; f_Module_moduleImportsOf = dtb__344; f_Module_moduleImplicitImportsOf = dtb__345; f_Module_moduleDeclsOf = dtb__346; f_Module_moduleExportsOf = dtb__347; f_Module_moduleFixitiesOf = dtb__348; f_Module_moduleReexportsOf = dtb__349; f_Module_moduleOpaqueOf = dtb__350; f_Module_moduleExportIndexOf = dtb__351; f_Module_moduleFixFactsOf = dtb__352; f_Module_moduleHasInstances = dtb__353 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__354; f_Module_modulePackageOf = dtb__355; f_Module_moduleImportsOf = dtb__356; f_Module_moduleImplicitImportsOf = dtb__357; f_Module_moduleDeclsOf = dtb__358; f_Module_moduleExportsOf = dtb__359; f_Module_moduleFixitiesOf = dtb__360; f_Module_moduleReexportsOf = dtb__361; f_Module_moduleOpaqueOf = dtb__362; f_Module_moduleExportIndexOf = dtb__363; f_Module_moduleFixFactsOf = dtb__364; f_Module_moduleHasInstances = dtb__365 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__366; f_Project_projectEntryImports = dtb__367; f_Project_projectImplicitImports = dtb__368; f_Project_projectModules = dtb__369; f_Project_projectEntryPkg = dtb__370; f_Project_projectEntryFixities = dtb__371; f_Project_projectEntryName = dtb__372; f_Project_projectEntryModule = dtb__373; f_Project_projectEntryFacts = dtb__374 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__375; f_Project_projectEntryImports = dtb__376; f_Project_projectImplicitImports = dtb__377; f_Project_projectModules = dtb__378; f_Project_projectEntryPkg = dtb__379; f_Project_projectEntryFixities = dtb__380; f_Project_projectEntryName = dtb__381; f_Project_projectEntryModule = dtb__382; f_Project_projectEntryFacts = dtb__383 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__384; f_Project_projectEntryImports = dtb__385; f_Project_projectImplicitImports = dtb__386; f_Project_projectModules = dtb__387; f_Project_projectEntryPkg = dtb__388; f_Project_projectEntryFixities = dtb__389; f_Project_projectEntryName = dtb__390; f_Project_projectEntryModule = dtb__391; f_Project_projectEntryFacts = dtb__392 } -> dtb__386
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__393; f_Project_projectEntryImports = dtb__394; f_Project_projectImplicitImports = dtb__395; f_Project_projectModules = dtb__396; f_Project_projectEntryPkg = dtb__397; f_Project_projectEntryFixities = dtb__398; f_Project_projectEntryName = dtb__399; f_Project_projectEntryModule = dtb__400; f_Project_projectEntryFacts = dtb__401 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__402; f_Project_projectEntryImports = dtb__403; f_Project_projectImplicitImports = dtb__404; f_Project_projectModules = dtb__405; f_Project_projectEntryPkg = dtb__406; f_Project_projectEntryFixities = dtb__407; f_Project_projectEntryName = dtb__408; f_Project_projectEntryModule = dtb__409; f_Project_projectEntryFacts = dtb__410 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__411; f_Project_projectEntryImports = dtb__412; f_Project_projectImplicitImports = dtb__413; f_Project_projectModules = dtb__414; f_Project_projectEntryPkg = dtb__415; f_Project_projectEntryFixities = dtb__416; f_Project_projectEntryName = dtb__417; f_Project_projectEntryModule = dtb__418; f_Project_projectEntryFacts = dtb__419 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__420; f_Project_projectEntryImports = dtb__421; f_Project_projectImplicitImports = dtb__422; f_Project_projectModules = dtb__423; f_Project_projectEntryPkg = dtb__424; f_Project_projectEntryFixities = dtb__425; f_Project_projectEntryName = dtb__426; f_Project_projectEntryModule = dtb__427; f_Project_projectEntryFacts = dtb__428 } -> dtb__426
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryModule = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__429; f_Project_projectEntryImports = dtb__430; f_Project_projectImplicitImports = dtb__431; f_Project_projectModules = dtb__432; f_Project_projectEntryPkg = dtb__433; f_Project_projectEntryFixities = dtb__434; f_Project_projectEntryName = dtb__435; f_Project_projectEntryModule = dtb__436; f_Project_projectEntryFacts = dtb__437 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__438; f_Project_projectEntryImports = dtb__439; f_Project_projectImplicitImports = dtb__440; f_Project_projectModules = dtb__441; f_Project_projectEntryPkg = dtb__442; f_Project_projectEntryFixities = dtb__443; f_Project_projectEntryName = dtb__444; f_Project_projectEntryModule = dtb__445; f_Project_projectEntryFacts = dtb__446 } -> dtb__446
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__447; f_Namespaces_nsCtors = dtb__448; f_Namespaces_nsTypes = dtb__449; f_Namespaces_nsValueSet = dtb__450; f_Namespaces_nsCtorSet = dtb__451; f_Namespaces_nsTypeSet = dtb__452; f_Namespaces_nsCtorCands = dtb__453; f_Namespaces_nsModuleTbl = dtb__454; f_Namespaces_nsOpenNames = dtb__455; f_Namespaces_nsOpenIdx = dtb__456; f_Namespaces_nsRelease = dtb__457; f_Namespaces_nsPackage = dtb__458 } -> dtb__447
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__459; f_Namespaces_nsCtors = dtb__460; f_Namespaces_nsTypes = dtb__461; f_Namespaces_nsValueSet = dtb__462; f_Namespaces_nsCtorSet = dtb__463; f_Namespaces_nsTypeSet = dtb__464; f_Namespaces_nsCtorCands = dtb__465; f_Namespaces_nsModuleTbl = dtb__466; f_Namespaces_nsOpenNames = dtb__467; f_Namespaces_nsOpenIdx = dtb__468; f_Namespaces_nsRelease = dtb__469; f_Namespaces_nsPackage = dtb__470 } -> dtb__460
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__471; f_Namespaces_nsCtors = dtb__472; f_Namespaces_nsTypes = dtb__473; f_Namespaces_nsValueSet = dtb__474; f_Namespaces_nsCtorSet = dtb__475; f_Namespaces_nsTypeSet = dtb__476; f_Namespaces_nsCtorCands = dtb__477; f_Namespaces_nsModuleTbl = dtb__478; f_Namespaces_nsOpenNames = dtb__479; f_Namespaces_nsOpenIdx = dtb__480; f_Namespaces_nsRelease = dtb__481; f_Namespaces_nsPackage = dtb__482 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__483; f_Namespaces_nsCtors = dtb__484; f_Namespaces_nsTypes = dtb__485; f_Namespaces_nsValueSet = dtb__486; f_Namespaces_nsCtorSet = dtb__487; f_Namespaces_nsTypeSet = dtb__488; f_Namespaces_nsCtorCands = dtb__489; f_Namespaces_nsModuleTbl = dtb__490; f_Namespaces_nsOpenNames = dtb__491; f_Namespaces_nsOpenIdx = dtb__492; f_Namespaces_nsRelease = dtb__493; f_Namespaces_nsPackage = dtb__494 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__495; f_Namespaces_nsCtors = dtb__496; f_Namespaces_nsTypes = dtb__497; f_Namespaces_nsValueSet = dtb__498; f_Namespaces_nsCtorSet = dtb__499; f_Namespaces_nsTypeSet = dtb__500; f_Namespaces_nsCtorCands = dtb__501; f_Namespaces_nsModuleTbl = dtb__502; f_Namespaces_nsOpenNames = dtb__503; f_Namespaces_nsOpenIdx = dtb__504; f_Namespaces_nsRelease = dtb__505; f_Namespaces_nsPackage = dtb__506 } -> dtb__499
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__507; f_Namespaces_nsCtors = dtb__508; f_Namespaces_nsTypes = dtb__509; f_Namespaces_nsValueSet = dtb__510; f_Namespaces_nsCtorSet = dtb__511; f_Namespaces_nsTypeSet = dtb__512; f_Namespaces_nsCtorCands = dtb__513; f_Namespaces_nsModuleTbl = dtb__514; f_Namespaces_nsOpenNames = dtb__515; f_Namespaces_nsOpenIdx = dtb__516; f_Namespaces_nsRelease = dtb__517; f_Namespaces_nsPackage = dtb__518 } -> dtb__512
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__519; f_Namespaces_nsCtors = dtb__520; f_Namespaces_nsTypes = dtb__521; f_Namespaces_nsValueSet = dtb__522; f_Namespaces_nsCtorSet = dtb__523; f_Namespaces_nsTypeSet = dtb__524; f_Namespaces_nsCtorCands = dtb__525; f_Namespaces_nsModuleTbl = dtb__526; f_Namespaces_nsOpenNames = dtb__527; f_Namespaces_nsOpenIdx = dtb__528; f_Namespaces_nsRelease = dtb__529; f_Namespaces_nsPackage = dtb__530 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__531; f_Namespaces_nsCtors = dtb__532; f_Namespaces_nsTypes = dtb__533; f_Namespaces_nsValueSet = dtb__534; f_Namespaces_nsCtorSet = dtb__535; f_Namespaces_nsTypeSet = dtb__536; f_Namespaces_nsCtorCands = dtb__537; f_Namespaces_nsModuleTbl = dtb__538; f_Namespaces_nsOpenNames = dtb__539; f_Namespaces_nsOpenIdx = dtb__540; f_Namespaces_nsRelease = dtb__541; f_Namespaces_nsPackage = dtb__542 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__543; f_Namespaces_nsCtors = dtb__544; f_Namespaces_nsTypes = dtb__545; f_Namespaces_nsValueSet = dtb__546; f_Namespaces_nsCtorSet = dtb__547; f_Namespaces_nsTypeSet = dtb__548; f_Namespaces_nsCtorCands = dtb__549; f_Namespaces_nsModuleTbl = dtb__550; f_Namespaces_nsOpenNames = dtb__551; f_Namespaces_nsOpenIdx = dtb__552; f_Namespaces_nsRelease = dtb__553; f_Namespaces_nsPackage = dtb__554 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenIdx = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__555; f_Namespaces_nsCtors = dtb__556; f_Namespaces_nsTypes = dtb__557; f_Namespaces_nsValueSet = dtb__558; f_Namespaces_nsCtorSet = dtb__559; f_Namespaces_nsTypeSet = dtb__560; f_Namespaces_nsCtorCands = dtb__561; f_Namespaces_nsModuleTbl = dtb__562; f_Namespaces_nsOpenNames = dtb__563; f_Namespaces_nsOpenIdx = dtb__564; f_Namespaces_nsRelease = dtb__565; f_Namespaces_nsPackage = dtb__566 } -> dtb__564
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__567; f_Namespaces_nsCtors = dtb__568; f_Namespaces_nsTypes = dtb__569; f_Namespaces_nsValueSet = dtb__570; f_Namespaces_nsCtorSet = dtb__571; f_Namespaces_nsTypeSet = dtb__572; f_Namespaces_nsCtorCands = dtb__573; f_Namespaces_nsModuleTbl = dtb__574; f_Namespaces_nsOpenNames = dtb__575; f_Namespaces_nsOpenIdx = dtb__576; f_Namespaces_nsRelease = dtb__577; f_Namespaces_nsPackage = dtb__578 } -> dtb__577
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsPackage = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__579; f_Namespaces_nsCtors = dtb__580; f_Namespaces_nsTypes = dtb__581; f_Namespaces_nsValueSet = dtb__582; f_Namespaces_nsCtorSet = dtb__583; f_Namespaces_nsTypeSet = dtb__584; f_Namespaces_nsCtorCands = dtb__585; f_Namespaces_nsModuleTbl = dtb__586; f_Namespaces_nsOpenNames = dtb__587; f_Namespaces_nsOpenIdx = dtb__588; f_Namespaces_nsRelease = dtb__589; f_Namespaces_nsPackage = dtb__590 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__591; f_ExportEntry_public = dtb__592; f_ExportEntry_target = dtb__593; f_ExportEntry_parent = dtb__594 } -> dtb__591
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__595; f_ExportEntry_public = dtb__596; f_ExportEntry_target = dtb__597; f_ExportEntry_parent = dtb__598 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__599; f_ExportEntry_public = dtb__600; f_ExportEntry_target = dtb__601; f_ExportEntry_parent = dtb__602 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__603; f_ExportEntry_public = dtb__604; f_ExportEntry_target = dtb__605; f_ExportEntry_parent = dtb__606 } -> dtb__606
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__607; f_ExportRef_refTarget = dtb__608; f_ExportRef_refParent = dtb__609 } -> dtb__607
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__610; f_ExportRef_refTarget = dtb__611; f_ExportRef_refParent = dtb__612 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__613; f_ExportRef_refTarget = dtb__614; f_ExportRef_refParent = dtb__615 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))
