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

# 452 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> dtb__83
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (let tail = ((v_exportIndexOfGo dtb__85) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__84).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__84, ((v_entriesByName (dtb__84).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 481 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIdxOpt = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__86).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 488 "Vuna/Compiler/Loader/Modules.vuna"
let v_openIndicesOf = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_moduleExportIdxOpt tbl) n) })) names))

# 492 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (if (if ((B_dData_dList.v_memName (dtb__87).f_ExportEntry_kind) mc0) then ((dtb__87).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__87)) else (((v_lookupExport mc0) mc1) dtb__88))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 510 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if ((B_dData_dList.v_memName (dtb__89).f_ExportEntry_kind) mc0) then ((dtb__89).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__89, (((v_filterKinds mc0) mc1) dtb__90))) else (((v_filterKinds mc0) mc1) dtb__90))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 504 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 507 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 518 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 526 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (if ((dtb__91).f_ExportEntry_kind = "ctor") then ((dtb__91).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__91, ((v_filterCtors mc0) dtb__92))) else ((v_filterCtors mc0) dtb__92))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 534 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 538 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 541 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 544 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 547 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 550 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 553 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 556 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 559 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 564 "Vuna/Compiler/Loader/Modules.vuna"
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

# 578 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportValuesIn) idxs) name))

# 581 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportCtorsIn) idxs) name))

# 584 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportTypesIn) idxs) name))

# 587 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingValueFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> ((Base_dCommon.v_bind (mc0 dtb__99)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportValuesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingValueFrom mc0) dtb__100) mc2)
  | dtb__101 -> ((Base_dCommon.v_bind (((v_modulesExportingValueFrom mc0) dtb__100) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__99; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__101)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingValueFromIdx ((v_openIndicesOf tbl) names)) name))

# 606 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingCtorFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> ((Base_dCommon.v_bind (mc0 dtb__102)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let found = ((v_findExportCtorsIn idx) mc2) in ((Base_dCommon.v_bind (((v_modulesExportingCtorFrom mc0) dtb__103) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__102; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) found)) more))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingCtorFromIdx ((v_openIndicesOf tbl) names)) name))

# 624 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingTypeFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> ((Base_dCommon.v_bind (mc0 dtb__104)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportTypesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingTypeFrom mc0) dtb__105) mc2)
  | dtb__106 -> ((Base_dCommon.v_bind (((v_modulesExportingTypeFrom mc0) dtb__105) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__106)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingTypeFromIdx ((v_openIndicesOf tbl) names)) name))

# 643 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__107 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } -> (if ((mc0).f_ExportEntry_target = (dtb__110).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__108) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 647 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((v_sameTargetRest (B_dData_dTuple_dOps.v_secondOf dtb__111)) dtb__112) then (Base_dDiag.C_Check_OkC (dtb__111)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 659 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 663 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__113))
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__114) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__114)) else ((v_rootOfName mc0) dtb__115))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u295 : string) (dtb_u_u298 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u299 : string) (dtb_u_u300 : string) (dtb_u_u301 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u302 : string B_dData_dList.t_List) -> (match dtb_u_u298 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u303, dtb_u_u304) -> (let dtb_u_u305 = ((v_modulePath dtb_u_u303) dtb_u_u299) in (Obj.repr ((fun (dtb_u_u310 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u313 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u295) dtb_u_u305) dtb_u_u310) in (if dtb_u_u313 then (if (if (v_isAppRoot dtb_u_u303) then (dtb_u_u299 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u295) dtb_u_u304) dtb_u_u299) dtb_u_u300) dtb_u_u301) dtb_u_u302)) dtb_u_u310) else (if (((v_rootAllows dtb_u_u300) dtb_u_u303) dtb_u_u299) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u295) dtb_u_u304) dtb_u_u299) dtb_u_u300) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u305; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u303 }, dtb_u_u301))) dtb_u_u302)) dtb_u_u310) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u295) dtb_u_u304) dtb_u_u299) dtb_u_u300) dtb_u_u301) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u303), dtb_u_u302)))) dtb_u_u310))) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u295) dtb_u_u304) dtb_u_u299) dtb_u_u300) dtb_u_u301) dtb_u_u302)) dtb_u_u310)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u315 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb_u_u301); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb_u_u302) } in (Obj.repr ((fun (dtb_u_u316 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u315))))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u303, dtb_u_u304) -> (let dtb_u_u305 = ((v_modulePath dtb_u_u303) mc1) in (let dtb_u_u313 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u305) _u_ueffTok) in (if dtb_u_u313 then (if (if (v_isAppRoot dtb_u_u303) then (mc1 = v_entryModuleName) else false) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u304) mc1) mc2) mc3) mc4)) _u_ueffTok) else (if (((v_rootAllows mc2) dtb_u_u303) mc1) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u304) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u305; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u303 }, mc3))) mc4)) _u_ueffTok) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u304) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u303), mc4)))) _u_ueffTok))) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u304) mc1) mc2) mc3) mc4)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u315 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc4) } in dtb_u_u315)
  | _ -> failwith "DT: impossible branch"
))

