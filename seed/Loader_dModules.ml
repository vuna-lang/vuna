open Vuna_runtime
type t_Module = { f_Module_moduleNameOf : string; f_Module_modulePackageOf : string; f_Module_moduleImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleImplicitImportsOf : Frontend_dAst.t_Import B_dData_dList.t_List; f_Module_moduleDeclsOf : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Module_moduleExportsOf : t_ExportEntry B_dData_dList.t_List; f_Module_moduleFixitiesOf : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Module_moduleReexportsOf : string B_dData_dList.t_List; f_Module_moduleOpaqueOf : string B_dData_dList.t_List; f_Module_moduleExportIndexOf : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Module_moduleFixFactsOf : Frontend_dCst.t_FixityFacts; f_Module_moduleHasInstances : bool }
and t_Project = { f_Project_projectEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_Project_projectEntryImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_Project_projectModules : t_Module B_dData_dList.t_List; f_Project_projectEntryPkg : string; f_Project_projectEntryFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_Project_projectEntryName : string; f_Project_projectEntryFacts : Frontend_dCst.t_FixityFacts }
and t_Namespaces = { f_Namespaces_nsValues : string B_dData_dList.t_List; f_Namespaces_nsCtors : string B_dData_dList.t_List; f_Namespaces_nsTypes : string B_dData_dList.t_List; f_Namespaces_nsValueSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsTypeSet : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsCtorCands : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Namespaces_nsModuleTbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap; f_Namespaces_nsOpenNames : string B_dData_dList.t_List; f_Namespaces_nsRelease : bool }
and t_ExportEntry = { f_ExportEntry_kind : string; f_ExportEntry_public : string; f_ExportEntry_target : string; f_ExportEntry_parent : string }
and t_ExportRef = { f_ExportRef_refKind : string; f_ExportRef_refTarget : string; f_ExportRef_refParent : string }

# 104 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry = (B_dTrait_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | { f_ExportEntry_kind = dtb__0; f_ExportEntry_public = dtb__1; f_ExportEntry_target = dtb__2; f_ExportEntry_parent = dtb__3 } -> (match sy with
  | { f_ExportEntry_kind = dtb__4; f_ExportEntry_public = dtb__5; f_ExportEntry_target = dtb__6; f_ExportEntry_parent = dtb__7 } -> (if (dtb__0 = dtb__4) then (if (dtb__1 = dtb__5) then (if (dtb__2 = dtb__6) then (dtb__3 = dtb__7) else false) else false) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dTrait_dEq.v__x61__x61_ v_Eq_u018fc178ff3df1b4_uVuna_x36_46_x36_Compiler_x36_46_x36_Loader_x36_46_x36_Modules_x36_46_x36_ExportEntry) sx) sy) then false else true))))

# 69 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleAllImportsOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__8; f_Module_modulePackageOf = dtb__9; f_Module_moduleImportsOf = dtb__10; f_Module_moduleImplicitImportsOf = dtb__11; f_Module_moduleDeclsOf = dtb__12; f_Module_moduleExportsOf = dtb__13; f_Module_moduleFixitiesOf = dtb__14; f_Module_moduleReexportsOf = dtb__15; f_Module_moduleOpaqueOf = dtb__16; f_Module_moduleExportIndexOf = dtb__17; f_Module_moduleFixFactsOf = dtb__18; f_Module_moduleHasInstances = dtb__19 } -> ((B_dData_dList.v_append dtb__10) dtb__11)
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryAllImports = (fun (mc0 : t_Project) -> (match mc0 with
  | { f_Project_projectEntryDecls = dtb__20; f_Project_projectEntryImports = dtb__21; f_Project_projectImplicitImports = dtb__22; f_Project_projectModules = dtb__23; f_Project_projectEntryPkg = dtb__24; f_Project_projectEntryFixities = dtb__25; f_Project_projectEntryName = dtb__26; f_Project_projectEntryFacts = dtb__27 } -> ((B_dData_dList.v_append dtb__21) dtb__22)
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allIdentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (if (Frontend_dLexer.v_isIdentStart dtb__28) then true else (Frontend_dLexer.v_isDigit dtb__28)) then (v_allIdentChars dtb__29) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Loader/Modules.vuna"
let v_validSegment = (fun (seg : string) -> (match (B_dData_dList.dtp_unpack seg) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (Frontend_dLexer.v_isUpperChar dtb__30) then (v_allIdentChars dtb__31) else false)
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_allSegmentsValid = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (v_validSegment dtb__32) then (match dtb__33 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_allSegmentsValid dtb__33)
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Compiler/Loader/Modules.vuna"
let v_validModuleName = (fun (name : string) -> (match (Base_dSource.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> false
  | dtb__34 -> (v_allSegmentsValid dtb__34)
))

# 143 "Vuna/Compiler/Loader/Modules.vuna"
let v_mangle = (fun (prefix : string) (name : string) -> (if (prefix = "") then name else (String.concat "" [prefix; "."; name])))

# 161 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sliceEqGo = (fun (i : int) (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = src in let k = (srcOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = dst in let k = (dstOff + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((((((v_sliceEqGo (i + 1)) srcOff) src) dstOff) dst) n) (fuel - 1)) else false))))

# 158 "Vuna/Compiler/Loader/Modules.vuna"
let v_sliceEq = (fun (srcOff : int) (src : string) (dstOff : int) (dst : string) (n : int) -> (((((((v_sliceEqGo 0) srcOff) src) dstOff) dst) n) n))

# 147 "Vuna/Compiler/Loader/Modules.vuna"
let v_isMangled = (fun (prefix : string) (name : string) (target : string) -> (if (prefix = "") then (name = target) else (let lp = (String.length prefix) in (let ln = (String.length name) in (if (if (if ((String.length target) = ((lp + 1) + ln)) then ((let b = target in let k = lp in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) prefix) 0) target) lp) else false) then (((((v_sliceEq 0) name) (lp + 1)) target) ln) else false)))))

# 174 "Vuna/Compiler/Loader/Modules.vuna"
let v_ctorCanonical = (fun (prefix : string) (dname : string) (cname : string) -> ((v_mangle prefix) (String.concat "" [dname; "."; cname])))

# 177 "Vuna/Compiler/Loader/Modules.vuna"
let v_importModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_map Frontend_dAst.v_importName) imports))

