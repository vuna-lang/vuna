open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Module_moduleExportsOf : t_ExportEntry B_dData_dList.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Module_moduleReexportsOf : string B_dData_dList.t_List; f_Module_moduleOpaqueOf : string B_dData_dList.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectModules : t_Module B_dData_dList.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Project_projectEntryName : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string B_dData_dList.t_List; f_Namespaces_nsCtors : string B_dData_dList.t_List; f_Namespaces_nsTypes : string B_dData_dList.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string B_dData_dList.t_List; f_Namespaces_nsRelease : bool }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 99 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (B_dTrait_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dTrait_dEq.v__x61__x61_ v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

# 64 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleAllImportsOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__8; f_Module_modulePackageOf = dtb__9; f_Module_moduleImportsOf = dtb__10; f_Module_moduleImplicitImportsOf = dtb__11; f_Module_moduleDeclsOf = dtb__12; f_Module_moduleExportsOf = dtb__13; f_Module_moduleFixitiesOf = dtb__14; f_Module_moduleReexportsOf = dtb__15; f_Module_moduleOpaqueOf = dtb__16; f_Module_moduleExportIndexOf = dtb__17; f_Module_moduleFixFactsOf = dtb__18 } -> ((B_dData_dList.v_append dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryAllImports = (fun (mc0 : t_Project) -> (match mc0 with
  | { f_Project_projectEntryDecls = dtb__19; f_Project_projectEntryImports = dtb__20; f_Project_projectImplicitImports = dtb__21; f_Project_projectModules = dtb__22; f_Project_projectEntryPkg = dtb__23; f_Project_projectEntryFixities = dtb__24; f_Project_projectEntryName = dtb__25; f_Project_projectEntryFacts = dtb__26 } -> ((B_dData_dList.v_append dtb__20) dtb__21)
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__27) then true else (Frontend_dLexer.v_isDigit dtb__27)) then (v_allIdentChars dtb__28) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (B_dData_dList.dtp_unpack seg) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (Frontend_dLexer.v_isUpperChar dtb__29) then (v_allIdentChars dtb__30) else false)
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (v_validSegment dtb__31) then (match dtb__32 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__32)
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dSource.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__33 -> (v_allSegmentsValid dtb__33)
))

# 138 "Vuna/Compiler/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 156 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 153 "Vuna/Compiler/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 142 "Vuna/Compiler/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 169 "Vuna/Compiler/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 172 "Vuna/Compiler/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 176 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 192 "Vuna/Compiler/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (dtb__34 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__35; B_dData_dPair.f_Pair_second = dtb__36 } -> dtb__36
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 212 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match (dtb__39).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__40)
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (if (v_validSegment dtb__41) then (v_checkImportAliasSyntax dtb__40) else ((Base_dDiag.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__39))) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_InvalidModuleAlias (dtb__41))) dtb__41)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Loader/Modules.vuna"
let v_validateImports = (fun (label : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_checkImportAliasSyntax imports))