# 703 "Vuna/Compiler/Loader/Modules.vuna"
let v_joinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 706 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dTuple_dOps.v_secondOf candidate)))

# 710 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 713 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u321 : string) (dtb_u_u324 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u325 : string) (dtb_u_u326 : string) (dtb_u_u327 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u332 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u335 = (((((((v_collectModuleFiles_u_udirect dtb_u_u321) dtb_u_u324) dtb_u_u325) dtb_u_u326) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u332) in (let dtb_u_u336 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u335) in (let dtb_u_u337 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u335) in (let dtb_u_u339 = (let dtb_u_u341 = dtb_u_u336 in (match dtb_u_u341 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u342, dtb_u_u343) -> (match dtb_u_u343 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u342))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u327)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u325, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u336))))) dtb_u_u325) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u336))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u337 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u327)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u325, (v_joinRootDirs dtb_u_u324)))) dtb_u_u325) (v_joinRootDirs dtb_u_u324)))
  | dtb_u_u344 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u327)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u325, (v__ujoinNames dtb_u_u337)))) dtb_u_u325) (v__ujoinNames dtb_u_u337)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u339))))))))

# 713 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u335 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u336 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u335) in (let dtb_u_u337 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u335) in (let dtb_u_u339 = (let dtb_u_u341 = dtb_u_u336 in (match dtb_u_u341 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u342, dtb_u_u343) -> (match dtb_u_u343 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u342))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u336))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u336))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u337 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v_joinRootDirs roots)))) name) (v_joinRootDirs roots)))
  | dtb_u_u344 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u337)))) name) (v__ujoinNames dtb_u_u337)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u339)))))

