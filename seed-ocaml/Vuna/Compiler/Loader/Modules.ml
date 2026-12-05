open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Module_moduleExportsOf : t_ExportEntry B_dData_dList.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Module_moduleMacrosOf : Frontend_dAst.t_MacroDecl B_dData_dList.t_List; f_Module_moduleReexportsOf : string B_dData_dList.t_List; f_Module_moduleOpaqueOf : string B_dData_dList.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts; f_Module_moduleHasInstances : bool }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectModules : t_Module B_dData_dList.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Project_projectEntryMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List; f_Project_projectEntryName : string; f_Project_projectEntryModule : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string B_dData_dList.t_List; f_Namespaces_nsCtors : string B_dData_dList.t_List; f_Namespaces_nsTypes : string B_dData_dList.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string B_dData_dList.t_List; f_Namespaces_nsOpenIdx : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Namespaces_nsRelease : bool; f_Namespaces_nsPackage : string }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 117 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

# 76 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleAllImportsOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__8; f_Module_modulePackageOf = dtb__9; f_Module_moduleImportsOf = dtb__10; f_Module_moduleImplicitImportsOf = dtb__11; f_Module_moduleDeclsOf = dtb__12; f_Module_moduleExportsOf = dtb__13; f_Module_moduleFixitiesOf = dtb__14; f_Module_moduleMacrosOf = dtb__15; f_Module_moduleReexportsOf = dtb__16; f_Module_moduleOpaqueOf = dtb__17; f_Module_moduleExportIndexOf = dtb__18; f_Module_moduleFixFactsOf = dtb__19; f_Module_moduleHasInstances = dtb__20 } -> ((B_dData_dList.v_append dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryAllImports = (fun (mc0 : t_Project) -> (match mc0 with
  | { f_Project_projectEntryDecls = dtb__21; f_Project_projectEntryImports = dtb__22; f_Project_projectImplicitImports = dtb__23; f_Project_projectModules = dtb__24; f_Project_projectEntryPkg = dtb__25; f_Project_projectEntryFixities = dtb__26; f_Project_projectEntryMacros = dtb__27; f_Project_projectEntryName = dtb__28; f_Project_projectEntryModule = dtb__29; f_Project_projectEntryFacts = dtb__30 } -> ((B_dData_dList.v_append dtb__22) dtb__23)
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__31) then true else (Frontend_dLexer.v_isDigit dtb__31)) then (v_allIdentChars dtb__32) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (B_dData_dList.dtp_unpack seg) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (Frontend_dLexer.v_isUpperChar dtb__33) then (v_allIdentChars dtb__34) else false)
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (if (v_validSegment dtb__35) then (match dtb__36 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__36)
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dSource.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__37 -> (v_allSegmentsValid dtb__37)
))

# 158 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleName = "Main"

# 163 "Vuna/Compiler/Loader/Modules.vuna"
let v_isEntryModulePath = (fun (path : string) -> (let nd_uscrut1 = (B_dData_dList.v_reverse ((Base_dSource.v_splitOnChar 47) path)) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = "Main.vuna") then (match dtb__39 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (if (dtb__40 = "app") then true else false)
  | _ -> false
) else false)
  | _ -> false
)))

# 170 "Vuna/Compiler/Loader/Modules.vuna"
let v_entryModuleOfPath = (fun (path : string) -> (if (v_isEntryModulePath path) then v_entryModuleName else ""))

# 174 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppRoot = (fun (root : Frontend_dPackages_dPkg.t_Root) -> (match (Frontend_dPackages_dPkg.v_rootKind root) with
  | Frontend_dPackages_dPkg.C_RootKind_RootApp -> true
  | Frontend_dPackages_dPkg.C_RootKind_RootLib -> false
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Loader/Modules.vuna"
let v_isAppSourcePath = (fun (path : string) -> ((B_dData_dList.v_memName "app") ((Base_dSource.v_splitOnChar 47) path)))

# 185 "Vuna/Compiler/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 203 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 200 "Vuna/Compiler/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 189 "Vuna/Compiler/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 216 "Vuna/Compiler/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 219 "Vuna/Compiler/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 223 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 239 "Vuna/Compiler/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (dtb__42 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> dtb__44
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 259 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (match (dtb__47).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__48)
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (if (v_validSegment dtb__49) then (v_checkImportAliasSyntax dtb__48) else ((Base_dDiag.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__47))) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_InvalidModuleAlias (dtb__49))) dtb__49)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Loader/Modules.vuna"
let v_validateImports = (fun (_ulabel : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_checkImportAliasSyntax imports))