# 181 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImportSite = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 197 "Vuna/Compiler/Loader/Modules.vuna"
let v_aliasIs = (fun (q : string) (imp : Frontend_dAst.t_Import) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (dtb__35 = q)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Loader/Modules.vuna"
let v_lastSegment = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = dtb__37 } -> dtb__37
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Loader/Modules.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifierCandidates = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (q : string) -> (let strong = (B_dData_dList.v_nubNames ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((Frontend_dAst.v_importName imp) = q))) imports))) ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_aliasIs q) imp))) imports)))) in (if (v_notEmptyList strong) then strong else (B_dData_dList.v_nubNames ((B_dData_dList.v_map Frontend_dAst.v_importName) ((B_dData_dList.v_filter (fun (imp : Frontend_dAst.t_Import) -> ((v_lastSegment (Frontend_dAst.v_importName imp)) = q))) imports))))))

# 217 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_checkImportAliasSyntax = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match (dtb__40).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkImportAliasSyntax dtb__41)
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (if (v_validSegment dtb__42) then (v_checkImportAliasSyntax dtb__41) else ((Base_dDiag.v_onErrDiag (v_withImportSite (Frontend_dAst.v_importSpan dtb__40))) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_InvalidModuleAlias (dtb__42))) dtb__42)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Loader/Modules.vuna"
let v_validateImports = (fun (label : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_checkImportAliasSyntax imports))

# 232 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_openModuleNamesAll = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (dtb__43).Frontend_dAst.f_Import_importIsQualified then (v_openModuleNamesAll dtb__44) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.v_importName dtb__43), (v_openModuleNamesAll dtb__44))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Loader/Modules.vuna"
let v_openModuleNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_nubNames (v_openModuleNamesAll imports)))

# 241 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findImportModule = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (if ((Frontend_dAst.v_importName dtb__45) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__45))) else (match (dtb__45).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (if (dtb__47 = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__45))) else ((v_findImportModule dtb__46) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findImportModule dtb__46) mc1)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_importByPrefix = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (let prefix = (match (dtb__48).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> dtb__50
  | B_dData_dMaybe.C_Maybe_Nothing -> (dtb__48).Frontend_dAst.f_Import_importName
  | _ -> failwith "DT: impossible branch"
) in (if ((B_dData_dString.v_startsWith (prefix ^ ".")) mc1) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_importName dtb__48))) else ((v_importByPrefix dtb__49) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Loader/Modules.vuna"
let v_qualifiedItemImport = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem) -> (match mc1 with
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__51, dtb__52, dtb__53) -> ((v_importByPrefix mc0) dtb__51)
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__54, dtb__55) -> ((v_importByPrefix mc0) dtb__54)
  | Frontend_dAst.C_ExportItem_XBare (dtb__56, dtb__57) -> ((v_importByPrefix mc0) dtb__56)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 256 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_reexportedImportNamesGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__60, dtb__61, dtb__62) -> (match ((v_findImportModule mc0) dtb__60) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__59) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (if ((B_dData_dList.v_memName dtb__63) mc2) then (((v_reexportedImportNamesGo mc0) dtb__59) mc2) else (((v_reexportedImportNamesGo mc0) dtb__59) (B_dData_dList.C_List__x58__x58_ (dtb__63, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportItem_XModule (dtb__64, dtb__65) -> (match ((v_findImportModule mc0) dtb__64) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__59) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (if ((B_dData_dList.v_memName dtb__66) mc2) then (((v_reexportedImportNamesGo mc0) dtb__59) mc2) else (((v_reexportedImportNamesGo mc0) dtb__59) (B_dData_dList.C_List__x58__x58_ (dtb__66, mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((v_qualifiedItemImport mc0) dtb__58) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_reexportedImportNamesGo mc0) dtb__59) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (if ((B_dData_dList.v_memName dtb__67) mc2) then (((v_reexportedImportNamesGo mc0) dtb__59) mc2) else (((v_reexportedImportNamesGo mc0) dtb__59) (B_dData_dList.C_List__x58__x58_ (dtb__67, mc2))))
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNames = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (((v_reexportedImportNamesGo imports) items) B_dData_dList.C_List_Nil))

# 303 "Vuna/Compiler/Loader/Modules.vuna"
let v_reexportedImportNamesOfHeader = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (match dtb__68 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__69; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__70; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__71; Frontend_dAst.f_ModDecl_modDeclExports = dtb__72; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__73; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__74; Frontend_dAst.f_ModDecl_modDeclRef = dtb__75 } -> (if dtb__70 then ((v_reexportedImportNames mc0) dtb__71) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 308 "Vuna/Compiler/Loader/Modules.vuna"
let rec v__ujoinNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List_Nil -> dtb__76
  | _ -> (String.concat "" [dtb__76; ", "; (v__ujoinNames dtb__77)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Loader/Modules.vuna"
let v_missingModule = (fun (name : string) -> (Base_dDiag.v_icInternal (String.concat "" ["module "; name; " is not loaded (import list and module table disagree)"])))

# 419 "Vuna/Compiler/Loader/Modules.vuna"
let v_entriesByName = (fun (name : string) (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> dtb__78
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_exportIndexOfGo = (fun (mc0 : t_ExportEntry B_dData_dList.t_List) (mc1 : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (let tail = ((v_exportIndexOfGo dtb__80) mc1) in (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__79).f_ExportEntry_public) (B_dData_dList.C_List__x58__x58_ (dtb__79, ((v_entriesByName (dtb__79).f_ExportEntry_public) tail)))) tail))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOf = (fun (entries : t_ExportEntry B_dData_dList.t_List) -> ((v_exportIndexOfGo entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 445 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_lookupExport = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (if ((B_dData_dList.v_memName (dtb__81).f_ExportEntry_kind) mc0) then ((dtb__81).f_ExportEntry_public = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__81)) else (((v_lookupExport mc0) mc1) dtb__82))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValue = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 463 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (if ((B_dData_dList.v_memName (dtb__83).f_ExportEntry_kind) mc0) then ((dtb__83).f_ExportEntry_public = mc1) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__83, (((v_filterKinds mc0) mc1) dtb__84))) else (((v_filterKinds mc0) mc1) dtb__84))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValues = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) entries))

# 457 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypes = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 460 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModules = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 471 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtor = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) entries))

# 479 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_filterCtors = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (if (if ((dtb__85).f_ExportEntry_kind = "ctor") then ((dtb__85).f_ExportEntry_public = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__85, ((v_filterCtors mc0) dtb__86))) else ((v_filterCtors mc0) dtb__86))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtors = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> ((v_filterCtors name) entries))

# 487 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportType = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) entries))

# 491 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModule = (fun (entries : t_ExportEntry B_dData_dList.t_List) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) entries))

# 494 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportModuleIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("module", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 497 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValueIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 500 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportValuesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("val", (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))))) name) ((v_entriesByName name) idx)))

# 503 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypesIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_filterKinds (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 506 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("ctor", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 509 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportCtorsIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((v_filterCtors name) ((v_entriesByName name) idx)))

# 512 "Vuna/Compiler/Loader/Modules.vuna"
let v_findExportTypeIn = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (((v_lookupExport (B_dData_dList.C_List__x58__x58_ ("type", B_dData_dList.C_List_Nil))) name) ((v_entriesByName name) idx)))

# 515 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingValueFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> ((Base_dCommon.v_bind (mc0 dtb__87)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportValuesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingValueFrom mc0) dtb__88) mc2)
  | dtb__89 -> ((Base_dCommon.v_bind (((v_modulesExportingValueFrom mc0) dtb__88) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__89)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingCtorFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> ((Base_dCommon.v_bind (mc0 dtb__90)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (let found = ((v_findExportCtorsIn idx) mc2) in ((Base_dCommon.v_bind (((v_modulesExportingCtorFrom mc0) dtb__91) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__90; B_dData_dPair.f_Pair_second = (Obj.magic e) })) found)) more))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_modulesExportingTypeFrom = (fun (mc0 : (string) -> (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap Base_dDiag.t_Check) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> ((Base_dCommon.v_bind (mc0 dtb__92)) (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((v_findExportTypesIn idx) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_modulesExportingTypeFrom mc0) dtb__93) mc2)
  | dtb__94 -> ((Base_dCommon.v_bind (((v_modulesExportingTypeFrom mc0) dtb__93) mc2)) (fun (more : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : t_ExportEntry) -> { B_dData_dPair.f_Pair_first = dtb__92; B_dData_dPair.f_Pair_second = (Obj.magic e) })) dtb__94)) more)))))
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_sameTargetRest = (fun (mc0 : t_ExportEntry) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dPair.f_Pair_first = dtb__97; B_dData_dPair.f_Pair_second = dtb__98 } -> (if ((mc0).f_ExportEntry_target = (dtb__98).f_ExportEntry_target) then ((v_sameTargetRest mc0) dtb__96) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Loader/Modules.vuna"
let v_unifyEntryPairs = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : (string, t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (if ((v_sameTargetRest (B_dData_dPair.v_secondOf dtb__99)) dtb__100) then (Base_dDiag.C_Check_OkC (dtb__99)) else (let mods = (v__ujoinNames ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100)))) in ((((Base_dDiagnostics_dRn.v_rnNoLoc3 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousName (mc1, mc2, mods))) mc1) mc2) mods)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "unifyEntryPairs: empty candidates")
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePath = (fun (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; (Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot name)); ".vuna"]))