# 735 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__125; f_Module_modulePackageOf = dtb__126; f_Module_moduleImportsOf = dtb__127; f_Module_moduleImplicitImportsOf = dtb__128; f_Module_moduleDeclsOf = dtb__129; f_Module_moduleExportsOf = dtb__130; f_Module_moduleFixitiesOf = dtb__131; f_Module_moduleReexportsOf = dtb__132; f_Module_moduleOpaqueOf = dtb__133; f_Module_moduleExportIndexOf = dtb__134; f_Module_moduleFixFactsOf = dtb__135; f_Module_moduleHasInstances = dtb__136 } -> dtb__134
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__137, ((v_takeSegsLocal (mc0 - 1)) dtb__138))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__139).f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 766 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141)) else ((v_dropFirst (mc0 - 1)) dtb__141))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> (match dtb__142 with
  | { f_Module_moduleNameOf = dtb__144; f_Module_modulePackageOf = dtb__145; f_Module_moduleImportsOf = dtb__146; f_Module_moduleImplicitImportsOf = dtb__147; f_Module_moduleDeclsOf = dtb__148; f_Module_moduleExportsOf = dtb__149; f_Module_moduleFixitiesOf = dtb__150; f_Module_moduleReexportsOf = dtb__151; f_Module_moduleOpaqueOf = dtb__152; f_Module_moduleExportIndexOf = dtb__153; f_Module_moduleFixFactsOf = dtb__154; f_Module_moduleHasInstances = dtb__155 } -> (if (dtb__144 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__144; f_Module_modulePackageOf = dtb__145; f_Module_moduleImportsOf = dtb__146; f_Module_moduleImplicitImportsOf = dtb__147; f_Module_moduleDeclsOf = dtb__148; f_Module_moduleExportsOf = dtb__149; f_Module_moduleFixitiesOf = dtb__150; f_Module_moduleReexportsOf = dtb__151; f_Module_moduleOpaqueOf = dtb__152; f_Module_moduleExportIndexOf = dtb__153; f_Module_moduleFixFactsOf = dtb__154; f_Module_moduleHasInstances = dtb__155 })) else ((v_findModule dtb__143) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDecls = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) name) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (match dtb__156 with
  | { f_Module_moduleNameOf = dtb__157; f_Module_modulePackageOf = dtb__158; f_Module_moduleImportsOf = dtb__159; f_Module_moduleImplicitImportsOf = dtb__160; f_Module_moduleDeclsOf = dtb__161; f_Module_moduleExportsOf = dtb__162; f_Module_moduleFixitiesOf = dtb__163; f_Module_moduleReexportsOf = dtb__164; f_Module_moduleOpaqueOf = dtb__165; f_Module_moduleExportIndexOf = dtb__166; f_Module_moduleFixFactsOf = dtb__167; f_Module_moduleHasInstances = dtb__168 } -> (Base_dDiag.C_Check_OkC (dtb__161))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 801 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (if ((dtb__169).f_ExportEntry_kind = "ctor") then ((dtb__169).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__170))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 825 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if ((Frontend_dAst.v_ctorName dtb__171) = mc0) then true else ((v_anyCtorNamed mc0) dtb__172))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 809 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | Frontend_dAst.C_Decl_DData (dtb__175, dtb__176, dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> (if (if (((v_isMangled mc0) dtb__175) mc2) then ((v_anyCtorNamed mc3) dtb__178) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174))
  | Frontend_dAst.C_Decl_DRecord (dtb__185, dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (if (((v_isMangled mc0) dtb__185) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174))
  | Frontend_dAst.C_Decl_DAxiom (dtb__192, dtb__193, dtb__194) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | Frontend_dAst.C_Decl_DExtern (dtb__195, dtb__196, dtb__197, dtb__198) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | Frontend_dAst.C_Decl_DSig (dtb__199, dtb__200, dtb__201, dtb__202) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | Frontend_dAst.C_Decl_DFun (dtb__203, dtb__204, dtb__205, dtb__206) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | Frontend_dAst.C_Decl_DClass (dtb__207, dtb__208, dtb__209, dtb__210, dtb__211) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | Frontend_dAst.C_Decl_DInstance (dtb__212, dtb__213, dtb__214, dtb__215) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__174)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 830 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__216)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__217))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 865 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__218; f_Module_modulePackageOf = dtb__219; f_Module_moduleImportsOf = dtb__220; f_Module_moduleImplicitImportsOf = dtb__221; f_Module_moduleDeclsOf = dtb__222; f_Module_moduleExportsOf = dtb__223; f_Module_moduleFixitiesOf = dtb__224; f_Module_moduleReexportsOf = dtb__225; f_Module_moduleOpaqueOf = dtb__226; f_Module_moduleExportIndexOf = dtb__227; f_Module_moduleFixFactsOf = dtb__228; f_Module_moduleHasInstances = dtb__229 } -> dtb__218
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_moduleNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 738 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexFuel = (fun (fuel : int) (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findModule modules) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__230))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__230)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (match dtb__231 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__232; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__233 } -> ((((v_walkNamespaceIndexFuel (fuel - 1)) modules) dtb__232) ((v_dropFirst dtb__233) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 732 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexFuel (1 + (B_dData_dList.v_length segs))) modules) m) segs))