# 274 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (if (dtb__50).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__51) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__50), (v_openModuleNamesAll dtb__51))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vuna/Compiler/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 283 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (if ((Frontend_dAst.v_importName dtb__52) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__52))) else (match (dtb__52).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (if (dtb__54 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__52))) else ((v_findImportModule dtb__53) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__53) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (let prefix = (match (dtb__55).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> dtb__57
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__55).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__55))) else ((v_importByPrefix dtb__56) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__58, dtb__59, dtb__60) -> ((v_importByPrefix mc0) dtb__58)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__61, dtb__62) -> ((v_importByPrefix mc0) dtb__61)
  | Frontend_dAst.C_ExportItem_XBare (dtb__63, dtb__64) -> ((v_importByPrefix mc0) dtb__63)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 298 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_reexportedImportNamesGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (match dtb__65 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__67, dtb__68, dtb__69) -> (match ((v_findImportModule mc0) dtb__67) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__66) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (if ((B_dData_dList.v_memName dtb__70) mc2) then (((v_reexportedImportNamesGo mc0) dtb__66) mc2) else (((v_reexportedImportNamesGo mc0) dtb__66) (B_dData_dList.C_List__x58__x58_ (dtb__70, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportItem_XModule (dtb__71, dtb__72) -> (match ((v_findImportModule mc0) dtb__71) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__66) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (if ((B_dData_dList.v_memName dtb__73) mc2) then (((v_reexportedImportNamesGo mc0) dtb__66) mc2) else (((v_reexportedImportNamesGo mc0) dtb__66) (B_dData_dList.C_List__x58__x58_ (dtb__73, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((v_qualifiedItemImport mc0) dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__66) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (if ((B_dData_dList.v_memName dtb__74) mc2) then (((v_reexportedImportNamesGo mc0) dtb__66) mc2) else (((v_reexportedImportNamesGo mc0) dtb__66) (B_dData_dList.C_List__x58__x58_ (dtb__74, mc2))))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (((v_reexportedImportNamesGo imports) items) B_dData_dList.C_List_Nil))

# 345 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (match dtb__75 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__76; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__77; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__78; Frontend_dAst.f_ModDecl_modDeclExports = dtb__79; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__80; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__81; Frontend_dAst.f_ModDecl_modDeclRef = dtb__82 } -> (if dtb__77 then ((v_reexportedImportNames mc0) dtb__78) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 350 "Vuna/Compiler/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__84 with
  | B_dData_dList.C_List_Nil -> dtb__83
  | _ -> (String.concat "" [dtb__83; ", "; (v__ujoinNames dtb__84)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiag.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 467 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> dtb__85
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (let tail = ((v_exportIndexOfGo dtb__87) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__86).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__86, ((v_entriesByName (dtb__86).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 490 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIdxOpt = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__88).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Loader/Modules.vuna"
let v_openIndicesOf = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_moduleExportIdxOpt tbl) n) })) names))

# 501 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if ((B_dData_dList.v_memName (dtb__89).f_ExportEntry_kind) mc0) then ((dtb__89).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__89)) else (((v_lookupExport mc0) mc1) dtb__90))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 506 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 519 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (if ((B_dData_dList.v_memName (dtb__91).f_ExportEntry_kind) mc0) then ((dtb__91).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__91, (((v_filterKinds mc0) mc1) dtb__92))) else (((v_filterKinds mc0) mc1) dtb__92))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 513 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 516 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 527 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 535 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (if (if ((dtb__93).f_ExportEntry_kind = "ctor") then ((dtb__93).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__93, ((v_filterCtors mc0) dtb__94))) else ((v_filterCtors mc0) dtb__94))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 531 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 543 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 547 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 550 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 553 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 556 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 559 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 562 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 565 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 568 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 573 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingFromIdx = (fun (mc0 : ((string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (string) -> t_ExportEntry B_dData_dList.t_List) (mc1 : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (match dtb__98 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule dtb__97)
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (match ((mc0 dtb__99) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingFromIdx mc0) dtb__96) mc2)
  | dtb__100 -> ((Base_dCommon.v_bind (((v_modulesExportingFromIdx mc0) dtb__96) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__100)) more)))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportValuesIn) idxs) name))

# 590 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportCtorsIn) idxs) name))

# 593 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeFromIdx = (fun (idxs : (string, (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (((v_modulesExportingFromIdx v_findExportTypesIn) idxs) name))

# 597 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingValueFromIdx ((v_openIndicesOf tbl) names)) name))

# 600 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingCtorFromIdx ((v_openIndicesOf tbl) names)) name))

# 603 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> ((v_modulesExportingTypeFromIdx ((v_openIndicesOf tbl) names)) name))