# 594 "Vuna/Compiler/Loader/Modules.vuna"
let v_rootAllows = (fun (importerPkg : string) (root : Frontend_dPackages_dPkg.t_Root) (name : string) -> (match (root).Frontend_dPackages_dPkg.f_Root_rootExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (if ((Frontend_dPackages_dPkg.v_rootName root) = importerPkg) then true else ((B_dData_dList.v_memName name) dtb__101))
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__102) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__102)) else ((v_rootOfName mc0) dtb__103))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_collectModuleFiles = (fun (dtb_u_u253 : string) (dtb_u_u256 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u257 : string) (dtb_u_u258 : string) (dtb_u_u259 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u260 : string B_dData_dList.t_List) -> (match dtb_u_u256 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u261, dtb_u_u262) -> (let dtb_u_u263 = ((v_modulePath dtb_u_u261) dtb_u_u257) in (Obj.repr ((fun (dtb_u_u268 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u271 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u253) dtb_u_u263) dtb_u_u268) in (if dtb_u_u271 then (if (((v_rootAllows dtb_u_u258) dtb_u_u261) dtb_u_u257) then ((Obj.magic ((((((v_collectModuleFiles dtb_u_u253) dtb_u_u262) dtb_u_u257) dtb_u_u258) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u263; B_dData_dPair.f_Pair_second = dtb_u_u261 }, dtb_u_u259))) dtb_u_u260)) dtb_u_u268) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u253) dtb_u_u262) dtb_u_u257) dtb_u_u258) dtb_u_u259) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u261), dtb_u_u260)))) dtb_u_u268)) else ((Obj.magic ((((((v_collectModuleFiles dtb_u_u253) dtb_u_u262) dtb_u_u257) dtb_u_u258) dtb_u_u259) dtb_u_u260)) dtb_u_u268)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u273 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb_u_u259); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse dtb_u_u260) } in (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u273))))
  | _ -> failwith "DT: impossible branch"
))
# 616 "Vuna/Compiler/Loader/Modules.vuna"
and v_collectModuleFiles_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u261, dtb_u_u262) -> (let dtb_u_u263 = ((v_modulePath dtb_u_u261) mc1) in (let dtb_u_u271 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u263) _u_ueffTok) in (if dtb_u_u271 then (if (((v_rootAllows mc2) dtb_u_u261) mc1) then ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u262) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u263; B_dData_dPair.f_Pair_second = dtb_u_u261 }, mc3))) mc4)) _u_ueffTok) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u262) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_rootName dtb_u_u261), mc4)))) _u_ueffTok)) else ((Obj.magic ((((((v_collectModuleFiles nFs) dtb_u_u262) mc1) mc2) mc3) mc4)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u273 = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc3); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc4) } in dtb_u_u273)
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Loader/Modules.vuna"
let v__ujoinRootDirs = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v__ujoinNames ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) roots)))

# 634 "Vuna/Compiler/Loader/Modules.vuna"
let v_candidateDir = (fun (candidate : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootDir (B_dData_dPair.v_secondOf candidate)))

# 638 "Vuna/Compiler/Loader/Modules.vuna"
let v_withImporterSpan = (fun (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile sp) = "") then d else ((Base_dDiag.v_withFallbackSpan sp) d)))