# 227 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__42).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__43) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__42), (v_openModuleNamesAll dtb__43))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 236 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if ((Frontend_dAst.v_importName dtb__44) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__44))) else (match (dtb__44).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (if (dtb__46 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__44))) else ((v_findImportModule dtb__45) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__45) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (let prefix = (match (dtb__47).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> dtb__49
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__47).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__47))) else ((v_importByPrefix dtb__48) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__50, dtb__51, dtb__52) -> ((v_importByPrefix mc0) dtb__50)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__53, dtb__54) -> ((v_importByPrefix mc0) dtb__53)
  | Frontend_dAst.C_ExportItem_XBare (dtb__55, dtb__56) -> ((v_importByPrefix mc0) dtb__55)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 251 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_reexportedImportNamesGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__57 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__59, dtb__60, dtb__61) -> (match ((v_findImportModule mc0) dtb__59) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__58) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (if ((B_dData_dList.v_memName dtb__62) mc2) then (((v_reexportedImportNamesGo mc0) dtb__58) mc2) else (((v_reexportedImportNamesGo mc0) dtb__58) (B_dData_dList.C_List__x58__x58_ (dtb__62, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportItem_XModule (dtb__63, dtb__64) -> (match ((v_findImportModule mc0) dtb__63) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__58) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (if ((B_dData_dList.v_memName dtb__65) mc2) then (((v_reexportedImportNamesGo mc0) dtb__58) mc2) else (((v_reexportedImportNamesGo mc0) dtb__58) (B_dData_dList.C_List__x58__x58_ (dtb__65, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((v_qualifiedItemImport mc0) dtb__57) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__58) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (if ((B_dData_dList.v_memName dtb__66) mc2) then (((v_reexportedImportNamesGo mc0) dtb__58) mc2) else (((v_reexportedImportNamesGo mc0) dtb__58) (B_dData_dList.C_List__x58__x58_ (dtb__66, mc2))))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (((v_reexportedImportNamesGo imports) items) B_dData_dList.C_List_Nil))

# 298 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (match dtb__67 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__68; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__69; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__70; Frontend_dAst.f_ModDecl_modDeclExports = dtb__71; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__72; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__73; Frontend_dAst.f_ModDecl_modDeclRef = dtb__74 } -> (if dtb__69 then ((v_reexportedImportNames mc0) dtb__70) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 303 "Vuna/Compiler/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | B_dData_dList.C_List_Nil -> dtb__75
  | _ -> (String.concat "" [dtb__75; ", "; (v__ujoinNames dtb__76)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiag.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 414 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> dtb__77
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (let tail = ((v_exportIndexOfGo dtb__79) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__78).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__78, ((v_entriesByName (dtb__78).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 440 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (if ((B_dData_dList.v_memName (dtb__80).f_ExportEntry_kind) mc0) then ((dtb__80).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__80)) else (((v_lookupExport mc0) mc1) dtb__81))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 458 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if (if ((B_dData_dList.v_memName (dtb__82).f_ExportEntry_kind) mc0) then ((dtb__82).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__82, (((v_filterKinds mc0) mc1) dtb__83))) else (((v_filterKinds mc0) mc1) dtb__83))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 452 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 455 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 466 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 474 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (if (if ((dtb__84).f_ExportEntry_kind = "ctor") then ((dtb__84).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__84, ((v_filterCtors mc0) dtb__85))) else ((v_filterCtors mc0) dtb__85))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 482 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 486 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 489 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 492 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 495 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 498 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 501 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 504 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 507 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 510 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingValueFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> ((Base_dCommon.v_bind (mc0 dtb__86)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportValuesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingValueFrom mc0) dtb__87) mc2)
  | dtb__88 -> ((Base_dCommon.v_bind (((v_modulesExportingValueFrom mc0) dtb__87) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__86; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__88)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 530 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingCtorFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> ((Base_dCommon.v_bind (mc0 dtb__89)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let found = ((v_findExportCtorsIn idx) mc2) in ((Base_dCommon.v_bind (((v_modulesExportingCtorFrom mc0) dtb__90) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = (Obj.magic e) })) found)) more))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingTypeFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> ((Base_dCommon.v_bind (mc0 dtb__91)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportTypesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingTypeFrom mc0) dtb__92) mc2)
  | dtb__93 -> ((Base_dCommon.v_bind (((v_modulesExportingTypeFrom mc0) dtb__92) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__91; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__93)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dPair.f_Pair_first = dtb__96; B_dData_dPair.f_Pair_second = dtb__97 } -> (if ((mc0).f_ExportEntry_target = (dtb__97).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__95) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (if ((v_sameTargetRest (B_dData_dPair.v_secondOf dtb__98)) dtb__99) then (Base_dDiag.C_Check_OkC (dtb__98)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 589 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__100))
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__101) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__101)) else ((v_rootOfName mc0) dtb__102))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u252 : string) (dtb_u_u255 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u256 : string) (dtb_u_u257 : string) (dtb_u_u258 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u259 : string B_dData_dList.t_List) -> (match dtb_u_u255 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u260, dtb_u_u261) -> (let dtb_u_u262 = ((v_modulePath dtb_u_u260) dtb_u_u256) in (Obj.repr ((fun (dtb_u_u267 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u270 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u252) dtb_u_u262) dtb_u_u267) in (if dtb_u_u270 then (if (((v_rootAllows dtb_u_u257) dtb_u_u260) dtb_u_u256) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u252) dtb_u_u261) dtb_u_u256) dtb_u_u257) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u262; B_dData_dPair.f_Pair_second = dtb_u_u260 }, dtb_u_u258))) dtb_u_u259)) dtb_u_u267) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u252) dtb_u_u261) dtb_u_u256) dtb_u_u257) dtb_u_u258) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u260), dtb_u_u259)))) dtb_u_u267)) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u252) dtb_u_u261) dtb_u_u256) dtb_u_u257) dtb_u_u258) dtb_u_u259)) dtb_u_u267)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u272 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb_u_u258); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse dtb_u_u259) } in (Obj.repr ((fun (dtb_u_u273 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u272))))
  | _ -> failwith "DT: impossible branch"
))
# 610 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u260, dtb_u_u261) -> (let dtb_u_u262 = ((v_modulePath dtb_u_u260) mc1) in (let dtb_u_u270 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u262) _u_ueffTok) in (if dtb_u_u270 then (if (((v_rootAllows mc2) dtb_u_u260) mc1) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u261) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u262; B_dData_dPair.f_Pair_second = dtb_u_u260 }, mc3))) mc4)) _u_ueffTok) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u261) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u260), mc4)))) _u_ueffTok)) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u261) mc1) mc2) mc3) mc4)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u272 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc3); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc4) } in dtb_u_u272)
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Loader/Modules.vuna"
let v__ujoinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 628 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dPair.v_secondOf candidate)))