# 607 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (match dtb__101 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__104 } -> (if ((mc0).f_ExportEntry_target = (dtb__104).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__102) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (if ((v_sameTargetRest (B_dData_dTuple_dOps.v_secondOf dtb__105)) dtb__106) then (Base_dDiag.C_Check_OkC (dtb__105)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 623 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 627 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__107))
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__108) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__108)) else ((v_rootOfName mc0) dtb__109))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u270 : string) (dtb_u_u273 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u274 : string) (dtb_u_u275 : string) (dtb_u_u276 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u277 : string B_dData_dList.t_List) -> (match dtb_u_u273 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u278, dtb_u_u279) -> (let dtb_u_u280 = ((v_modulePath dtb_u_u278) dtb_u_u274) in (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u288 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u270) dtb_u_u280) dtb_u_u285) in (if dtb_u_u288 then (if (if (v_isAppRoot dtb_u_u278) then (dtb_u_u274 = v_entryModuleName) else false) then (((((((v_collectModuleFiles_u_udirect dtb_u_u270) dtb_u_u279) dtb_u_u274) dtb_u_u275) dtb_u_u276) dtb_u_u277) dtb_u_u285) else (if (((v_rootAllows dtb_u_u275) dtb_u_u278) dtb_u_u274) then (((((((v_collectModuleFiles_u_udirect dtb_u_u270) dtb_u_u279) dtb_u_u274) dtb_u_u275) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u278 }, dtb_u_u276))) dtb_u_u277) dtb_u_u285) else (((((((v_collectModuleFiles_u_udirect dtb_u_u270) dtb_u_u279) dtb_u_u274) dtb_u_u275) dtb_u_u276) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u278), dtb_u_u277))) dtb_u_u285))) else (((((((v_collectModuleFiles_u_udirect dtb_u_u270) dtb_u_u279) dtb_u_u274) dtb_u_u275) dtb_u_u276) dtb_u_u277) dtb_u_u285)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u290 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb_u_u276); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb_u_u277) } in (Obj.repr ((fun (dtb_u_u291 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u290))))
  | _ -> failwith "DT: impossible branch"
))
# 649 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u278, dtb_u_u279) -> (let dtb_u_u280 = ((v_modulePath dtb_u_u278) mc1) in (let dtb_u_u288 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u280) _u_ueffTok) in (if dtb_u_u288 then (if (if (v_isAppRoot dtb_u_u278) then (mc1 = v_entryModuleName) else false) then (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u279) mc1) mc2) mc3) mc4) _u_ueffTok) else (if (((v_rootAllows mc2) dtb_u_u278) mc1) then (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u279) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u278 }, mc3))) mc4) _u_ueffTok) else (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u279) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u278), mc4))) _u_ueffTok))) else (((((((v_collectModuleFiles_u_udirect nFs) dtb_u_u279) mc1) mc2) mc3) mc4) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u290 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc4) } in dtb_u_u290)
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Loader/Modules.vuna"
let v_joinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 670 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dTuple_dOps.v_secondOf candidate)))

# 674 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 677 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u296 : string) (dtb_u_u299 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u300 : string) (dtb_u_u301 : string) (dtb_u_u302 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u307 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u310 = (((((((v_collectModuleFiles_u_udirect dtb_u_u296) dtb_u_u299) dtb_u_u300) dtb_u_u301) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u307) in (let dtb_u_u311 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u310) in (let dtb_u_u312 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u310) in (let dtb_u_u314 = (let dtb_u_u316 = dtb_u_u311 in (match dtb_u_u316 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u317, dtb_u_u318) -> (match dtb_u_u318 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u317))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u302)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u300, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u311))))) dtb_u_u300) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u311))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u312 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u302)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u300, (v_joinRootDirs dtb_u_u299)))) dtb_u_u300) (v_joinRootDirs dtb_u_u299)))
  | dtb_u_u319 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u302)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u300, (v__ujoinNames dtb_u_u312)))) dtb_u_u300) (v__ujoinNames dtb_u_u312)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u314))))))))

# 677 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u310 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u311 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u310) in (let dtb_u_u312 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u310) in (let dtb_u_u314 = (let dtb_u_u316 = dtb_u_u311 in (match dtb_u_u316 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u317, dtb_u_u318) -> (match dtb_u_u318 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u317))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u311))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u311))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u312 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v_joinRootDirs roots)))) name) (v_joinRootDirs roots)))
  | dtb_u_u319 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u312)))) name) (v__ujoinNames dtb_u_u312)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u314)))))