# 641 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile = (fun (dtb_u_u279 : string) (dtb_u_u282 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u283 : string) (dtb_u_u284 : string) (dtb_u_u285 : Base_dSource.t_Span) -> (Obj.repr ((fun (dtb_u_u290 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u293 = (((((((v_collectModuleFiles_u_udirect dtb_u_u279) dtb_u_u282) dtb_u_u283) dtb_u_u284) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u290) in (let dtb_u_u294 = (B_dData_dPair.v_firstOf dtb_u_u293) in (let dtb_u_u295 = (B_dData_dPair.v_secondOf dtb_u_u293) in (let dtb_u_u297 = (let dtb_u_u299 = dtb_u_u294 in (match dtb_u_u299 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u300, dtb_u_u301) -> (match dtb_u_u301 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u300))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u285)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (dtb_u_u283, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u294))))) dtb_u_u283) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u294))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u295 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u285)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u283, (v__ujoinRootDirs dtb_u_u282)))) dtb_u_u283) (v__ujoinRootDirs dtb_u_u282)))
  | dtb_u_u302 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan dtb_u_u285)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u283, (v__ujoinNames dtb_u_u295)))) dtb_u_u283) (v__ujoinNames dtb_u_u295)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u297))))))))

# 641 "Vuna/Compiler/Loader/Modules.vuna"
let v_findModuleFile_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (name : string) (importerPkg : string) (importerSpan : Base_dSource.t_Span) _u_ueffTok -> (let dtb_u_u293 = (((((((v_collectModuleFiles_u_udirect nFs) roots) name) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u294 = (B_dData_dPair.v_firstOf dtb_u_u293) in (let dtb_u_u295 = (B_dData_dPair.v_secondOf dtb_u_u293) in (let dtb_u_u297 = (let dtb_u_u299 = dtb_u_u294 in (match dtb_u_u299 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u300, dtb_u_u301) -> (match dtb_u_u301 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb_u_u300))
  | _ -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (name, (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u294))))) name) (v__ujoinNames ((B_dData_dList.v_map v_candidateDir) dtb_u_u294))))
)
  | B_dData_dList.C_List_Nil -> (match dtb_u_u295 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (name, (v__ujoinRootDirs roots)))) name) (v__ujoinRootDirs roots)))
  | dtb_u_u302 -> ((Base_dDiag.v_onErrDiag (v_withImporterSpan importerSpan)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (name, (v__ujoinNames dtb_u_u295)))) name) (v__ujoinNames dtb_u_u295)))
)
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u297)))))

# 663 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOfOf = (fun (mc0 : t_Module) -> (match mc0 with
  | { f_Module_moduleNameOf = dtb__113; f_Module_modulePackageOf = dtb__114; f_Module_moduleImportsOf = dtb__115; f_Module_moduleImplicitImportsOf = dtb__116; f_Module_moduleDeclsOf = dtb__117; f_Module_moduleExportsOf = dtb__118; f_Module_moduleFixitiesOf = dtb__119; f_Module_moduleReexportsOf = dtb__120; f_Module_moduleOpaqueOf = dtb__121; f_Module_moduleExportIndexOf = dtb__122; f_Module_moduleFixFactsOf = dtb__123; f_Module_moduleHasInstances = dtb__124 } -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 690 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_takeSegsLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__125, ((v_takeSegsLocal (mc0 - 1)) dtb__126))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 681 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_longestIndexPrefix = (fun (idx : (string, t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findExportModuleIn idx) (Base_dSource.v_joinDots ((v_takeSegsLocal k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (dtb__127).f_ExportEntry_target; B_dData_dPair.f_Pair_second = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestIndexPrefix idx) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 694 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_dropFirst = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129)) else ((v_dropFirst (mc0 - 1)) dtb__129))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_findModule = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { f_Module_moduleNameOf = dtb__132; f_Module_modulePackageOf = dtb__133; f_Module_moduleImportsOf = dtb__134; f_Module_moduleImplicitImportsOf = dtb__135; f_Module_moduleDeclsOf = dtb__136; f_Module_moduleExportsOf = dtb__137; f_Module_moduleFixitiesOf = dtb__138; f_Module_moduleReexportsOf = dtb__139; f_Module_moduleOpaqueOf = dtb__140; f_Module_moduleExportIndexOf = dtb__141; f_Module_moduleFixFactsOf = dtb__142; f_Module_moduleHasInstances = dtb__143 } -> (if (dtb__132 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ f_Module_moduleNameOf = dtb__132; f_Module_modulePackageOf = dtb__133; f_Module_moduleImportsOf = dtb__134; f_Module_moduleImplicitImportsOf = dtb__135; f_Module_moduleDeclsOf = dtb__136; f_Module_moduleExportsOf = dtb__137; f_Module_moduleFixitiesOf = dtb__138; f_Module_moduleReexportsOf = dtb__139; f_Module_moduleOpaqueOf = dtb__140; f_Module_moduleExportIndexOf = dtb__141; f_Module_moduleFixFactsOf = dtb__142; f_Module_moduleHasInstances = dtb__143 })) else ((v_findModule dtb__131) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDecls = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) name) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (match dtb__144 with
  | { f_Module_moduleNameOf = dtb__145; f_Module_modulePackageOf = dtb__146; f_Module_moduleImportsOf = dtb__147; f_Module_moduleImplicitImportsOf = dtb__148; f_Module_moduleDeclsOf = dtb__149; f_Module_moduleExportsOf = dtb__150; f_Module_moduleFixitiesOf = dtb__151; f_Module_moduleReexportsOf = dtb__152; f_Module_moduleOpaqueOf = dtb__153; f_Module_moduleExportIndexOf = dtb__154; f_Module_moduleFixFactsOf = dtb__155; f_Module_moduleHasInstances = dtb__156 } -> (Base_dDiag.C_Check_OkC (dtb__149))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 327 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleCtors = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> ((Base_dCommon.v_bind ((v_moduleDecls modules) name)) (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.v_ctorsOf decls))))))

# 729 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInEntries = (fun (mc0 : string) (mc1 : t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (if ((dtb__157).f_ExportEntry_kind = "ctor") then ((dtb__157).f_ExportEntry_target = mc0) else false) then true else ((v_isCtorTargetInEntries mc0) dtb__158))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 755 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if ((Frontend_dAst.v_ctorName dtb__159) = mc0) then true else ((v_anyCtorNamed mc0) dtb__160))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_isCtorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : string) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (let nd_uscrut8 = dtb__161 in (match nd_uscrut8 with
  | Frontend_dAst.C_Decl_DInstance (dtb__163, dtb__164, dtb__165, dtb__166) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DTrait (dtb__167, dtb__168, dtb__169, dtb__170, dtb__171) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DRecord (dtb__172, dtb__173, dtb__174, dtb__175, dtb__176, dtb__177, dtb__178) -> (if (((v_isMangled mc0) dtb__172) mc1) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162))
  | Frontend_dAst.C_Decl_DFun (dtb__179, dtb__180, dtb__181, dtb__182) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DSig (dtb__183, dtb__184, dtb__185, dtb__186) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DExtern (dtb__187, dtb__188, dtb__189, dtb__190) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DAxiom (dtb__191, dtb__192, dtb__193) -> (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162)
  | Frontend_dAst.C_Decl_DData (dtb__194, dtb__195, dtb__196, dtb__197, dtb__198, dtb__199, dtb__200, dtb__201, dtb__202, dtb__203) -> (if (if (((v_isMangled mc0) dtb__194) mc2) then ((v_anyCtorNamed mc3) dtb__197) else false) then true else (((((v_isCtorTargetInDecls mc0) mc1) mc2) mc3) dtb__162))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Loader/Modules.vuna"