# 632 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 635 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u278 : string) (dtb_u_u281 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u282 : string) (dtb_u_u283 : string) (dtb_u_u284 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u289 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u292 = (((((((v_collectModuleFiles_u_udirect dtb_u_u278) dtb_u_u281) dtb_u_u282) dtb_u_u283) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u289) in (let dtb_u_u293 = (B_dData_dPair.v_firstOf dtb_u_u292) in (let dtb_u_u294 = (B_dData_dPair.v_secondOf dtb_u_u292) in (let dtb_u_u296 = (let dtb_u_u298 = dtb_u_u293 in (match dtb_u_u298 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u299, dtb_u_u300) -> (match dtb_u_u300 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u299))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u284)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u282, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u293))))) dtb_u_u282) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u293))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u294 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u284)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u282, (v__ujoinRootDirs dtb_u_u281)))) dtb_u_u282) (v__ujoinRootDirs dtb_u_u281)))
  | dtb_u_u301 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u284)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u282, (v__ujoinNames dtb_u_u294)))) dtb_u_u282) (v__ujoinNames dtb_u_u294)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u296))))))))

# 635 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u292 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u293 = (B_dData_dPair.v_firstOf dtb_u_u292) in (let dtb_u_u294 = (B_dData_dPair.v_secondOf dtb_u_u292) in (let dtb_u_u296 = (let dtb_u_u298 = dtb_u_u293 in (match dtb_u_u298 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u299, dtb_u_u300) -> (match dtb_u_u300 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u299))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u293))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u293))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u294 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v__ujoinRootDirs roots)))) name) (v__ujoinRootDirs roots)))
  | dtb_u_u301 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u294)))) name) (v__ujoinNames dtb_u_u294)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u296)))))