# 703 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__119; f_Module_modulePackageOf = dtb__120; f_Module_moduleImportsOf = dtb__121; f_Module_moduleImplicitImportsOf = dtb__122; f_Module_moduleDeclsOf = dtb__123; f_Module_moduleExportsOf = dtb__124; f_Module_moduleFixitiesOf = dtb__125; f_Module_moduleMacrosOf = dtb__126; f_Module_moduleReexportsOf = dtb__127; f_Module_moduleOpaqueOf = dtb__128; f_Module_moduleExportIndexOf = dtb__129; f_Module_moduleFixFactsOf = dtb__130; f_Module_moduleHasInstances = dtb__131 } -> dtb__129
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__132, ((v_takeSegsLocal (mc0 - 1)) dtb__133))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__134).f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 734 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136)) else ((v_dropFirst (mc0 - 1)) dtb__136))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match dtb__137 with
  | { f_Module_moduleNameOf = dtb__139; f_Module_modulePackageOf = dtb__140; f_Module_moduleImportsOf = dtb__141; f_Module_moduleImplicitImportsOf = dtb__142; f_Module_moduleDeclsOf = dtb__143; f_Module_moduleExportsOf = dtb__144; f_Module_moduleFixitiesOf = dtb__145; f_Module_moduleMacrosOf = dtb__146; f_Module_moduleReexportsOf = dtb__147; f_Module_moduleOpaqueOf = dtb__148; f_Module_moduleExportIndexOf = dtb__149; f_Module_moduleFixFactsOf = dtb__150; f_Module_moduleHasInstances = dtb__151 } -> (if (dtb__139 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__139; f_Module_modulePackageOf = dtb__140; f_Module_moduleImportsOf = dtb__141; f_Module_moduleImplicitImportsOf = dtb__142; f_Module_moduleDeclsOf = dtb__143; f_Module_moduleExportsOf = dtb__144; f_Module_moduleFixitiesOf = dtb__145; f_Module_moduleMacrosOf = dtb__146; f_Module_moduleReexportsOf = dtb__147; f_Module_moduleOpaqueOf = dtb__148; f_Module_moduleExportIndexOf = dtb__149; f_Module_moduleFixFactsOf = dtb__150; f_Module_moduleHasInstances = dtb__151 })) else ((v_findModule dtb__138) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (if (if ((dtb__152).f_ExportEntry_kind = "ctor") then ((dtb__152).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__153))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (if ((Frontend_dAst.v_ctorName dtb__154) = mc0) then true else ((v_anyCtorNamed mc0) dtb__155))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (match dtb__156 with
  | Frontend_dAst.C_Decl_DData (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> (if (if (((v_isMangled mc0) dtb__158) mc2) then ((v_anyCtorNamed mc3) dtb__161) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157))
  | Frontend_dAst.C_Decl_DRecord (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172, dtb__173, dtb__174) -> (if (((v_isMangled mc0) dtb__168) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157))
  | Frontend_dAst.C_Decl_DAxiom (dtb__175, dtb__176, dtb__177) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | Frontend_dAst.C_Decl_DExtern (dtb__178, dtb__179, dtb__180, dtb__181) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | Frontend_dAst.C_Decl_DSig (dtb__182, dtb__183, dtb__184, dtb__185) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | Frontend_dAst.C_Decl_DFun (dtb__186, dtb__187, dtb__188, dtb__189) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | Frontend_dAst.C_Decl_DClass (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | Frontend_dAst.C_Decl_DInstance (dtb__195, dtb__196, dtb__197, dtb__198) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__157)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 805 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 799 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__199)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__200))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 834 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__201; f_Module_modulePackageOf = dtb__202; f_Module_moduleImportsOf = dtb__203; f_Module_moduleImplicitImportsOf = dtb__204; f_Module_moduleDeclsOf = dtb__205; f_Module_moduleExportsOf = dtb__206; f_Module_moduleFixitiesOf = dtb__207; f_Module_moduleMacrosOf = dtb__208; f_Module_moduleReexportsOf = dtb__209; f_Module_moduleOpaqueOf = dtb__210; f_Module_moduleExportIndexOf = dtb__211; f_Module_moduleFixFactsOf = dtb__212; f_Module_moduleHasInstances = dtb__213 } -> dtb__201
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_moduleNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 706 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexInFuel = (fun (fuel : int) (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__214))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__214)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (match dtb__215 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__217 } -> ((((v_walkNamespaceIndexInFuel (fuel - 1)) tbl) dtb__216) ((v_dropFirst dtb__217) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 700 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndexIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexInFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 412 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (((v_walkNamespaceIndexIn tbl) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 390 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (B_dData_dMaybe.C_Maybe_Just (dtb__220))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__221) tbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (Base_dDiag.C_Check_OkC ((dtb__222).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (match (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__223) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__224) -> (Base_dDiag.C_Check_OkC ((dtb__224).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (((v_walkNamespaceIndexIn (v_moduleTblOf modules)) m) segs))

# 423 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 373 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> (match dtb__227 with
  | { Frontend_dAst.f_Import_importName = dtb__229; Frontend_dAst.f_Import_importIsQualified = dtb__230; Frontend_dAst.f_Import_importAlias = dtb__231; Frontend_dAst.f_Import_importRef = dtb__232 } -> (match ((v_resolveModuleName mc0) dtb__229) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__229; Frontend_dAst.f_Import_importIsQualified = dtb__230; Frontend_dAst.f_Import_importAlias = dtb__231; Frontend_dAst.f_Import_importRef = dtb__232 }, ((v_normalizeImports mc0) dtb__228)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (if (dtb__233 = dtb__229) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__229; Frontend_dAst.f_Import_importIsQualified = dtb__230; Frontend_dAst.f_Import_importAlias = dtb__231; Frontend_dAst.f_Import_importRef = dtb__232 }, ((v_normalizeImports mc0) dtb__228))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__233; Frontend_dAst.f_Import_importIsQualified = dtb__230; Frontend_dAst.f_Import_importAlias = dtb__231; Frontend_dAst.f_Import_importRef = dtb__232 }, ((v_normalizeImports mc0) dtb__228))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 845 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module B_dData_dList.t_List) -> (((Loader_dClosure.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__234; f_Module_modulePackageOf = dtb__235; f_Module_moduleImportsOf = dtb__236; f_Module_moduleImplicitImportsOf = dtb__237; f_Module_moduleDeclsOf = dtb__238; f_Module_moduleExportsOf = dtb__239; f_Module_moduleFixitiesOf = dtb__240; f_Module_moduleMacrosOf = dtb__241; f_Module_moduleReexportsOf = dtb__242; f_Module_moduleOpaqueOf = dtb__243; f_Module_moduleExportIndexOf = dtb__244; f_Module_moduleFixFactsOf = dtb__245; f_Module_moduleHasInstances = dtb__246 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 641 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (((v_rootAllows importerPkg) dtb__247) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__248; f_Module_modulePackageOf = dtb__249; f_Module_moduleImportsOf = dtb__250; f_Module_moduleImplicitImportsOf = dtb__251; f_Module_moduleDeclsOf = dtb__252; f_Module_moduleExportsOf = dtb__253; f_Module_moduleFixitiesOf = dtb__254; f_Module_moduleMacrosOf = dtb__255; f_Module_moduleReexportsOf = dtb__256; f_Module_moduleOpaqueOf = dtb__257; f_Module_moduleExportIndexOf = dtb__258; f_Module_moduleFixFactsOf = dtb__259; f_Module_moduleHasInstances = dtb__260 } -> dtb__250
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__261; f_Module_modulePackageOf = dtb__262; f_Module_moduleImportsOf = dtb__263; f_Module_moduleImplicitImportsOf = dtb__264; f_Module_moduleDeclsOf = dtb__265; f_Module_moduleExportsOf = dtb__266; f_Module_moduleFixitiesOf = dtb__267; f_Module_moduleMacrosOf = dtb__268; f_Module_moduleReexportsOf = dtb__269; f_Module_moduleOpaqueOf = dtb__270; f_Module_moduleExportIndexOf = dtb__271; f_Module_moduleFixFactsOf = dtb__272; f_Module_moduleHasInstances = dtb__273 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__274; f_Module_modulePackageOf = dtb__275; f_Module_moduleImportsOf = dtb__276; f_Module_moduleImplicitImportsOf = dtb__277; f_Module_moduleDeclsOf = dtb__278; f_Module_moduleExportsOf = dtb__279; f_Module_moduleFixitiesOf = dtb__280; f_Module_moduleMacrosOf = dtb__281; f_Module_moduleReexportsOf = dtb__282; f_Module_moduleOpaqueOf = dtb__283; f_Module_moduleExportIndexOf = dtb__284; f_Module_moduleFixFactsOf = dtb__285; f_Module_moduleHasInstances = dtb__286 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> (Base_dDiag.C_Check_OkC ((v_moduleDeclsOf dtb__287)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 849 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (mods : t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 35 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__288; f_Module_modulePackageOf = dtb__289; f_Module_moduleImportsOf = dtb__290; f_Module_moduleImplicitImportsOf = dtb__291; f_Module_moduleDeclsOf = dtb__292; f_Module_moduleExportsOf = dtb__293; f_Module_moduleFixitiesOf = dtb__294; f_Module_moduleMacrosOf = dtb__295; f_Module_moduleReexportsOf = dtb__296; f_Module_moduleOpaqueOf = dtb__297; f_Module_moduleExportIndexOf = dtb__298; f_Module_moduleFixFactsOf = dtb__299; f_Module_moduleHasInstances = dtb__300 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOfIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_findModuleIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (Base_dDiag.C_Check_OkC ((v_moduleExportsOf dtb__301)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (let mname = (v_moduleNameOf dtb__302) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__303) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__302)) then true else ((((v_anyModuleCtorTarget dtb__303) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 750 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 36 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__304; f_Module_modulePackageOf = dtb__305; f_Module_moduleImportsOf = dtb__306; f_Module_moduleImplicitImportsOf = dtb__307; f_Module_moduleDeclsOf = dtb__308; f_Module_moduleExportsOf = dtb__309; f_Module_moduleFixitiesOf = dtb__310; f_Module_moduleMacrosOf = dtb__311; f_Module_moduleReexportsOf = dtb__312; f_Module_moduleOpaqueOf = dtb__313; f_Module_moduleExportIndexOf = dtb__314; f_Module_moduleFixFactsOf = dtb__315; f_Module_moduleHasInstances = dtb__316 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleMacrosOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__317; f_Module_modulePackageOf = dtb__318; f_Module_moduleImportsOf = dtb__319; f_Module_moduleImplicitImportsOf = dtb__320; f_Module_moduleDeclsOf = dtb__321; f_Module_moduleExportsOf = dtb__322; f_Module_moduleFixitiesOf = dtb__323; f_Module_moduleMacrosOf = dtb__324; f_Module_moduleReexportsOf = dtb__325; f_Module_moduleOpaqueOf = dtb__326; f_Module_moduleExportIndexOf = dtb__327; f_Module_moduleFixFactsOf = dtb__328; f_Module_moduleHasInstances = dtb__329 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__330; f_Module_modulePackageOf = dtb__331; f_Module_moduleImportsOf = dtb__332; f_Module_moduleImplicitImportsOf = dtb__333; f_Module_moduleDeclsOf = dtb__334; f_Module_moduleExportsOf = dtb__335; f_Module_moduleFixitiesOf = dtb__336; f_Module_moduleMacrosOf = dtb__337; f_Module_moduleReexportsOf = dtb__338; f_Module_moduleOpaqueOf = dtb__339; f_Module_moduleExportIndexOf = dtb__340; f_Module_moduleFixFactsOf = dtb__341; f_Module_moduleHasInstances = dtb__342 } -> dtb__338
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__343; f_Module_modulePackageOf = dtb__344; f_Module_moduleImportsOf = dtb__345; f_Module_moduleImplicitImportsOf = dtb__346; f_Module_moduleDeclsOf = dtb__347; f_Module_moduleExportsOf = dtb__348; f_Module_moduleFixitiesOf = dtb__349; f_Module_moduleMacrosOf = dtb__350; f_Module_moduleReexportsOf = dtb__351; f_Module_moduleOpaqueOf = dtb__352; f_Module_moduleExportIndexOf = dtb__353; f_Module_moduleFixFactsOf = dtb__354; f_Module_moduleHasInstances = dtb__355 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__356; f_Module_modulePackageOf = dtb__357; f_Module_moduleImportsOf = dtb__358; f_Module_moduleImplicitImportsOf = dtb__359; f_Module_moduleDeclsOf = dtb__360; f_Module_moduleExportsOf = dtb__361; f_Module_moduleFixitiesOf = dtb__362; f_Module_moduleMacrosOf = dtb__363; f_Module_moduleReexportsOf = dtb__364; f_Module_moduleOpaqueOf = dtb__365; f_Module_moduleExportIndexOf = dtb__366; f_Module_moduleFixFactsOf = dtb__367; f_Module_moduleHasInstances = dtb__368 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__369; f_Module_modulePackageOf = dtb__370; f_Module_moduleImportsOf = dtb__371; f_Module_moduleImplicitImportsOf = dtb__372; f_Module_moduleDeclsOf = dtb__373; f_Module_moduleExportsOf = dtb__374; f_Module_moduleFixitiesOf = dtb__375; f_Module_moduleMacrosOf = dtb__376; f_Module_moduleReexportsOf = dtb__377; f_Module_moduleOpaqueOf = dtb__378; f_Module_moduleExportIndexOf = dtb__379; f_Module_moduleFixFactsOf = dtb__380; f_Module_moduleHasInstances = dtb__381 } -> dtb__380
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__382; f_Module_modulePackageOf = dtb__383; f_Module_moduleImportsOf = dtb__384; f_Module_moduleImplicitImportsOf = dtb__385; f_Module_moduleDeclsOf = dtb__386; f_Module_moduleExportsOf = dtb__387; f_Module_moduleFixitiesOf = dtb__388; f_Module_moduleMacrosOf = dtb__389; f_Module_moduleReexportsOf = dtb__390; f_Module_moduleOpaqueOf = dtb__391; f_Module_moduleExportIndexOf = dtb__392; f_Module_moduleFixFactsOf = dtb__393; f_Module_moduleHasInstances = dtb__394 } -> dtb__394
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__395; f_Project_projectEntryImports = dtb__396; f_Project_projectImplicitImports = dtb__397; f_Project_projectModules = dtb__398; f_Project_projectEntryPkg = dtb__399; f_Project_projectEntryFixities = dtb__400; f_Project_projectEntryMacros = dtb__401; f_Project_projectEntryName = dtb__402; f_Project_projectEntryModule = dtb__403; f_Project_projectEntryFacts = dtb__404 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__405; f_Project_projectEntryImports = dtb__406; f_Project_projectImplicitImports = dtb__407; f_Project_projectModules = dtb__408; f_Project_projectEntryPkg = dtb__409; f_Project_projectEntryFixities = dtb__410; f_Project_projectEntryMacros = dtb__411; f_Project_projectEntryName = dtb__412; f_Project_projectEntryModule = dtb__413; f_Project_projectEntryFacts = dtb__414 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__415; f_Project_projectEntryImports = dtb__416; f_Project_projectImplicitImports = dtb__417; f_Project_projectModules = dtb__418; f_Project_projectEntryPkg = dtb__419; f_Project_projectEntryFixities = dtb__420; f_Project_projectEntryMacros = dtb__421; f_Project_projectEntryName = dtb__422; f_Project_projectEntryModule = dtb__423; f_Project_projectEntryFacts = dtb__424 } -> dtb__417
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__425; f_Project_projectEntryImports = dtb__426; f_Project_projectImplicitImports = dtb__427; f_Project_projectModules = dtb__428; f_Project_projectEntryPkg = dtb__429; f_Project_projectEntryFixities = dtb__430; f_Project_projectEntryMacros = dtb__431; f_Project_projectEntryName = dtb__432; f_Project_projectEntryModule = dtb__433; f_Project_projectEntryFacts = dtb__434 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__435; f_Project_projectEntryImports = dtb__436; f_Project_projectImplicitImports = dtb__437; f_Project_projectModules = dtb__438; f_Project_projectEntryPkg = dtb__439; f_Project_projectEntryFixities = dtb__440; f_Project_projectEntryMacros = dtb__441; f_Project_projectEntryName = dtb__442; f_Project_projectEntryModule = dtb__443; f_Project_projectEntryFacts = dtb__444 } -> dtb__439
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__445; f_Project_projectEntryImports = dtb__446; f_Project_projectImplicitImports = dtb__447; f_Project_projectModules = dtb__448; f_Project_projectEntryPkg = dtb__449; f_Project_projectEntryFixities = dtb__450; f_Project_projectEntryMacros = dtb__451; f_Project_projectEntryName = dtb__452; f_Project_projectEntryModule = dtb__453; f_Project_projectEntryFacts = dtb__454 } -> dtb__450
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryMacros = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__455; f_Project_projectEntryImports = dtb__456; f_Project_projectImplicitImports = dtb__457; f_Project_projectModules = dtb__458; f_Project_projectEntryPkg = dtb__459; f_Project_projectEntryFixities = dtb__460; f_Project_projectEntryMacros = dtb__461; f_Project_projectEntryName = dtb__462; f_Project_projectEntryModule = dtb__463; f_Project_projectEntryFacts = dtb__464 } -> dtb__461
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__465; f_Project_projectEntryImports = dtb__466; f_Project_projectImplicitImports = dtb__467; f_Project_projectModules = dtb__468; f_Project_projectEntryPkg = dtb__469; f_Project_projectEntryFixities = dtb__470; f_Project_projectEntryMacros = dtb__471; f_Project_projectEntryName = dtb__472; f_Project_projectEntryModule = dtb__473; f_Project_projectEntryFacts = dtb__474 } -> dtb__472
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryModule = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__475; f_Project_projectEntryImports = dtb__476; f_Project_projectImplicitImports = dtb__477; f_Project_projectModules = dtb__478; f_Project_projectEntryPkg = dtb__479; f_Project_projectEntryFixities = dtb__480; f_Project_projectEntryMacros = dtb__481; f_Project_projectEntryName = dtb__482; f_Project_projectEntryModule = dtb__483; f_Project_projectEntryFacts = dtb__484 } -> dtb__483
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__485; f_Project_projectEntryImports = dtb__486; f_Project_projectImplicitImports = dtb__487; f_Project_projectModules = dtb__488; f_Project_projectEntryPkg = dtb__489; f_Project_projectEntryFixities = dtb__490; f_Project_projectEntryMacros = dtb__491; f_Project_projectEntryName = dtb__492; f_Project_projectEntryModule = dtb__493; f_Project_projectEntryFacts = dtb__494 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__495; f_Namespaces_nsCtors = dtb__496; f_Namespaces_nsTypes = dtb__497; f_Namespaces_nsValueSet = dtb__498; f_Namespaces_nsCtorSet = dtb__499; f_Namespaces_nsTypeSet = dtb__500; f_Namespaces_nsCtorCands = dtb__501; f_Namespaces_nsModuleTbl = dtb__502; f_Namespaces_nsOpenNames = dtb__503; f_Namespaces_nsOpenIdx = dtb__504; f_Namespaces_nsRelease = dtb__505; f_Namespaces_nsPackage = dtb__506 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__507; f_Namespaces_nsCtors = dtb__508; f_Namespaces_nsTypes = dtb__509; f_Namespaces_nsValueSet = dtb__510; f_Namespaces_nsCtorSet = dtb__511; f_Namespaces_nsTypeSet = dtb__512; f_Namespaces_nsCtorCands = dtb__513; f_Namespaces_nsModuleTbl = dtb__514; f_Namespaces_nsOpenNames = dtb__515; f_Namespaces_nsOpenIdx = dtb__516; f_Namespaces_nsRelease = dtb__517; f_Namespaces_nsPackage = dtb__518 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__519; f_Namespaces_nsCtors = dtb__520; f_Namespaces_nsTypes = dtb__521; f_Namespaces_nsValueSet = dtb__522; f_Namespaces_nsCtorSet = dtb__523; f_Namespaces_nsTypeSet = dtb__524; f_Namespaces_nsCtorCands = dtb__525; f_Namespaces_nsModuleTbl = dtb__526; f_Namespaces_nsOpenNames = dtb__527; f_Namespaces_nsOpenIdx = dtb__528; f_Namespaces_nsRelease = dtb__529; f_Namespaces_nsPackage = dtb__530 } -> dtb__521
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__531; f_Namespaces_nsCtors = dtb__532; f_Namespaces_nsTypes = dtb__533; f_Namespaces_nsValueSet = dtb__534; f_Namespaces_nsCtorSet = dtb__535; f_Namespaces_nsTypeSet = dtb__536; f_Namespaces_nsCtorCands = dtb__537; f_Namespaces_nsModuleTbl = dtb__538; f_Namespaces_nsOpenNames = dtb__539; f_Namespaces_nsOpenIdx = dtb__540; f_Namespaces_nsRelease = dtb__541; f_Namespaces_nsPackage = dtb__542 } -> dtb__534
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__543; f_Namespaces_nsCtors = dtb__544; f_Namespaces_nsTypes = dtb__545; f_Namespaces_nsValueSet = dtb__546; f_Namespaces_nsCtorSet = dtb__547; f_Namespaces_nsTypeSet = dtb__548; f_Namespaces_nsCtorCands = dtb__549; f_Namespaces_nsModuleTbl = dtb__550; f_Namespaces_nsOpenNames = dtb__551; f_Namespaces_nsOpenIdx = dtb__552; f_Namespaces_nsRelease = dtb__553; f_Namespaces_nsPackage = dtb__554 } -> dtb__547
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__555; f_Namespaces_nsCtors = dtb__556; f_Namespaces_nsTypes = dtb__557; f_Namespaces_nsValueSet = dtb__558; f_Namespaces_nsCtorSet = dtb__559; f_Namespaces_nsTypeSet = dtb__560; f_Namespaces_nsCtorCands = dtb__561; f_Namespaces_nsModuleTbl = dtb__562; f_Namespaces_nsOpenNames = dtb__563; f_Namespaces_nsOpenIdx = dtb__564; f_Namespaces_nsRelease = dtb__565; f_Namespaces_nsPackage = dtb__566 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__567; f_Namespaces_nsCtors = dtb__568; f_Namespaces_nsTypes = dtb__569; f_Namespaces_nsValueSet = dtb__570; f_Namespaces_nsCtorSet = dtb__571; f_Namespaces_nsTypeSet = dtb__572; f_Namespaces_nsCtorCands = dtb__573; f_Namespaces_nsModuleTbl = dtb__574; f_Namespaces_nsOpenNames = dtb__575; f_Namespaces_nsOpenIdx = dtb__576; f_Namespaces_nsRelease = dtb__577; f_Namespaces_nsPackage = dtb__578 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__579; f_Namespaces_nsCtors = dtb__580; f_Namespaces_nsTypes = dtb__581; f_Namespaces_nsValueSet = dtb__582; f_Namespaces_nsCtorSet = dtb__583; f_Namespaces_nsTypeSet = dtb__584; f_Namespaces_nsCtorCands = dtb__585; f_Namespaces_nsModuleTbl = dtb__586; f_Namespaces_nsOpenNames = dtb__587; f_Namespaces_nsOpenIdx = dtb__588; f_Namespaces_nsRelease = dtb__589; f_Namespaces_nsPackage = dtb__590 } -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__591; f_Namespaces_nsCtors = dtb__592; f_Namespaces_nsTypes = dtb__593; f_Namespaces_nsValueSet = dtb__594; f_Namespaces_nsCtorSet = dtb__595; f_Namespaces_nsTypeSet = dtb__596; f_Namespaces_nsCtorCands = dtb__597; f_Namespaces_nsModuleTbl = dtb__598; f_Namespaces_nsOpenNames = dtb__599; f_Namespaces_nsOpenIdx = dtb__600; f_Namespaces_nsRelease = dtb__601; f_Namespaces_nsPackage = dtb__602 } -> dtb__599
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenIdx = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__603; f_Namespaces_nsCtors = dtb__604; f_Namespaces_nsTypes = dtb__605; f_Namespaces_nsValueSet = dtb__606; f_Namespaces_nsCtorSet = dtb__607; f_Namespaces_nsTypeSet = dtb__608; f_Namespaces_nsCtorCands = dtb__609; f_Namespaces_nsModuleTbl = dtb__610; f_Namespaces_nsOpenNames = dtb__611; f_Namespaces_nsOpenIdx = dtb__612; f_Namespaces_nsRelease = dtb__613; f_Namespaces_nsPackage = dtb__614 } -> dtb__612
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__615; f_Namespaces_nsCtors = dtb__616; f_Namespaces_nsTypes = dtb__617; f_Namespaces_nsValueSet = dtb__618; f_Namespaces_nsCtorSet = dtb__619; f_Namespaces_nsTypeSet = dtb__620; f_Namespaces_nsCtorCands = dtb__621; f_Namespaces_nsModuleTbl = dtb__622; f_Namespaces_nsOpenNames = dtb__623; f_Namespaces_nsOpenIdx = dtb__624; f_Namespaces_nsRelease = dtb__625; f_Namespaces_nsPackage = dtb__626 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsPackage = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__627; f_Namespaces_nsCtors = dtb__628; f_Namespaces_nsTypes = dtb__629; f_Namespaces_nsValueSet = dtb__630; f_Namespaces_nsCtorSet = dtb__631; f_Namespaces_nsTypeSet = dtb__632; f_Namespaces_nsCtorCands = dtb__633; f_Namespaces_nsModuleTbl = dtb__634; f_Namespaces_nsOpenNames = dtb__635; f_Namespaces_nsOpenIdx = dtb__636; f_Namespaces_nsRelease = dtb__637; f_Namespaces_nsPackage = dtb__638 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__639; f_ExportEntry_public = dtb__640; f_ExportEntry_target = dtb__641; f_ExportEntry_parent = dtb__642 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__643; f_ExportEntry_public = dtb__644; f_ExportEntry_target = dtb__645; f_ExportEntry_parent = dtb__646 } -> dtb__644
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__647; f_ExportEntry_public = dtb__648; f_ExportEntry_target = dtb__649; f_ExportEntry_parent = dtb__650 } -> dtb__649
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__651; f_ExportEntry_public = dtb__652; f_ExportEntry_target = dtb__653; f_ExportEntry_parent = dtb__654 } -> dtb__654
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__655; f_ExportRef_refTarget = dtb__656; f_ExportRef_refParent = dtb__657 } -> dtb__655
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__658; f_ExportRef_refTarget = dtb__659; f_ExportRef_refParent = dtb__660 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__661; f_ExportRef_refTarget = dtb__662; f_ExportRef_refParent = dtb__663 } -> dtb__663
  | _ -> failwith "DT: impossible branch"
))