let v_isCtorCanonical = (fun (mname : string) (dname : string) (cname : string) (target : string) -> (let lm = (String.length mname) in (let ld = (String.length dname) in (let lc = (String.length cname) in (let second = ((lm + 1) + ld) in (if (if (if (if (if ((String.length target) = ((second + 1) + lc)) then ((let b = target in let k = lm in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then ((let b = target in let k = second in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 46) else false) then (((((v_sliceEq 0) mname) 0) target) lm) else false) then (((((v_sliceEq 0) dname) (lm + 1)) target) ld) else false) then (((((v_sliceEq 0) cname) (second + 1)) target) lc) else false))))))

# 760 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (if ((((v_isCtorCanonical mc0) mc1) (Frontend_dAst.v_ctorName dtb__204)) mc2) then true else ((((v_anyCtorTarget mc0) mc1) mc2) dtb__205))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDeps = (fun (m : t_Module) -> (v_importModuleNames (v_moduleAllImportsOf m)))

# 30 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleNameOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__206; f_Module_modulePackageOf = dtb__207; f_Module_moduleImportsOf = dtb__208; f_Module_moduleImplicitImportsOf = dtb__209; f_Module_moduleDeclsOf = dtb__210; f_Module_moduleExportsOf = dtb__211; f_Module_moduleFixitiesOf = dtb__212; f_Module_moduleReexportsOf = dtb__213; f_Module_moduleOpaqueOf = dtb__214; f_Module_moduleExportIndexOf = dtb__215; f_Module_moduleFixFactsOf = dtb__216; f_Module_moduleHasInstances = dtb__217 } -> dtb__206
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTblOf = (fun (modules : t_Module B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map (fun (m : t_Module) -> { B_dData_dPair.f_Pair_first = (v_moduleNameOf m); B_dData_dPair.f_Pair_second = m })) modules)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 666 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_walkNamespaceIndexFuel = (fun (fuel : int) (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findModule modules) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (if ((B_dData_dList.v_length segs) <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_moduleNameOf dtb__218))) else (let nd_uscrut6 = (((v_longestIndexPrefix (v_moduleExportIndexOfOf dtb__218)) segs) (B_dData_dList.v_length segs)) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (match dtb__219 with
  | { B_dData_dPair.f_Pair_first = dtb__220; B_dData_dPair.f_Pair_second = dtb__221 } -> ((((v_walkNamespaceIndexFuel (fuel - 1)) modules) dtb__220) ((v_dropFirst dtb__221) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 660 "Vuna/Compiler/Loader/Modules.vuna"
let v_walkNamespaceIndex = (fun (modules : t_Module B_dData_dList.t_List) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespaceIndexFuel (1 + (B_dData_dList.v_length segs))) modules) m) segs))

# 359 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) joined) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (((v_walkNamespaceIndex ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dContainer_dHashMap.v_toList tbl))) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModuleIn tbl) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 350 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModuleIn tbl) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_resolvePathModule = (fun (modules : t_Module B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then B_dData_dMaybe.C_Maybe_Nothing else (let joined = (Base_dSource.v_joinDots ((v_takeSegsLocal n) segs)) in (match ((v_findModule modules) joined) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__224) -> (((v_walkNamespaceIndex modules) joined) ((v_dropFirst n) segs))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_resolvePathModule modules) segs) (n - 1))
  | _ -> failwith "DT: impossible branch"
))))

# 333 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolveModuleName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> (B_dData_dMaybe.C_Maybe_Just (name))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let segs = (Base_dSource.v_splitOnDot name) in (((v_resolvePathModule modules) segs) ((B_dData_dList.v_length segs) - 1)))
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedName = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_resolveModuleName modules) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> dtb__226
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportsOf = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (let nd_uscrut2 = ((v_findModule modules) ((v_resolvedName modules) name)) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> (match dtb__227 with
  | { f_Module_moduleNameOf = dtb__228; f_Module_modulePackageOf = dtb__229; f_Module_moduleImportsOf = dtb__230; f_Module_moduleImplicitImportsOf = dtb__231; f_Module_moduleDeclsOf = dtb__232; f_Module_moduleExportsOf = dtb__233; f_Module_moduleFixitiesOf = dtb__234; f_Module_moduleReexportsOf = dtb__235; f_Module_moduleOpaqueOf = dtb__236; f_Module_moduleExportIndexOf = dtb__237; f_Module_moduleFixFactsOf = dtb__238; f_Module_moduleHasInstances = dtb__239 } -> (Base_dDiag.C_Check_OkC (dtb__233))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 396 "Vuna/Compiler/Loader/Modules.vuna"
let[@tail_mod_cons] rec v_normalizeImports = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__240 with
  | { Frontend_dAst.f_Import_importName = dtb__242; Frontend_dAst.f_Import_importIsQualified = dtb__243; Frontend_dAst.f_Import_importAlias = dtb__244; Frontend_dAst.f_Import_importRef = dtb__245 } -> (match ((v_resolveModuleName mc0) dtb__242) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__242; Frontend_dAst.f_Import_importIsQualified = dtb__243; Frontend_dAst.f_Import_importAlias = dtb__244; Frontend_dAst.f_Import_importRef = dtb__245 }, ((v_normalizeImports mc0) dtb__241)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (if (dtb__246 = dtb__242) then (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__242; Frontend_dAst.f_Import_importIsQualified = dtb__243; Frontend_dAst.f_Import_importAlias = dtb__244; Frontend_dAst.f_Import_importRef = dtb__245 }, ((v_normalizeImports mc0) dtb__241))) else (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__246; Frontend_dAst.f_Import_importIsQualified = dtb__243; Frontend_dAst.f_Import_importAlias = dtb__244; Frontend_dAst.f_Import_importRef = dtb__245 }, ((v_normalizeImports mc0) dtb__241))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModule = (fun (modules : t_Module B_dData_dList.t_List) (name : string) -> (match ((v_findModule modules) ((v_resolvedName modules) name)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (Base_dDiag.C_Check_OkC ((dtb__247).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Loader/Modules.vuna"
let v_resolvedNameIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> dtb__248
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Loader/Modules.vuna"
let v_exportIndexOfModuleIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((v_resolvedNameIn tbl) name)) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (Base_dDiag.C_Check_OkC ((dtb__249).f_Module_moduleExportIndexOf))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_missingModule name)
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValue = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 530 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingValueIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingValueFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 545 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtor = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 550 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingCtorIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingCtorFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 565 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingTypeIn = (fun (tbl : (string, t_Module) B_dContainer_dHashMap.t_HashMap) (names : string B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModuleIn tbl)) names) name))