# 392 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__234) -> (((v_walkNamespaceIndex ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (B_dContainer_dHashMap.v_toList tbl))) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 383 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 366 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_resolveModuleName modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> dtb__238
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOf = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) ((v_resolvedName modules) name)) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (match dtb__239 with
  | { f_Module_moduleNameOf = dtb__240; f_Module_modulePackageOf = dtb__241; f_Module_moduleImportsOf = dtb__242; f_Module_moduleImplicitImportsOf = dtb__243; f_Module_moduleDeclsOf = dtb__244; f_Module_moduleExportsOf = dtb__245; f_Module_moduleFixitiesOf = dtb__246; f_Module_moduleReexportsOf = dtb__247; f_Module_moduleOpaqueOf = dtb__248; f_Module_moduleExportIndexOf = dtb__249; f_Module_moduleFixFactsOf = dtb__250; f_Module_moduleHasInstances = dtb__251 } -> (Base_dDiag.C_Check_OkC (dtb__245))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 429 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> (match dtb__252 with
  | { Frontend_dAst.f_Import_importName = dtb__254; Frontend_dAst.f_Import_importIsQualified = dtb__255; Frontend_dAst.f_Import_importAlias = dtb__256; Frontend_dAst.f_Import_importRef = dtb__257 } -> (match ((v_resolveModuleName mc0) dtb__254) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__254; Frontend_dAst.f_Import_importIsQualified = dtb__255; Frontend_dAst.f_Import_importAlias = dtb__256; Frontend_dAst.f_Import_importRef = dtb__257 }, ((v_normalizeImports mc0) dtb__253)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (if (dtb__258 = dtb__254) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__254; Frontend_dAst.f_Import_importIsQualified = dtb__255; Frontend_dAst.f_Import_importAlias = dtb__256; Frontend_dAst.f_Import_importRef = dtb__257 }, ((v_normalizeImports mc0) dtb__253))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__258; Frontend_dAst.f_Import_importIsQualified = dtb__255; Frontend_dAst.f_Import_importAlias = dtb__256; Frontend_dAst.f_Import_importRef = dtb__257 }, ((v_normalizeImports mc0) dtb__253))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModule = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) ((v_resolvedName modules) name)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (Base_dDiag.C_Check_OkC ((dtb__259).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (Base_dDiag.C_Check_OkC ((dtb__260).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__261) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (Base_dDiag.C_Check_OkC ((dtb__262).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValue = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 616 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtor = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 638 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingType = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 868 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 876 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module B_dData_dList.t_List) -> (((Loader_dClosure.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__263; f_Module_modulePackageOf = dtb__264; f_Module_moduleImportsOf = dtb__265; f_Module_moduleImplicitImportsOf = dtb__266; f_Module_moduleDeclsOf = dtb__267; f_Module_moduleExportsOf = dtb__268; f_Module_moduleFixitiesOf = dtb__269; f_Module_moduleReexportsOf = dtb__270; f_Module_moduleOpaqueOf = dtb__271; f_Module_moduleExportIndexOf = dtb__272; f_Module_moduleFixFactsOf = dtb__273; f_Module_moduleHasInstances = dtb__274 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 677 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (((v_rootAllows importerPkg) dtb__275) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__276; f_Module_modulePackageOf = dtb__277; f_Module_moduleImportsOf = dtb__278; f_Module_moduleImplicitImportsOf = dtb__279; f_Module_moduleDeclsOf = dtb__280; f_Module_moduleExportsOf = dtb__281; f_Module_moduleFixitiesOf = dtb__282; f_Module_moduleReexportsOf = dtb__283; f_Module_moduleOpaqueOf = dtb__284; f_Module_moduleExportIndexOf = dtb__285; f_Module_moduleFixFactsOf = dtb__286; f_Module_moduleHasInstances = dtb__287 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__288; f_Module_modulePackageOf = dtb__289; f_Module_moduleImportsOf = dtb__290; f_Module_moduleImplicitImportsOf = dtb__291; f_Module_moduleDeclsOf = dtb__292; f_Module_moduleExportsOf = dtb__293; f_Module_moduleFixitiesOf = dtb__294; f_Module_moduleReexportsOf = dtb__295; f_Module_moduleOpaqueOf = dtb__296; f_Module_moduleExportIndexOf = dtb__297; f_Module_moduleFixFactsOf = dtb__298; f_Module_moduleHasInstances = dtb__299 } -> dtb__291
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__300; f_Module_modulePackageOf = dtb__301; f_Module_moduleImportsOf = dtb__302; f_Module_moduleImplicitImportsOf = dtb__303; f_Module_moduleDeclsOf = dtb__304; f_Module_moduleExportsOf = dtb__305; f_Module_moduleFixitiesOf = dtb__306; f_Module_moduleReexportsOf = dtb__307; f_Module_moduleOpaqueOf = dtb__308; f_Module_moduleExportIndexOf = dtb__309; f_Module_moduleFixFactsOf = dtb__310; f_Module_moduleHasInstances = dtb__311 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 880 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (mods : t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 35 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__312; f_Module_modulePackageOf = dtb__313; f_Module_moduleImportsOf = dtb__314; f_Module_moduleImplicitImportsOf = dtb__315; f_Module_moduleDeclsOf = dtb__316; f_Module_moduleExportsOf = dtb__317; f_Module_moduleFixitiesOf = dtb__318; f_Module_moduleReexportsOf = dtb__319; f_Module_moduleOpaqueOf = dtb__320; f_Module_moduleExportIndexOf = dtb__321; f_Module_moduleFixFactsOf = dtb__322; f_Module_moduleHasInstances = dtb__323 } -> dtb__317
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325) -> (let mname = (v_moduleNameOf dtb__324) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__325) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__324)) then true else ((((v_anyModuleCtorTarget dtb__325) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 36 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__326; f_Module_modulePackageOf = dtb__327; f_Module_moduleImportsOf = dtb__328; f_Module_moduleImplicitImportsOf = dtb__329; f_Module_moduleDeclsOf = dtb__330; f_Module_moduleExportsOf = dtb__331; f_Module_moduleFixitiesOf = dtb__332; f_Module_moduleReexportsOf = dtb__333; f_Module_moduleOpaqueOf = dtb__334; f_Module_moduleExportIndexOf = dtb__335; f_Module_moduleFixFactsOf = dtb__336; f_Module_moduleHasInstances = dtb__337 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__338; f_Module_modulePackageOf = dtb__339; f_Module_moduleImportsOf = dtb__340; f_Module_moduleImplicitImportsOf = dtb__341; f_Module_moduleDeclsOf = dtb__342; f_Module_moduleExportsOf = dtb__343; f_Module_moduleFixitiesOf = dtb__344; f_Module_moduleReexportsOf = dtb__345; f_Module_moduleOpaqueOf = dtb__346; f_Module_moduleExportIndexOf = dtb__347; f_Module_moduleFixFactsOf = dtb__348; f_Module_moduleHasInstances = dtb__349 } -> dtb__345
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__350; f_Module_modulePackageOf = dtb__351; f_Module_moduleImportsOf = dtb__352; f_Module_moduleImplicitImportsOf = dtb__353; f_Module_moduleDeclsOf = dtb__354; f_Module_moduleExportsOf = dtb__355; f_Module_moduleFixitiesOf = dtb__356; f_Module_moduleReexportsOf = dtb__357; f_Module_moduleOpaqueOf = dtb__358; f_Module_moduleExportIndexOf = dtb__359; f_Module_moduleFixFactsOf = dtb__360; f_Module_moduleHasInstances = dtb__361 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__362; f_Module_modulePackageOf = dtb__363; f_Module_moduleImportsOf = dtb__364; f_Module_moduleImplicitImportsOf = dtb__365; f_Module_moduleDeclsOf = dtb__366; f_Module_moduleExportsOf = dtb__367; f_Module_moduleFixitiesOf = dtb__368; f_Module_moduleReexportsOf = dtb__369; f_Module_moduleOpaqueOf = dtb__370; f_Module_moduleExportIndexOf = dtb__371; f_Module_moduleFixFactsOf = dtb__372; f_Module_moduleHasInstances = dtb__373 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__374; f_Module_modulePackageOf = dtb__375; f_Module_moduleImportsOf = dtb__376; f_Module_moduleImplicitImportsOf = dtb__377; f_Module_moduleDeclsOf = dtb__378; f_Module_moduleExportsOf = dtb__379; f_Module_moduleFixitiesOf = dtb__380; f_Module_moduleReexportsOf = dtb__381; f_Module_moduleOpaqueOf = dtb__382; f_Module_moduleExportIndexOf = dtb__383; f_Module_moduleFixFactsOf = dtb__384; f_Module_moduleHasInstances = dtb__385 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__386; f_Module_modulePackageOf = dtb__387; f_Module_moduleImportsOf = dtb__388; f_Module_moduleImplicitImportsOf = dtb__389; f_Module_moduleDeclsOf = dtb__390; f_Module_moduleExportsOf = dtb__391; f_Module_moduleFixitiesOf = dtb__392; f_Module_moduleReexportsOf = dtb__393; f_Module_moduleOpaqueOf = dtb__394; f_Module_moduleExportIndexOf = dtb__395; f_Module_moduleFixFactsOf = dtb__396; f_Module_moduleHasInstances = dtb__397 } -> dtb__397
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__398; f_Project_projectEntryImports = dtb__399; f_Project_projectImplicitImports = dtb__400; f_Project_projectModules = dtb__401; f_Project_projectEntryPkg = dtb__402; f_Project_projectEntryFixities = dtb__403; f_Project_projectEntryName = dtb__404; f_Project_projectEntryModule = dtb__405; f_Project_projectEntryFacts = dtb__406 } -> dtb__398
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__407; f_Project_projectEntryImports = dtb__408; f_Project_projectImplicitImports = dtb__409; f_Project_projectModules = dtb__410; f_Project_projectEntryPkg = dtb__411; f_Project_projectEntryFixities = dtb__412; f_Project_projectEntryName = dtb__413; f_Project_projectEntryModule = dtb__414; f_Project_projectEntryFacts = dtb__415 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__416; f_Project_projectEntryImports = dtb__417; f_Project_projectImplicitImports = dtb__418; f_Project_projectModules = dtb__419; f_Project_projectEntryPkg = dtb__420; f_Project_projectEntryFixities = dtb__421; f_Project_projectEntryName = dtb__422; f_Project_projectEntryModule = dtb__423; f_Project_projectEntryFacts = dtb__424 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__425; f_Project_projectEntryImports = dtb__426; f_Project_projectImplicitImports = dtb__427; f_Project_projectModules = dtb__428; f_Project_projectEntryPkg = dtb__429; f_Project_projectEntryFixities = dtb__430; f_Project_projectEntryName = dtb__431; f_Project_projectEntryModule = dtb__432; f_Project_projectEntryFacts = dtb__433 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__434; f_Project_projectEntryImports = dtb__435; f_Project_projectImplicitImports = dtb__436; f_Project_projectModules = dtb__437; f_Project_projectEntryPkg = dtb__438; f_Project_projectEntryFixities = dtb__439; f_Project_projectEntryName = dtb__440; f_Project_projectEntryModule = dtb__441; f_Project_projectEntryFacts = dtb__442 } -> dtb__438
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__443; f_Project_projectEntryImports = dtb__444; f_Project_projectImplicitImports = dtb__445; f_Project_projectModules = dtb__446; f_Project_projectEntryPkg = dtb__447; f_Project_projectEntryFixities = dtb__448; f_Project_projectEntryName = dtb__449; f_Project_projectEntryModule = dtb__450; f_Project_projectEntryFacts = dtb__451 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__452; f_Project_projectEntryImports = dtb__453; f_Project_projectImplicitImports = dtb__454; f_Project_projectModules = dtb__455; f_Project_projectEntryPkg = dtb__456; f_Project_projectEntryFixities = dtb__457; f_Project_projectEntryName = dtb__458; f_Project_projectEntryModule = dtb__459; f_Project_projectEntryFacts = dtb__460 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryModule = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__461; f_Project_projectEntryImports = dtb__462; f_Project_projectImplicitImports = dtb__463; f_Project_projectModules = dtb__464; f_Project_projectEntryPkg = dtb__465; f_Project_projectEntryFixities = dtb__466; f_Project_projectEntryName = dtb__467; f_Project_projectEntryModule = dtb__468; f_Project_projectEntryFacts = dtb__469 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__470; f_Project_projectEntryImports = dtb__471; f_Project_projectImplicitImports = dtb__472; f_Project_projectModules = dtb__473; f_Project_projectEntryPkg = dtb__474; f_Project_projectEntryFixities = dtb__475; f_Project_projectEntryName = dtb__476; f_Project_projectEntryModule = dtb__477; f_Project_projectEntryFacts = dtb__478 } -> dtb__478
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__479; f_Namespaces_nsCtors = dtb__480; f_Namespaces_nsTypes = dtb__481; f_Namespaces_nsValueSet = dtb__482; f_Namespaces_nsCtorSet = dtb__483; f_Namespaces_nsTypeSet = dtb__484; f_Namespaces_nsCtorCands = dtb__485; f_Namespaces_nsModuleTbl = dtb__486; f_Namespaces_nsOpenNames = dtb__487; f_Namespaces_nsOpenIdx = dtb__488; f_Namespaces_nsRelease = dtb__489; f_Namespaces_nsPackage = dtb__490 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__491; f_Namespaces_nsCtors = dtb__492; f_Namespaces_nsTypes = dtb__493; f_Namespaces_nsValueSet = dtb__494; f_Namespaces_nsCtorSet = dtb__495; f_Namespaces_nsTypeSet = dtb__496; f_Namespaces_nsCtorCands = dtb__497; f_Namespaces_nsModuleTbl = dtb__498; f_Namespaces_nsOpenNames = dtb__499; f_Namespaces_nsOpenIdx = dtb__500; f_Namespaces_nsRelease = dtb__501; f_Namespaces_nsPackage = dtb__502 } -> dtb__492
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__503; f_Namespaces_nsCtors = dtb__504; f_Namespaces_nsTypes = dtb__505; f_Namespaces_nsValueSet = dtb__506; f_Namespaces_nsCtorSet = dtb__507; f_Namespaces_nsTypeSet = dtb__508; f_Namespaces_nsCtorCands = dtb__509; f_Namespaces_nsModuleTbl = dtb__510; f_Namespaces_nsOpenNames = dtb__511; f_Namespaces_nsOpenIdx = dtb__512; f_Namespaces_nsRelease = dtb__513; f_Namespaces_nsPackage = dtb__514 } -> dtb__505
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__515; f_Namespaces_nsCtors = dtb__516; f_Namespaces_nsTypes = dtb__517; f_Namespaces_nsValueSet = dtb__518; f_Namespaces_nsCtorSet = dtb__519; f_Namespaces_nsTypeSet = dtb__520; f_Namespaces_nsCtorCands = dtb__521; f_Namespaces_nsModuleTbl = dtb__522; f_Namespaces_nsOpenNames = dtb__523; f_Namespaces_nsOpenIdx = dtb__524; f_Namespaces_nsRelease = dtb__525; f_Namespaces_nsPackage = dtb__526 } -> dtb__518
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__527; f_Namespaces_nsCtors = dtb__528; f_Namespaces_nsTypes = dtb__529; f_Namespaces_nsValueSet = dtb__530; f_Namespaces_nsCtorSet = dtb__531; f_Namespaces_nsTypeSet = dtb__532; f_Namespaces_nsCtorCands = dtb__533; f_Namespaces_nsModuleTbl = dtb__534; f_Namespaces_nsOpenNames = dtb__535; f_Namespaces_nsOpenIdx = dtb__536; f_Namespaces_nsRelease = dtb__537; f_Namespaces_nsPackage = dtb__538 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__539; f_Namespaces_nsCtors = dtb__540; f_Namespaces_nsTypes = dtb__541; f_Namespaces_nsValueSet = dtb__542; f_Namespaces_nsCtorSet = dtb__543; f_Namespaces_nsTypeSet = dtb__544; f_Namespaces_nsCtorCands = dtb__545; f_Namespaces_nsModuleTbl = dtb__546; f_Namespaces_nsOpenNames = dtb__547; f_Namespaces_nsOpenIdx = dtb__548; f_Namespaces_nsRelease = dtb__549; f_Namespaces_nsPackage = dtb__550 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__551; f_Namespaces_nsCtors = dtb__552; f_Namespaces_nsTypes = dtb__553; f_Namespaces_nsValueSet = dtb__554; f_Namespaces_nsCtorSet = dtb__555; f_Namespaces_nsTypeSet = dtb__556; f_Namespaces_nsCtorCands = dtb__557; f_Namespaces_nsModuleTbl = dtb__558; f_Namespaces_nsOpenNames = dtb__559; f_Namespaces_nsOpenIdx = dtb__560; f_Namespaces_nsRelease = dtb__561; f_Namespaces_nsPackage = dtb__562 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__563; f_Namespaces_nsCtors = dtb__564; f_Namespaces_nsTypes = dtb__565; f_Namespaces_nsValueSet = dtb__566; f_Namespaces_nsCtorSet = dtb__567; f_Namespaces_nsTypeSet = dtb__568; f_Namespaces_nsCtorCands = dtb__569; f_Namespaces_nsModuleTbl = dtb__570; f_Namespaces_nsOpenNames = dtb__571; f_Namespaces_nsOpenIdx = dtb__572; f_Namespaces_nsRelease = dtb__573; f_Namespaces_nsPackage = dtb__574 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__575; f_Namespaces_nsCtors = dtb__576; f_Namespaces_nsTypes = dtb__577; f_Namespaces_nsValueSet = dtb__578; f_Namespaces_nsCtorSet = dtb__579; f_Namespaces_nsTypeSet = dtb__580; f_Namespaces_nsCtorCands = dtb__581; f_Namespaces_nsModuleTbl = dtb__582; f_Namespaces_nsOpenNames = dtb__583; f_Namespaces_nsOpenIdx = dtb__584; f_Namespaces_nsRelease = dtb__585; f_Namespaces_nsPackage = dtb__586 } -> dtb__583
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenIdx = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__587; f_Namespaces_nsCtors = dtb__588; f_Namespaces_nsTypes = dtb__589; f_Namespaces_nsValueSet = dtb__590; f_Namespaces_nsCtorSet = dtb__591; f_Namespaces_nsTypeSet = dtb__592; f_Namespaces_nsCtorCands = dtb__593; f_Namespaces_nsModuleTbl = dtb__594; f_Namespaces_nsOpenNames = dtb__595; f_Namespaces_nsOpenIdx = dtb__596; f_Namespaces_nsRelease = dtb__597; f_Namespaces_nsPackage = dtb__598 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__599; f_Namespaces_nsCtors = dtb__600; f_Namespaces_nsTypes = dtb__601; f_Namespaces_nsValueSet = dtb__602; f_Namespaces_nsCtorSet = dtb__603; f_Namespaces_nsTypeSet = dtb__604; f_Namespaces_nsCtorCands = dtb__605; f_Namespaces_nsModuleTbl = dtb__606; f_Namespaces_nsOpenNames = dtb__607; f_Namespaces_nsOpenIdx = dtb__608; f_Namespaces_nsRelease = dtb__609; f_Namespaces_nsPackage = dtb__610 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsPackage = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__611; f_Namespaces_nsCtors = dtb__612; f_Namespaces_nsTypes = dtb__613; f_Namespaces_nsValueSet = dtb__614; f_Namespaces_nsCtorSet = dtb__615; f_Namespaces_nsTypeSet = dtb__616; f_Namespaces_nsCtorCands = dtb__617; f_Namespaces_nsModuleTbl = dtb__618; f_Namespaces_nsOpenNames = dtb__619; f_Namespaces_nsOpenIdx = dtb__620; f_Namespaces_nsRelease = dtb__621; f_Namespaces_nsPackage = dtb__622 } -> dtb__622
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__623; f_ExportEntry_public = dtb__624; f_ExportEntry_target = dtb__625; f_ExportEntry_parent = dtb__626 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__627; f_ExportEntry_public = dtb__628; f_ExportEntry_target = dtb__629; f_ExportEntry_parent = dtb__630 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__631; f_ExportEntry_public = dtb__632; f_ExportEntry_target = dtb__633; f_ExportEntry_parent = dtb__634 } -> dtb__633
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__635; f_ExportEntry_public = dtb__636; f_ExportEntry_target = dtb__637; f_ExportEntry_parent = dtb__638 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__639; f_ExportRef_refTarget = dtb__640; f_ExportRef_refParent = dtb__641 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__642; f_ExportRef_refTarget = dtb__643; f_ExportRef_refParent = dtb__644 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__645; f_ExportRef_refTarget = dtb__646; f_ExportRef_refParent = dtb__647 } -> dtb__647
  | _ -> failwith "DT: impossible branch"
))