# 657 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__112; f_Module_modulePackageOf = dtb__113; f_Module_moduleImportsOf = dtb__114; f_Module_moduleImplicitImportsOf = dtb__115; f_Module_moduleDeclsOf = dtb__116; f_Module_moduleExportsOf = dtb__117; f_Module_moduleFixitiesOf = dtb__118; f_Module_moduleReexportsOf = dtb__119; f_Module_moduleOpaqueOf = dtb__120; f_Module_moduleExportIndexOf = dtb__121; f_Module_moduleFixFactsOf = dtb__122 } -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__123, ((v_takeSegsLocal (mc0 - 1)) dtb__124))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (dtb__125).f_ExportEntry_target; B_dData_dPair.f_Pair_second = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 688 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127)) else ((v_dropFirst (mc0 - 1)) dtb__127))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 692 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | { f_Module_moduleNameOf = dtb__130; f_Module_modulePackageOf = dtb__131; f_Module_moduleImportsOf = dtb__132; f_Module_moduleImplicitImportsOf = dtb__133; f_Module_moduleDeclsOf = dtb__134; f_Module_moduleExportsOf = dtb__135; f_Module_moduleFixitiesOf = dtb__136; f_Module_moduleReexportsOf = dtb__137; f_Module_moduleOpaqueOf = dtb__138; f_Module_moduleExportIndexOf = dtb__139; f_Module_moduleFixFactsOf = dtb__140 } -> (if (dtb__130 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__130; f_Module_modulePackageOf = dtb__131; f_Module_moduleImportsOf = dtb__132; f_Module_moduleImplicitImportsOf = dtb__133; f_Module_moduleDeclsOf = dtb__134; f_Module_moduleExportsOf = dtb__135; f_Module_moduleFixitiesOf = dtb__136; f_Module_moduleReexportsOf = dtb__137; f_Module_moduleOpaqueOf = dtb__138; f_Module_moduleExportIndexOf = dtb__139; f_Module_moduleFixFactsOf = dtb__140 })) else ((v_findModule dtb__129) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDecls = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) name) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> (match dtb__141 with
  | { f_Module_moduleNameOf = dtb__142; f_Module_modulePackageOf = dtb__143; f_Module_moduleImportsOf = dtb__144; f_Module_moduleImplicitImportsOf = dtb__145; f_Module_moduleDeclsOf = dtb__146; f_Module_moduleExportsOf = dtb__147; f_Module_moduleFixitiesOf = dtb__148; f_Module_moduleReexportsOf = dtb__149; f_Module_moduleOpaqueOf = dtb__150; f_Module_moduleExportIndexOf = dtb__151; f_Module_moduleFixFactsOf = dtb__152 } -> (Base_dDiag.C_Check_OkC (dtb__146))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 322 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleCtors = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> ((Base_dCommon.v_bind ((v_moduleDecls modules) name)) (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.v_ctorsOf decls))))))

# 742 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((Frontend_dAst.v_ctorName dtb__153) = mc0) then true else ((v_anyCtorNamed mc0) dtb__154))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (let nd_uscrut8 = dtb__155 in (match nd_uscrut8 with
  | Frontend_dAst.C_Decl_DInstance (dtb__157, dtb__158, dtb__159, dtb__160) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DTrait (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DRecord (dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> (if (((v_isMangled mc0) dtb__166) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156))
  | Frontend_dAst.C_Decl_DFun (dtb__173, dtb__174, dtb__175, dtb__176) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DSig (dtb__177, dtb__178, dtb__179, dtb__180) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DExtern (dtb__181, dtb__182, dtb__183, dtb__184) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DAxiom (dtb__185, dtb__186, dtb__187) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156)
  | Frontend_dAst.C_Decl_DData (dtb__188, dtb__189, dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> (if (if (((v_isMangled mc0) dtb__188) mc2) then ((v_anyCtorNamed mc3) dtb__191) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__156))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 747 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__198)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__199))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__200; f_Module_modulePackageOf = dtb__201; f_Module_moduleImportsOf = dtb__202; f_Module_moduleImplicitImportsOf = dtb__203; f_Module_moduleDeclsOf = dtb__204; f_Module_moduleExportsOf = dtb__205; f_Module_moduleFixitiesOf = dtb__206; f_Module_moduleReexportsOf = dtb__207; f_Module_moduleOpaqueOf = dtb__208; f_Module_moduleExportIndexOf = dtb__209; f_Module_moduleFixFactsOf = dtb__210 } -> dtb__200
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dPair.f_Pair_first = (v_moduleNameOf m); B_dData_dPair.f_Pair_second = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 660 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexFuel = (fun (fuel : int) (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findModule modules) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__211))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__211)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (match dtb__212 with
  | { B_dData_dPair.f_Pair_first = dtb__213; B_dData_dPair.f_Pair_second = dtb__214 } -> ((((v_walkNamespaceIndexFuel (fuel - 1)) modules) dtb__213) ((v_dropFirst dtb__214) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 654 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexFuel (1 + (B_dData_dList.v_length segs))) modules) m) segs))