# 569 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulesExportingType = (fun (modules : t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (((v_modulesExportingTypeFrom (v_exportIndexOfModule modules)) (v_openModuleNames imports)) name))

# 798 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOrderLess = (fun (a : t_Module) (b : t_Module) -> (let ka = (Base_dHash.v_contentKey (v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((v_moduleNameOf a) <= (v_moduleNameOf b))))))

# 806 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoOrder = (fun (mods : t_Module B_dData_dList.t_List) -> (((Loader_dClosure.v_topoOrderBy v_moduleNameOf) v_moduleTopoDeps) ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods)))

# 31 "Vuna/Compiler/Loader/Modules.vuna"
let v_modulePackageOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__250; f_Module_modulePackageOf = dtb__251; f_Module_moduleImportsOf = dtb__252; f_Module_moduleImplicitImportsOf = dtb__253; f_Module_moduleDeclsOf = dtb__254; f_Module_moduleExportsOf = dtb__255; f_Module_moduleFixitiesOf = dtb__256; f_Module_moduleReexportsOf = dtb__257; f_Module_moduleOpaqueOf = dtb__258; f_Module_moduleExportIndexOf = dtb__259; f_Module_moduleFixFactsOf = dtb__260; f_Module_moduleHasInstances = dtb__261 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleVisibleTo = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (m : t_Module) -> (match ((v_rootOfName (v_modulePackageOf m)) roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (((v_rootAllows importerPkg) dtb__262) (v_moduleNameOf m))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__263; f_Module_modulePackageOf = dtb__264; f_Module_moduleImportsOf = dtb__265; f_Module_moduleImplicitImportsOf = dtb__266; f_Module_moduleDeclsOf = dtb__267; f_Module_moduleExportsOf = dtb__268; f_Module_moduleFixitiesOf = dtb__269; f_Module_moduleReexportsOf = dtb__270; f_Module_moduleOpaqueOf = dtb__271; f_Module_moduleExportIndexOf = dtb__272; f_Module_moduleFixFactsOf = dtb__273; f_Module_moduleHasInstances = dtb__274 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleImplicitImportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__275; f_Module_modulePackageOf = dtb__276; f_Module_moduleImportsOf = dtb__277; f_Module_moduleImplicitImportsOf = dtb__278; f_Module_moduleDeclsOf = dtb__279; f_Module_moduleExportsOf = dtb__280; f_Module_moduleFixitiesOf = dtb__281; f_Module_moduleReexportsOf = dtb__282; f_Module_moduleOpaqueOf = dtb__283; f_Module_moduleExportIndexOf = dtb__284; f_Module_moduleFixFactsOf = dtb__285; f_Module_moduleHasInstances = dtb__286 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleDeclsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__287; f_Module_modulePackageOf = dtb__288; f_Module_moduleImportsOf = dtb__289; f_Module_moduleImplicitImportsOf = dtb__290; f_Module_moduleDeclsOf = dtb__291; f_Module_moduleExportsOf = dtb__292; f_Module_moduleFixitiesOf = dtb__293; f_Module_moduleReexportsOf = dtb__294; f_Module_moduleOpaqueOf = dtb__295; f_Module_moduleExportIndexOf = dtb__296; f_Module_moduleFixFactsOf = dtb__297; f_Module_moduleHasInstances = dtb__298 } -> dtb__291
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleTopoDecls = (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (mods : t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_moduleDeclsOf) (v_moduleTopoOrder mods))) entryDecls))

# 35 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__299; f_Module_modulePackageOf = dtb__300; f_Module_moduleImportsOf = dtb__301; f_Module_moduleImplicitImportsOf = dtb__302; f_Module_moduleDeclsOf = dtb__303; f_Module_moduleExportsOf = dtb__304; f_Module_moduleFixitiesOf = dtb__305; f_Module_moduleReexportsOf = dtb__306; f_Module_moduleOpaqueOf = dtb__307; f_Module_moduleExportIndexOf = dtb__308; f_Module_moduleFixFactsOf = dtb__309; f_Module_moduleHasInstances = dtb__310 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Loader/Modules.vuna"
let rec v_anyModuleCtorTarget = (fun (mc0 : t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (let mname = (v_moduleNameOf dtb__311) in (if (B_dData_dBool.v_not ((B_dData_dString.v_startsWith mname) mc1)) then ((((v_anyModuleCtorTarget dtb__312) mc1) mc2) mc3) else (if ((v_isCtorTargetInEntries mc1) (v_moduleExportsOf dtb__311)) then true else ((((v_anyModuleCtorTarget dtb__312) mc1) mc2) mc3))))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Loader/Modules.vuna"
let v_isDataOrRecordCtorTarget = (fun (modules : t_Module B_dData_dList.t_List) (target : string) -> (let cname = (Base_dSource.v_lastSeg target) in (let dprefix = (Base_dSource.v_prefixOfName target) in (if (dprefix = "") then false else ((((v_anyModuleCtorTarget modules) target) dprefix) cname)))))

# 36 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixitiesOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__313; f_Module_modulePackageOf = dtb__314; f_Module_moduleImportsOf = dtb__315; f_Module_moduleImplicitImportsOf = dtb__316; f_Module_moduleDeclsOf = dtb__317; f_Module_moduleExportsOf = dtb__318; f_Module_moduleFixitiesOf = dtb__319; f_Module_moduleReexportsOf = dtb__320; f_Module_moduleOpaqueOf = dtb__321; f_Module_moduleExportIndexOf = dtb__322; f_Module_moduleFixFactsOf = dtb__323; f_Module_moduleHasInstances = dtb__324 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleReexportsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__325; f_Module_modulePackageOf = dtb__326; f_Module_moduleImportsOf = dtb__327; f_Module_moduleImplicitImportsOf = dtb__328; f_Module_moduleDeclsOf = dtb__329; f_Module_moduleExportsOf = dtb__330; f_Module_moduleFixitiesOf = dtb__331; f_Module_moduleReexportsOf = dtb__332; f_Module_moduleOpaqueOf = dtb__333; f_Module_moduleExportIndexOf = dtb__334; f_Module_moduleFixFactsOf = dtb__335; f_Module_moduleHasInstances = dtb__336 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleOpaqueOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__337; f_Module_modulePackageOf = dtb__338; f_Module_moduleImportsOf = dtb__339; f_Module_moduleImplicitImportsOf = dtb__340; f_Module_moduleDeclsOf = dtb__341; f_Module_moduleExportsOf = dtb__342; f_Module_moduleFixitiesOf = dtb__343; f_Module_moduleReexportsOf = dtb__344; f_Module_moduleOpaqueOf = dtb__345; f_Module_moduleExportIndexOf = dtb__346; f_Module_moduleFixFactsOf = dtb__347; f_Module_moduleHasInstances = dtb__348 } -> dtb__345
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleExportIndexOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__349; f_Module_modulePackageOf = dtb__350; f_Module_moduleImportsOf = dtb__351; f_Module_moduleImplicitImportsOf = dtb__352; f_Module_moduleDeclsOf = dtb__353; f_Module_moduleExportsOf = dtb__354; f_Module_moduleFixitiesOf = dtb__355; f_Module_moduleReexportsOf = dtb__356; f_Module_moduleOpaqueOf = dtb__357; f_Module_moduleExportIndexOf = dtb__358; f_Module_moduleFixFactsOf = dtb__359; f_Module_moduleHasInstances = dtb__360 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleFixFactsOf = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__361; f_Module_modulePackageOf = dtb__362; f_Module_moduleImportsOf = dtb__363; f_Module_moduleImplicitImportsOf = dtb__364; f_Module_moduleDeclsOf = dtb__365; f_Module_moduleExportsOf = dtb__366; f_Module_moduleFixitiesOf = dtb__367; f_Module_moduleReexportsOf = dtb__368; f_Module_moduleOpaqueOf = dtb__369; f_Module_moduleExportIndexOf = dtb__370; f_Module_moduleFixFactsOf = dtb__371; f_Module_moduleHasInstances = dtb__372 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Modules.vuna"
let v_moduleHasInstances = (fun (p : t_Module) -> (match p with
  | { f_Module_moduleNameOf = dtb__373; f_Module_modulePackageOf = dtb__374; f_Module_moduleImportsOf = dtb__375; f_Module_moduleImplicitImportsOf = dtb__376; f_Module_moduleDeclsOf = dtb__377; f_Module_moduleExportsOf = dtb__378; f_Module_moduleFixitiesOf = dtb__379; f_Module_moduleReexportsOf = dtb__380; f_Module_moduleOpaqueOf = dtb__381; f_Module_moduleExportIndexOf = dtb__382; f_Module_moduleFixFactsOf = dtb__383; f_Module_moduleHasInstances = dtb__384 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryDecls = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__385; f_Project_projectEntryImports = dtb__386; f_Project_projectImplicitImports = dtb__387; f_Project_projectModules = dtb__388; f_Project_projectEntryPkg = dtb__389; f_Project_projectEntryFixities = dtb__390; f_Project_projectEntryName = dtb__391; f_Project_projectEntryFacts = dtb__392 } -> dtb__385
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__393; f_Project_projectEntryImports = dtb__394; f_Project_projectImplicitImports = dtb__395; f_Project_projectModules = dtb__396; f_Project_projectEntryPkg = dtb__397; f_Project_projectEntryFixities = dtb__398; f_Project_projectEntryName = dtb__399; f_Project_projectEntryFacts = dtb__400 } -> dtb__394
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectImplicitImports = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__401; f_Project_projectEntryImports = dtb__402; f_Project_projectImplicitImports = dtb__403; f_Project_projectModules = dtb__404; f_Project_projectEntryPkg = dtb__405; f_Project_projectEntryFixities = dtb__406; f_Project_projectEntryName = dtb__407; f_Project_projectEntryFacts = dtb__408 } -> dtb__403
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectModules = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__409; f_Project_projectEntryImports = dtb__410; f_Project_projectImplicitImports = dtb__411; f_Project_projectModules = dtb__412; f_Project_projectEntryPkg = dtb__413; f_Project_projectEntryFixities = dtb__414; f_Project_projectEntryName = dtb__415; f_Project_projectEntryFacts = dtb__416 } -> dtb__412
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryPkg = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__417; f_Project_projectEntryImports = dtb__418; f_Project_projectImplicitImports = dtb__419; f_Project_projectModules = dtb__420; f_Project_projectEntryPkg = dtb__421; f_Project_projectEntryFixities = dtb__422; f_Project_projectEntryName = dtb__423; f_Project_projectEntryFacts = dtb__424 } -> dtb__421
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFixities = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__425; f_Project_projectEntryImports = dtb__426; f_Project_projectImplicitImports = dtb__427; f_Project_projectModules = dtb__428; f_Project_projectEntryPkg = dtb__429; f_Project_projectEntryFixities = dtb__430; f_Project_projectEntryName = dtb__431; f_Project_projectEntryFacts = dtb__432 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryName = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__433; f_Project_projectEntryImports = dtb__434; f_Project_projectImplicitImports = dtb__435; f_Project_projectModules = dtb__436; f_Project_projectEntryPkg = dtb__437; f_Project_projectEntryFixities = dtb__438; f_Project_projectEntryName = dtb__439; f_Project_projectEntryFacts = dtb__440 } -> dtb__439
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Loader/Modules.vuna"
let v_projectEntryFacts = (fun (p : t_Project) -> (match p with
  | { f_Project_projectEntryDecls = dtb__441; f_Project_projectEntryImports = dtb__442; f_Project_projectImplicitImports = dtb__443; f_Project_projectModules = dtb__444; f_Project_projectEntryPkg = dtb__445; f_Project_projectEntryFixities = dtb__446; f_Project_projectEntryName = dtb__447; f_Project_projectEntryFacts = dtb__448 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValues = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__449; f_Namespaces_nsCtors = dtb__450; f_Namespaces_nsTypes = dtb__451; f_Namespaces_nsValueSet = dtb__452; f_Namespaces_nsCtorSet = dtb__453; f_Namespaces_nsTypeSet = dtb__454; f_Namespaces_nsCtorCands = dtb__455; f_Namespaces_nsModuleTbl = dtb__456; f_Namespaces_nsOpenNames = dtb__457; f_Namespaces_nsRelease = dtb__458 } -> dtb__449
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtors = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__459; f_Namespaces_nsCtors = dtb__460; f_Namespaces_nsTypes = dtb__461; f_Namespaces_nsValueSet = dtb__462; f_Namespaces_nsCtorSet = dtb__463; f_Namespaces_nsTypeSet = dtb__464; f_Namespaces_nsCtorCands = dtb__465; f_Namespaces_nsModuleTbl = dtb__466; f_Namespaces_nsOpenNames = dtb__467; f_Namespaces_nsRelease = dtb__468 } -> dtb__460
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypes = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__469; f_Namespaces_nsCtors = dtb__470; f_Namespaces_nsTypes = dtb__471; f_Namespaces_nsValueSet = dtb__472; f_Namespaces_nsCtorSet = dtb__473; f_Namespaces_nsTypeSet = dtb__474; f_Namespaces_nsCtorCands = dtb__475; f_Namespaces_nsModuleTbl = dtb__476; f_Namespaces_nsOpenNames = dtb__477; f_Namespaces_nsRelease = dtb__478 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsValueSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__479; f_Namespaces_nsCtors = dtb__480; f_Namespaces_nsTypes = dtb__481; f_Namespaces_nsValueSet = dtb__482; f_Namespaces_nsCtorSet = dtb__483; f_Namespaces_nsTypeSet = dtb__484; f_Namespaces_nsCtorCands = dtb__485; f_Namespaces_nsModuleTbl = dtb__486; f_Namespaces_nsOpenNames = dtb__487; f_Namespaces_nsRelease = dtb__488 } -> dtb__482
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__489; f_Namespaces_nsCtors = dtb__490; f_Namespaces_nsTypes = dtb__491; f_Namespaces_nsValueSet = dtb__492; f_Namespaces_nsCtorSet = dtb__493; f_Namespaces_nsTypeSet = dtb__494; f_Namespaces_nsCtorCands = dtb__495; f_Namespaces_nsModuleTbl = dtb__496; f_Namespaces_nsOpenNames = dtb__497; f_Namespaces_nsRelease = dtb__498 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsTypeSet = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__499; f_Namespaces_nsCtors = dtb__500; f_Namespaces_nsTypes = dtb__501; f_Namespaces_nsValueSet = dtb__502; f_Namespaces_nsCtorSet = dtb__503; f_Namespaces_nsTypeSet = dtb__504; f_Namespaces_nsCtorCands = dtb__505; f_Namespaces_nsModuleTbl = dtb__506; f_Namespaces_nsOpenNames = dtb__507; f_Namespaces_nsRelease = dtb__508 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsCtorCands = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__509; f_Namespaces_nsCtors = dtb__510; f_Namespaces_nsTypes = dtb__511; f_Namespaces_nsValueSet = dtb__512; f_Namespaces_nsCtorSet = dtb__513; f_Namespaces_nsTypeSet = dtb__514; f_Namespaces_nsCtorCands = dtb__515; f_Namespaces_nsModuleTbl = dtb__516; f_Namespaces_nsOpenNames = dtb__517; f_Namespaces_nsRelease = dtb__518 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsModuleTbl = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__519; f_Namespaces_nsCtors = dtb__520; f_Namespaces_nsTypes = dtb__521; f_Namespaces_nsValueSet = dtb__522; f_Namespaces_nsCtorSet = dtb__523; f_Namespaces_nsTypeSet = dtb__524; f_Namespaces_nsCtorCands = dtb__525; f_Namespaces_nsModuleTbl = dtb__526; f_Namespaces_nsOpenNames = dtb__527; f_Namespaces_nsRelease = dtb__528 } -> dtb__526
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsOpenNames = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__529; f_Namespaces_nsCtors = dtb__530; f_Namespaces_nsTypes = dtb__531; f_Namespaces_nsValueSet = dtb__532; f_Namespaces_nsCtorSet = dtb__533; f_Namespaces_nsTypeSet = dtb__534; f_Namespaces_nsCtorCands = dtb__535; f_Namespaces_nsModuleTbl = dtb__536; f_Namespaces_nsOpenNames = dtb__537; f_Namespaces_nsRelease = dtb__538 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Loader/Modules.vuna"
let v_nsRelease = (fun (p : t_Namespaces) -> (match p with
  | { f_Namespaces_nsValues = dtb__539; f_Namespaces_nsCtors = dtb__540; f_Namespaces_nsTypes = dtb__541; f_Namespaces_nsValueSet = dtb__542; f_Namespaces_nsCtorSet = dtb__543; f_Namespaces_nsTypeSet = dtb__544; f_Namespaces_nsCtorCands = dtb__545; f_Namespaces_nsModuleTbl = dtb__546; f_Namespaces_nsOpenNames = dtb__547; f_Namespaces_nsRelease = dtb__548 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Loader/Modules.vuna"
let v_kind = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__549; f_ExportEntry_public = dtb__550; f_ExportEntry_target = dtb__551; f_ExportEntry_parent = dtb__552 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Loader/Modules.vuna"
let v_public = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__553; f_ExportEntry_public = dtb__554; f_ExportEntry_target = dtb__555; f_ExportEntry_parent = dtb__556 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Loader/Modules.vuna"
let v_target = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__557; f_ExportEntry_public = dtb__558; f_ExportEntry_target = dtb__559; f_ExportEntry_parent = dtb__560 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Loader/Modules.vuna"
let v_parent = (fun (p : t_ExportEntry) -> (match p with
  | { f_ExportEntry_kind = dtb__561; f_ExportEntry_public = dtb__562; f_ExportEntry_target = dtb__563; f_ExportEntry_parent = dtb__564 } -> dtb__564
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Loader/Modules.vuna"
let v_refKind = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__565; f_ExportRef_refTarget = dtb__566; f_ExportRef_refParent = dtb__567 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Loader/Modules.vuna"
let v_refTarget = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__568; f_ExportRef_refTarget = dtb__569; f_ExportRef_refParent = dtb__570 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Loader/Modules.vuna"
let v_refParent = (fun (p : t_ExportRef) -> (match p with
  | { f_ExportRef_refKind = dtb__571; f_ExportRef_refTarget = dtb__572; f_ExportRef_refParent = dtb__573 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))