# 354 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (((v_walkNamespaceIndex ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dContainer_dHashMap.v_toList tbl))) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 345 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 328 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_resolveModuleName modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> dtb__219
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOf = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) ((v_resolvedName modules) name)) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (match dtb__220 with
  | { f_Module_moduleNameOf = dtb__221; f_Module_modulePackageOf = dtb__222; f_Module_moduleImportsOf = dtb__223; f_Module_moduleImplicitImportsOf = dtb__224; f_Module_moduleDeclsOf = dtb__225; f_Module_moduleExportsOf = dtb__226; f_Module_moduleFixitiesOf = dtb__227; f_Module_moduleReexportsOf = dtb__228; f_Module_moduleOpaqueOf = dtb__229; f_Module_moduleExportIndexOf = dtb__230; f_Module_moduleFixFactsOf = dtb__231 } -> (Base_dDiag.C_Check_OkC (dtb__226))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 391 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | { Frontend_dAst.f_Import_importName = dtb__234; Frontend_dAst.f_Import_importIsQualified = dtb__235; Frontend_dAst.f_Import_importAlias = dtb__236; Frontend_dAst.f_Import_importRef = dtb__237 } -> (match ((v_resolveModuleName mc0) dtb__234) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__234; Frontend_dAst.f_Import_importIsQualified = dtb__235; Frontend_dAst.f_Import_importAlias = dtb__236; Frontend_dAst.f_Import_importRef = dtb__237 }, ((v_normalizeImports mc0) dtb__233)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (if (dtb__238 = dtb__234) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__234; Frontend_dAst.f_Import_importIsQualified = dtb__235; Frontend_dAst.f_Import_importAlias = dtb__236; Frontend_dAst.f_Import_importRef = dtb__237 }, ((v_normalizeImports mc0) dtb__233))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__238; Frontend_dAst.f_Import_importIsQualified = dtb__235; Frontend_dAst.f_Import_importAlias = dtb__236; Frontend_dAst.f_Import_importRef = dtb__237 }, ((v_normalizeImports mc0) dtb__233))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModule = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) ((v_resolvedName modules) name)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (Base_dDiag.C_Check_OkC ((dtb__239).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> dtb__240
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((v_resolvedNameIn tbl) name)) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (Base_dDiag.C_Check_OkC ((dtb__241).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValue = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 525 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 540 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtor = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 545 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 560 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 564 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingType = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 28 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__242; f_Module_modulePackageOf = dtb__243; f_Module_moduleImportsOf = dtb__244; f_Module_moduleImplicitImportsOf = dtb__245; f_Module_moduleDeclsOf = dtb__246; f_Module_moduleExportsOf = dtb__247; f_Module_moduleFixitiesOf = dtb__248; f_Module_moduleReexportsOf = dtb__249; f_Module_moduleOpaqueOf = dtb__250; f_Module_moduleExportIndexOf = dtb__251; f_Module_moduleFixFactsOf = dtb__252 } -> dtb__243
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (((v_rootAllows importerPkg) dtb__253) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__254; f_Module_modulePackageOf = dtb__255; f_Module_moduleImportsOf = dtb__256; f_Module_moduleImplicitImportsOf = dtb__257; f_Module_moduleDeclsOf = dtb__258; f_Module_moduleExportsOf = dtb__259; f_Module_moduleFixitiesOf = dtb__260; f_Module_moduleReexportsOf = dtb__261; f_Module_moduleOpaqueOf = dtb__262; f_Module_moduleExportIndexOf = dtb__263; f_Module_moduleFixFactsOf = dtb__264 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__265; f_Module_modulePackageOf = dtb__266; f_Module_moduleImportsOf = dtb__267; f_Module_moduleImplicitImportsOf = dtb__268; f_Module_moduleDeclsOf = dtb__269; f_Module_moduleExportsOf = dtb__270; f_Module_moduleFixitiesOf = dtb__271; f_Module_moduleReexportsOf = dtb__272; f_Module_moduleOpaqueOf = dtb__273; f_Module_moduleExportIndexOf = dtb__274; f_Module_moduleFixFactsOf = dtb__275 } -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__276; f_Module_modulePackageOf = dtb__277; f_Module_moduleImportsOf = dtb__278; f_Module_moduleImplicitImportsOf = dtb__279; f_Module_moduleDeclsOf = dtb__280; f_Module_moduleExportsOf = dtb__281; f_Module_moduleFixitiesOf = dtb__282; f_Module_moduleReexportsOf = dtb__283; f_Module_moduleOpaqueOf = dtb__284; f_Module_moduleExportIndexOf = dtb__285; f_Module_moduleFixFactsOf = dtb__286 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (let mname = (v_moduleNameOf dtb__287) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__288) mc1) mc2) mc3) else (if (((((v_isCtorTargetInDecls mname) mc1) mc2) mc3) (v_moduleDeclsOf dtb__287)) then true else ((((v_anyModuleCtorTarget dtb__288) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 703 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__289; f_Module_modulePackageOf = dtb__290; f_Module_moduleImportsOf = dtb__291; f_Module_moduleImplicitImportsOf = dtb__292; f_Module_moduleDeclsOf = dtb__293; f_Module_moduleExportsOf = dtb__294; f_Module_moduleFixitiesOf = dtb__295; f_Module_moduleReexportsOf = dtb__296; f_Module_moduleOpaqueOf = dtb__297; f_Module_moduleExportIndexOf = dtb__298; f_Module_moduleFixFactsOf = dtb__299 } -> dtb__294
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__300; f_Module_modulePackageOf = dtb__301; f_Module_moduleImportsOf = dtb__302; f_Module_moduleImplicitImportsOf = dtb__303; f_Module_moduleDeclsOf = dtb__304; f_Module_moduleExportsOf = dtb__305; f_Module_moduleFixitiesOf = dtb__306; f_Module_moduleReexportsOf = dtb__307; f_Module_moduleOpaqueOf = dtb__308; f_Module_moduleExportIndexOf = dtb__309; f_Module_moduleFixFactsOf = dtb__310 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__311; f_Module_modulePackageOf = dtb__312; f_Module_moduleImportsOf = dtb__313; f_Module_moduleImplicitImportsOf = dtb__314; f_Module_moduleDeclsOf = dtb__315; f_Module_moduleExportsOf = dtb__316; f_Module_moduleFixitiesOf = dtb__317; f_Module_moduleReexportsOf = dtb__318; f_Module_moduleOpaqueOf = dtb__319; f_Module_moduleExportIndexOf = dtb__320; f_Module_moduleFixFactsOf = dtb__321 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__322; f_Module_modulePackageOf = dtb__323; f_Module_moduleImportsOf = dtb__324; f_Module_moduleImplicitImportsOf = dtb__325; f_Module_moduleDeclsOf = dtb__326; f_Module_moduleExportsOf = dtb__327; f_Module_moduleFixitiesOf = dtb__328; f_Module_moduleReexportsOf = dtb__329; f_Module_moduleOpaqueOf = dtb__330; f_Module_moduleExportIndexOf = dtb__331; f_Module_moduleFixFactsOf = dtb__332 } -> dtb__330
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__333; f_Module_modulePackageOf = dtb__334; f_Module_moduleImportsOf = dtb__335; f_Module_moduleImplicitImportsOf = dtb__336; f_Module_moduleDeclsOf = dtb__337; f_Module_moduleExportsOf = dtb__338; f_Module_moduleFixitiesOf = dtb__339; f_Module_moduleReexportsOf = dtb__340; f_Module_moduleOpaqueOf = dtb__341; f_Module_moduleExportIndexOf = dtb__342; f_Module_moduleFixFactsOf = dtb__343 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__344; f_Module_modulePackageOf = dtb__345; f_Module_moduleImportsOf = dtb__346; f_Module_moduleImplicitImportsOf = dtb__347; f_Module_moduleDeclsOf = dtb__348; f_Module_moduleExportsOf = dtb__349; f_Module_moduleFixitiesOf = dtb__350; f_Module_moduleReexportsOf = dtb__351; f_Module_moduleOpaqueOf = dtb__352; f_Module_moduleExportIndexOf = dtb__353; f_Module_moduleFixFactsOf = dtb__354 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__355; f_Project_projectEntryImports = dtb__356; f_Project_projectImplicitImports = dtb__357; f_Project_projectModules = dtb__358; f_Project_projectEntryPkg = dtb__359; f_Project_projectEntryFixities = dtb__360; f_Project_projectEntryName = dtb__361; f_Project_projectEntryFacts = dtb__362 } -> dtb__355
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__363; f_Project_projectEntryImports = dtb__364; f_Project_projectImplicitImports = dtb__365; f_Project_projectModules = dtb__366; f_Project_projectEntryPkg = dtb__367; f_Project_projectEntryFixities = dtb__368; f_Project_projectEntryName = dtb__369; f_Project_projectEntryFacts = dtb__370 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__371; f_Project_projectEntryImports = dtb__372; f_Project_projectImplicitImports = dtb__373; f_Project_projectModules = dtb__374; f_Project_projectEntryPkg = dtb__375; f_Project_projectEntryFixities = dtb__376; f_Project_projectEntryName = dtb__377; f_Project_projectEntryFacts = dtb__378 } -> dtb__373
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__379; f_Project_projectEntryImports = dtb__380; f_Project_projectImplicitImports = dtb__381; f_Project_projectModules = dtb__382; f_Project_projectEntryPkg = dtb__383; f_Project_projectEntryFixities = dtb__384; f_Project_projectEntryName = dtb__385; f_Project_projectEntryFacts = dtb__386 } -> dtb__382
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__387; f_Project_projectEntryImports = dtb__388; f_Project_projectImplicitImports = dtb__389; f_Project_projectModules = dtb__390; f_Project_projectEntryPkg = dtb__391; f_Project_projectEntryFixities = dtb__392; f_Project_projectEntryName = dtb__393; f_Project_projectEntryFacts = dtb__394 } -> dtb__391
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__395; f_Project_projectEntryImports = dtb__396; f_Project_projectImplicitImports = dtb__397; f_Project_projectModules = dtb__398; f_Project_projectEntryPkg = dtb__399; f_Project_projectEntryFixities = dtb__400; f_Project_projectEntryName = dtb__401; f_Project_projectEntryFacts = dtb__402 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__403; f_Project_projectEntryImports = dtb__404; f_Project_projectImplicitImports = dtb__405; f_Project_projectModules = dtb__406; f_Project_projectEntryPkg = dtb__407; f_Project_projectEntryFixities = dtb__408; f_Project_projectEntryName = dtb__409; f_Project_projectEntryFacts = dtb__410 } -> dtb__409
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__411; f_Project_projectEntryImports = dtb__412; f_Project_projectImplicitImports = dtb__413; f_Project_projectModules = dtb__414; f_Project_projectEntryPkg = dtb__415; f_Project_projectEntryFixities = dtb__416; f_Project_projectEntryName = dtb__417; f_Project_projectEntryFacts = dtb__418 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__419; f_Namespaces_nsCtors = dtb__420; f_Namespaces_nsTypes = dtb__421; f_Namespaces_nsValueSet = dtb__422; f_Namespaces_nsCtorSet = dtb__423; f_Namespaces_nsTypeSet = dtb__424; f_Namespaces_nsCtorCands = dtb__425; f_Namespaces_nsModuleTbl = dtb__426; f_Namespaces_nsOpenNames = dtb__427; f_Namespaces_nsRelease = dtb__428 } -> dtb__419
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__429; f_Namespaces_nsCtors = dtb__430; f_Namespaces_nsTypes = dtb__431; f_Namespaces_nsValueSet = dtb__432; f_Namespaces_nsCtorSet = dtb__433; f_Namespaces_nsTypeSet = dtb__434; f_Namespaces_nsCtorCands = dtb__435; f_Namespaces_nsModuleTbl = dtb__436; f_Namespaces_nsOpenNames = dtb__437; f_Namespaces_nsRelease = dtb__438 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__439; f_Namespaces_nsCtors = dtb__440; f_Namespaces_nsTypes = dtb__441; f_Namespaces_nsValueSet = dtb__442; f_Namespaces_nsCtorSet = dtb__443; f_Namespaces_nsTypeSet = dtb__444; f_Namespaces_nsCtorCands = dtb__445; f_Namespaces_nsModuleTbl = dtb__446; f_Namespaces_nsOpenNames = dtb__447; f_Namespaces_nsRelease = dtb__448 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__449; f_Namespaces_nsCtors = dtb__450; f_Namespaces_nsTypes = dtb__451; f_Namespaces_nsValueSet = dtb__452; f_Namespaces_nsCtorSet = dtb__453; f_Namespaces_nsTypeSet = dtb__454; f_Namespaces_nsCtorCands = dtb__455; f_Namespaces_nsModuleTbl = dtb__456; f_Namespaces_nsOpenNames = dtb__457; f_Namespaces_nsRelease = dtb__458 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__459; f_Namespaces_nsCtors = dtb__460; f_Namespaces_nsTypes = dtb__461; f_Namespaces_nsValueSet = dtb__462; f_Namespaces_nsCtorSet = dtb__463; f_Namespaces_nsTypeSet = dtb__464; f_Namespaces_nsCtorCands = dtb__465; f_Namespaces_nsModuleTbl = dtb__466; f_Namespaces_nsOpenNames = dtb__467; f_Namespaces_nsRelease = dtb__468 } -> dtb__463
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__469; f_Namespaces_nsCtors = dtb__470; f_Namespaces_nsTypes = dtb__471; f_Namespaces_nsValueSet = dtb__472; f_Namespaces_nsCtorSet = dtb__473; f_Namespaces_nsTypeSet = dtb__474; f_Namespaces_nsCtorCands = dtb__475; f_Namespaces_nsModuleTbl = dtb__476; f_Namespaces_nsOpenNames = dtb__477; f_Namespaces_nsRelease = dtb__478 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__479; f_Namespaces_nsCtors = dtb__480; f_Namespaces_nsTypes = dtb__481; f_Namespaces_nsValueSet = dtb__482; f_Namespaces_nsCtorSet = dtb__483; f_Namespaces_nsTypeSet = dtb__484; f_Namespaces_nsCtorCands = dtb__485; f_Namespaces_nsModuleTbl = dtb__486; f_Namespaces_nsOpenNames = dtb__487; f_Namespaces_nsRelease = dtb__488 } -> dtb__485
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__489; f_Namespaces_nsCtors = dtb__490; f_Namespaces_nsTypes = dtb__491; f_Namespaces_nsValueSet = dtb__492; f_Namespaces_nsCtorSet = dtb__493; f_Namespaces_nsTypeSet = dtb__494; f_Namespaces_nsCtorCands = dtb__495; f_Namespaces_nsModuleTbl = dtb__496; f_Namespaces_nsOpenNames = dtb__497; f_Namespaces_nsRelease = dtb__498 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__499; f_Namespaces_nsCtors = dtb__500; f_Namespaces_nsTypes = dtb__501; f_Namespaces_nsValueSet = dtb__502; f_Namespaces_nsCtorSet = dtb__503; f_Namespaces_nsTypeSet = dtb__504; f_Namespaces_nsCtorCands = dtb__505; f_Namespaces_nsModuleTbl = dtb__506; f_Namespaces_nsOpenNames = dtb__507; f_Namespaces_nsRelease = dtb__508 } -> dtb__507
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__509; f_Namespaces_nsCtors = dtb__510; f_Namespaces_nsTypes = dtb__511; f_Namespaces_nsValueSet = dtb__512; f_Namespaces_nsCtorSet = dtb__513; f_Namespaces_nsTypeSet = dtb__514; f_Namespaces_nsCtorCands = dtb__515; f_Namespaces_nsModuleTbl = dtb__516; f_Namespaces_nsOpenNames = dtb__517; f_Namespaces_nsRelease = dtb__518 } -> dtb__518
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__519; f_ExportEntry_public = dtb__520; f_ExportEntry_target = dtb__521; f_ExportEntry_parent = dtb__522 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__523; f_ExportEntry_public = dtb__524; f_ExportEntry_target = dtb__525; f_ExportEntry_parent = dtb__526 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__527; f_ExportEntry_public = dtb__528; f_ExportEntry_target = dtb__529; f_ExportEntry_parent = dtb__530 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__531; f_ExportEntry_public = dtb__532; f_ExportEntry_target = dtb__533; f_ExportEntry_parent = dtb__534 } -> dtb__534
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__535; f_ExportRef_refTarget = dtb__536; f_ExportRef_refParent = dtb__537 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__538; f_ExportRef_refTarget = dtb__539; f_ExportRef_refParent = dtb__540 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__541; f_ExportRef_refTarget = dtb__542; f_ExportRef_refParent = dtb__543 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))
