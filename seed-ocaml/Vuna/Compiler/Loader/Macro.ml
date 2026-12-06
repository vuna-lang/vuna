open Vuna_runtime
type t_MacroDef = { f_MacroDef_macroDefName : string; f_MacroDef_macroDefParams : string B_dData_dList.t_List; f_MacroDef_macroDefBody : Frontend_dAst.t_Expr; f_MacroDef_macroDefRef : Frontend_dAst.t_NodeRef; f_MacroDef_macroDefModule : string }
and t_MacroTable = { f_MacroTable_macroTableDefs : t_MacroDef B_dData_dList.t_List }
and t_MacroEnv = { f_MacroEnv_macroEnvEntry : t_MacroTable; f_MacroEnv_macroEnvModules : (string, t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_MacroSite = { f_MacroSite_macroSiteModule : string; f_MacroSite_macroSiteLabel : string; f_MacroSite_macroSitePrefix : string; f_MacroSite_macroSiteModules : Loader_dModules.t_Module B_dData_dList.t_List; f_MacroSite_macroSiteNamespaces : Loader_dModules.t_Namespaces; f_MacroSite_macroSiteImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_MacroSite_macroSiteFixity : Loader_dFixity.t_FixityTable }

# 23 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroResolveFuel = 1073741824

# 38 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefSpan = (fun (d : t_MacroDef) -> (Frontend_dAst.v_nodeRefSpan (d).f_MacroDef_macroDefRef))

# 46 "Vuna/Compiler/Loader/Macro.vuna"
let v_emptyMacroTable = { f_MacroTable_macroTableDefs = B_dData_dList.C_List_Nil }

# 54 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_firstNamed = (fun (mc0 : string) (mc1 : t_MacroDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).f_MacroDef_macroDefName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_firstNamed mc0) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Loader/Macro.vuna"
let v_lookupMacro = (fun (t : t_MacroTable) (name : string) -> ((v_firstNamed name) (t).f_MacroTable_macroTableDefs))

# 64 "Vuna/Compiler/Loader/Macro.vuna"
let v_emptyMacroEnv = { f_MacroEnv_macroEnvEntry = v_emptyMacroTable; f_MacroEnv_macroEnvModules = B_dData_dList.C_List_Nil }

# 73 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_lookupTable = (fun (mc0 : string) (mc1 : (string, t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> (if (dtb__4 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__5)) else ((v_lookupTable mc0) dtb__3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Loader/Macro.vuna"
let v_tableForSite = (fun (env : t_MacroEnv) (name : string) -> (if (name = "") then (B_dData_dMaybe.C_Maybe_Just ((env).f_MacroEnv_macroEnvEntry)) else ((v_lookupTable name) (env).f_MacroEnv_macroEnvModules)))

# 91 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_uniqueTier = (fun (mc0 : t_MacroDef B_dData_dList.t_List) (mc1 : t_MacroDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match ((v_firstNamed (dtb__6).f_MacroDef_macroDefName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (if ((dtb__8).f_MacroDef_macroDefModule = (dtb__6).f_MacroDef_macroDefModule) then ((v_uniqueTier dtb__7) mc1) else (((((Base_dErrorCatalog_dResolve.v_rnAt3 (v_macroDefSpan dtb__6)) (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousMacro ((dtb__6).f_MacroDef_macroDefName, (dtb__8).f_MacroDef_macroDefModule, (dtb__6).f_MacroDef_macroDefModule))) (dtb__6).f_MacroDef_macroDefName) (dtb__8).f_MacroDef_macroDefModule) (dtb__6).f_MacroDef_macroDefModule))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_uniqueTier dtb__7) (B_dData_dList.C_List__x58__x58_ (dtb__6, mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_hasMacro = (fun (mc0 : t_MacroDef B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (if ((dtb__9).f_MacroDef_macroDefName = mc1) then true else ((v_hasMacro dtb__10) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_appendDefs = (fun (mc0 : t_MacroTable) (mc1 : t_MacroDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if ((v_hasMacro (mc0).f_MacroTable_macroTableDefs) (dtb__11).f_MacroDef_macroDefName) then ((v_appendDefs mc0) dtb__12) else ((v_appendDefs { f_MacroTable_macroTableDefs = ((B_dData_dList.v_append (mc0).f_MacroTable_macroTableDefs) (B_dData_dList.C_List__x58__x58_ (dtb__11, B_dData_dList.C_List_Nil))) }) dtb__12))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_buildTiers = (fun (mc0 : t_MacroDef B_dData_dList.t_List B_dData_dList.t_List) (mc1 : t_MacroTable) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> ((Base_dCheck.v_bind ((v_uniqueTier dtb__13) B_dData_dList.C_List_Nil)) (fun (kept : t_MacroDef B_dData_dList.t_List) -> ((v_buildTiers dtb__14) ((v_appendDefs mc1) kept))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Loader/Macro.vuna"
let v_buildTable = (fun (tiers : t_MacroDef B_dData_dList.t_List B_dData_dList.t_List) -> ((v_buildTiers tiers) v_emptyMacroTable))

# 135 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDeclOfDef = (fun (d : t_MacroDef) -> { Frontend_dAst.f_MacroDecl_macroName = (d).f_MacroDef_macroDefName; Frontend_dAst.f_MacroDecl_macroParams = (d).f_MacroDef_macroDefParams; Frontend_dAst.f_MacroDecl_macroBody = (d).f_MacroDef_macroDefBody; Frontend_dAst.f_MacroDecl_macroRef = (d).f_MacroDef_macroDefRef })

# 156 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_hasDeclName = (fun (mc0 : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (if ((dtb__15).Frontend_dAst.f_MacroDecl_macroName = mc1) then true else ((v_hasDeclName dtb__16) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_checkNames = (fun (mc0 : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (if ((dtb__17).Frontend_dAst.f_MacroDecl_macroName = "log") then true else ((dtb__17).Frontend_dAst.f_MacroDecl_macroName = "mark")) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_macroDeclSpan dtb__17)) (Base_dErrorCatalog_dResolve.C_RnError_MacroReservedName ((dtb__17).Frontend_dAst.f_MacroDecl_macroName))) (dtb__17).Frontend_dAst.f_MacroDecl_macroName) else (if ((v_hasDeclName dtb__18) (dtb__17).Frontend_dAst.f_MacroDecl_macroName) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_macroDeclSpan dtb__17)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateMacro ((dtb__17).Frontend_dAst.f_MacroDecl_macroName))) (dtb__17).Frontend_dAst.f_MacroDecl_macroName) else ((Base_dCheck.v_bind (v_checkNames dtb__18)) (fun (_u : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_checkParamsGo = (fun (mc0 : t_MacroSite) (mc1 : Frontend_dAst.t_MacroDecl) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = "_") then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_macroDeclSpan mc1)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateMacroParam ((mc1).Frontend_dAst.f_MacroDecl_macroName, dtb__19))) (mc1).Frontend_dAst.f_MacroDecl_macroName) dtb__19) else (if ((B_dData_dList.v_memName dtb__19) dtb__20) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_macroDeclSpan mc1)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateMacroParam ((mc1).Frontend_dAst.f_MacroDecl_macroName, dtb__19))) (mc1).Frontend_dAst.f_MacroDecl_macroName) dtb__19) else ((Base_dCheck.v_bind (((v_checkParamsGo mc0) mc1) dtb__20)) (fun (_u : string B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Loader/Macro.vuna"
let v_checkParams = (fun (site : t_MacroSite) (d : Frontend_dAst.t_MacroDecl) -> (((v_checkParamsGo site) d) (d).Frontend_dAst.f_MacroDecl_macroParams))

# 291 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_lookupRename = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__24 } -> (if (mc0 = dtb__23) then (B_dData_dMaybe.C_Maybe_Just (dtb__24)) else ((v_lookupRename mc0) dtb__22))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vuna/Compiler/Loader/Macro.vuna"
let v_qualifyResult = (fun (orig : string) (resolved : string) -> (if ((B_dData_dString.v_startsWith "@vuna@") resolved) then orig else (if (Base_dLoc.v_containsDot resolved) then (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacroRef (resolved))) else orig)))

# 282 "Vuna/Compiler/Loader/Macro.vuna"
let v_qualifyVar = (fun (site : t_MacroSite) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) (ref : Frontend_dAst.t_NodeRef) -> (let scope = ((B_dData_dList.v_append params) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) env)) in ((Base_dCheck.v_bind (((((((Loader_dResolve.v_resolveGlobal (site).f_MacroSite_macroSiteModules) (site).f_MacroSite_macroSiteLabel) (site).f_MacroSite_macroSitePrefix) (site).f_MacroSite_macroSiteNamespaces) (site).f_MacroSite_macroSiteImports) scope) name)) (fun (resolved : string) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (((v_qualifyResult name) resolved), ref))))))))

# 260 "Vuna/Compiler/Loader/Macro.vuna"
let v_processVar = (fun (site : t_MacroSite) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) (ref : Frontend_dAst.t_NodeRef) -> (match ((v_lookupRename name) env) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__25, ref))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName name) params) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (name, ref)))) else (if (Frontend_dReserved.v_isHoleName name) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (name, ref)))) else (if (if ((B_dData_dString.v_startsWith "!") name) then ((String.length name) > 1) else false) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (name, ref)))) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (name, ref)))) else (let nd_uscrut6 = (Base_dLoc.v_splitOnDot name) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__27 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match ((v_lookupRename dtb__26) env) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((String.concat "" [dtb__30; "."; ((Frontend_dReserved.v_dropNamePrefix (dtb__26 ^ ".")) name)]), ref))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb__26) params) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (name, ref)))) else (((((v_qualifyVar site) params) env) name) ref))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((v_qualifyVar site) params) env) name) ref)
)
  | _ -> (((((v_qualifyVar site) params) env) name) ref)
))))))
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_processLamParams = (fun (mc0 : t_MacroSite) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (match dtb__31 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 } -> (if (dtb__33 = "_") then ((((((v_processLamParams mc0) mc1) mc2) mc3) dtb__32) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 }, mc5))) else (if (Frontend_dReserved.v_isSynthName dtb__33) then ((((((v_processLamParams mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 }, mc3))) dtb__32) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 }, mc5))) else (if ((B_dData_dList.v_memName dtb__33) mc2) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 dtb__34) (Base_dErrorCatalog_dResolve.C_RnError_MacroParamShadow (dtb__33, mc1))) dtb__33) mc1) else (let fresh = (((Frontend_dReserved.v_macroBinderName (mc0).f_MacroSite_macroSiteModule) mc1) ("lam" ^ (string_of_int (Base_dLoc.v_spanStartOffset dtb__34)))) in ((((((v_processLamParams mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = fresh }, mc3))) dtb__32) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fresh; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 }, mc5)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }))
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Loader/Macro.vuna"
let v_wrapResolvedName = (fun (name : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (match dtb__35 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__36, dtb__37) -> dtb__36
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__38, dtb__39) -> dtb__38
  | _ -> (if (Base_dLoc.v_containsDot name) then (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacroRef (name))) else name)
)
  | _ -> (if (Base_dLoc.v_containsDot name) then (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacroRef (name))) else name)
)))

# 550 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_renamePat = (fun (mc0 : t_MacroSite) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat) -> (match mc4 with
  | Frontend_dAst.C_Pat_PRecord (dtb__40, dtb__41, dtb__42) -> ((Base_dCheck.v_bind (((((v_renamePatFields mc0) mc1) mc2) mc3) dtb__41)) (fun (r : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord ((v_wrapResolvedName dtb__40), dtb__43, dtb__42)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PCon (dtb__45, dtb__46, dtb__47) -> ((Base_dCheck.v_bind (((((v_renamePatList mc0) mc1) mc2) mc3) dtb__46)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((v_wrapResolvedName dtb__45), dtb__48, dtb__47)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__50, dtb__51, dtb__52) -> (if (dtb__50 = "_") then ((Base_dCheck.v_bind (((((v_renamePat mc0) mc1) mc2) mc3) dtb__51)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__53; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__54 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__50, dtb__53, dtb__52)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__54 }))
  | _ -> failwith "DT: impossible branch"
))) else (if (Frontend_dReserved.v_isSynthName dtb__50) then ((Base_dCheck.v_bind (((((v_renamePat mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__50 }, mc3))) dtb__51)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__50, dtb__55, dtb__52)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__50 }, dtb__56)) }))
  | _ -> failwith "DT: impossible branch"
))) else (if ((B_dData_dList.v_memName dtb__50) mc2) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan dtb__52)) (Base_dErrorCatalog_dResolve.C_RnError_MacroParamShadow (dtb__50, mc1))) dtb__50) mc1) else (let fresh = (((Frontend_dReserved.v_macroBinderName (mc0).f_MacroSite_macroSiteModule) mc1) ("as" ^ (string_of_int (Frontend_dAst.v_nodeRefId dtb__52)))) in ((Base_dCheck.v_bind (((((v_renamePat mc0) mc1) mc2) mc3) dtb__51)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__57; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (fresh, dtb__57, dtb__52)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = fresh }, dtb__58)) }))
  | _ -> failwith "DT: impossible branch"
)))))))
  | Frontend_dAst.C_Pat_PStr (dtb__59, dtb__60) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__59, dtb__60)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | Frontend_dAst.C_Pat_PInt (dtb__61, dtb__62) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (dtb__61, dtb__62)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | Frontend_dAst.C_Pat_PWild (dtb__63) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild (dtb__63)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | Frontend_dAst.C_Pat_PVar (dtb__64, dtb__65) -> (if (dtb__64 = "_") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (dtb__64, dtb__65)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) else (if (Frontend_dReserved.v_isSynthName dtb__64) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (dtb__64, dtb__65)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 }, B_dData_dList.C_List_Nil)) })) else (if ((B_dData_dList.v_memName dtb__64) mc2) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan dtb__65)) (Base_dErrorCatalog_dResolve.C_RnError_MacroParamShadow (dtb__64, mc1))) dtb__64) mc1) else (let fresh = (((Frontend_dReserved.v_macroBinderName (mc0).f_MacroSite_macroSiteModule) mc1) ("pat" ^ (string_of_int (Frontend_dAst.v_nodeRefId dtb__65)))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (fresh, dtb__65)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = fresh }, B_dData_dList.C_List_Nil)) }))))))
  | _ -> failwith "DT: impossible branch"
))
# 602 "Vuna/Compiler/Loader/Macro.vuna"
and v_renamePatList = (fun (mc0 : t_MacroSite) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> ((Base_dCheck.v_bind (((((v_renamePat mc0) mc1) mc2) mc3) dtb__66)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> ((Base_dCheck.v_bind (((((v_renamePatList mc0) mc1) mc2) mc3) dtb__67)) (fun (rr : (Frontend_dAst.t_Pat B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__70)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__69) dtb__71) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))
# 617 "Vuna/Compiler/Loader/Macro.vuna"
and v_renamePatFields = (fun (mc0 : t_MacroSite) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((Base_dCheck.v_bind (((((v_renamePat mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_secondOf dtb__72))) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__74; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__75 } -> ((Base_dCheck.v_bind (((((v_renamePatFields mc0) mc1) mc2) mc3) dtb__73)) (fun (rr : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__72); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__74 }, dtb__76)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__75) dtb__77) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Loader/Macro.vuna"
let v_resolveRenamePat = (fun (site : t_MacroSite) (macroName : string) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pat : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (((((((Loader_dResolve.v_resolvePattern v_macroResolveFuel) (site).f_MacroSite_macroSiteModules) (site).f_MacroSite_macroSiteLabel) (site).f_MacroSite_macroSitePrefix) (site).f_MacroSite_macroSiteNamespaces) (site).f_MacroSite_macroSiteImports) pat)) (fun (r : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 } -> (((((v_renamePat site) macroName) params) env) dtb__78)
  | _ -> failwith "DT: impossible branch"
))))

# 368 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_collectRecPats = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind (((((v_resolveRenamePat mc1) mc2) mc3) mc4) (dtb__80).Frontend_dAst.f_Binding_bindPat)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__82; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__83 } -> ((Base_dCheck.v_bind ((((((v_collectRecPats (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__81)) (fun (rr : (Frontend_dAst.t_Binding B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__84; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__85 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__82; Frontend_dAst.f_Binding_bindValue = (dtb__80).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (dtb__80).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__80).Frontend_dAst.f_Binding_bindRef }, dtb__84)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__83) dtb__85) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_processLocalPats = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind (((((v_resolveRenamePat mc1) mc2) mc3) mc4) dtb__86)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__88; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__89 } -> ((Base_dCheck.v_bind ((((((v_processLocalPats (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__87)) (fun (rr : (Frontend_dAst.t_Pat B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__90; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__91 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__90)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__89) dtb__91) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_processExpr = (fun (fuel : int) (site : t_MacroSite) (macroName : string) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (match expr with
  | Frontend_dAst.C_Expr_EVar (dtb__92, dtb__93) -> (((((v_processVar site) params) env) dtb__92) dtb__93)
  | Frontend_dAst.C_Expr_EInt (dtb__94, dtb__95) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__94, dtb__95))))
  | Frontend_dAst.C_Expr_EStr (dtb__96, dtb__97) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__96, dtb__97))))
  | Frontend_dAst.C_Expr_EFloat (dtb__98, dtb__99) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__98, dtb__99))))
  | Frontend_dAst.C_Expr_ELam (dtb__100, dtb__101, dtb__102) -> ((Base_dCheck.v_bind ((((((v_processLamParams site) macroName) params) env) dtb__100) B_dData_dList.C_List_Nil)) (fun (r : ((string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__104 } -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) dtb__104) dtb__101)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__103, body2, dtb__102))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EApp (dtb__105, dtb__106, dtb__107) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__105)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processExprList (fuel - 1)) site) macroName) params) env) dtb__106)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__107))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__108, dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__111)) (fun (dom2 : Frontend_dAst.t_Expr) -> (if (dtb__108 = "_") then ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__112)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__108, dtb__109, dtb__110, dom2, cod2, dtb__113)))))) else (if (Frontend_dReserved.v_isSynthName dtb__108) then ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__108 }, env))) dtb__112)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__108, dtb__109, dtb__110, dom2, cod2, dtb__113)))))) else (if ((B_dData_dList.v_memName dtb__108) params) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan dtb__113)) (Base_dErrorCatalog_dResolve.C_RnError_MacroParamShadow (dtb__108, macroName))) dtb__108) macroName) else (let fresh = (((Frontend_dReserved.v_macroBinderName (site).f_MacroSite_macroSiteModule) macroName) ("pi" ^ (string_of_int (Frontend_dAst.v_nodeRefId dtb__113)))) in (let env2 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = fresh }, env)) in ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env2) dtb__112)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (fresh, dtb__109, dtb__110, dom2, cod2, dtb__113)))))))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__114, dtb__115, dtb__116, dtb__117) -> (if dtb__116 then ((Base_dCheck.v_bind (((((((v_processLetRec (fuel - 1)) site) macroName) params) env) dtb__114) dtb__115)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__119 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__118, dtb__119, dtb__116, dtb__117))))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCheck.v_bind (((((((v_processLetSeq (fuel - 1)) site) macroName) params) env) dtb__114) dtb__115)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__120, dtb__121, dtb__116, dtb__117))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Expr_ECase (dtb__122, dtb__123, dtb__124) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__122)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processAlts (fuel - 1)) site) macroName) params) env) dtb__123)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__124))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__125, dtb__126, dtb__127, dtb__128) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__125)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__126)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__127)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, e2, dtb__128))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__129, dtb__130, dtb__131) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__129)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (b, dtb__130, dtb__131))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__132, dtb__133, dtb__134) -> ((Base_dCheck.v_bind ((((((Loader_dResolve.v_resolveCtor (site).f_MacroSite_macroSiteModules) (site).f_MacroSite_macroSiteLabel) (site).f_MacroSite_macroSitePrefix) (site).f_MacroSite_macroSiteNamespaces) (site).f_MacroSite_macroSiteImports) dtb__132)) (fun (name2 : string) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapFieldExprs (((((v_processExpr (fuel - 1)) site) macroName) params) env)) dtb__133)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (((v_qualifyResult dtb__132) name2), fs, dtb__134))))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__135, dtb__136, dtb__137) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) dtb__135)) (fun (b : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapFieldExprs (((((v_processExpr (fuel - 1)) site) macroName) params) env)) dtb__136)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (b, fs, dtb__137))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__138, dtb__139) -> ((Base_dCheck.v_bind ((((((v_processDo (fuel - 1)) site) macroName) params) env) dtb__138)) (fun (r : (Frontend_dAst.t_DoStmt B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__141 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (dtb__140, dtb__139))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EInterp (dtb__142, dtb__143) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapInterpExpr (((((v_processExpr (fuel - 1)) site) macroName) params) env)) dtb__142)) (fun (ps : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInterp (ps, dtb__143))))))
  | _ -> failwith "DT: impossible branch"
)))
# 248 "Vuna/Compiler/Loader/Macro.vuna"
and v_processExprList = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__144)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processExprList (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__145)) (fun (rest2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (e2, rest2)))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 320 "Vuna/Compiler/Loader/Macro.vuna"
and v_processAlts = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind (((((v_resolveRenamePat mc1) mc2) mc3) mc4) (dtb__146).Frontend_dAst.f_Alt_altPat)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) ((B_dData_dList.v_append dtb__149) mc4)) (dtb__146).Frontend_dAst.f_Alt_altBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processAlts (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__147)) (fun (rest2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__148; Frontend_dAst.f_Alt_altBody = body2; Frontend_dAst.f_Alt_altRef = (dtb__146).Frontend_dAst.f_Alt_altRef }, rest2))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 333 "Vuna/Compiler/Loader/Macro.vuna"
and v_processLetSeq = (fun (fuel : int) (site : t_MacroSite) (macroName : string) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (match binds with
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = b }))))
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> ((Base_dCheck.v_bind ((((((v_processBinding (fuel - 1)) site) macroName) params) env) dtb__150)) (fun (r : (Frontend_dAst.t_Binding, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 } -> ((Base_dCheck.v_bind (((((((v_processLetSeq (fuel - 1)) site) macroName) params) ((B_dData_dList.v_append dtb__153) env)) dtb__151) body)) (fun (rr : (Frontend_dAst.t_Binding B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__154)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 353 "Vuna/Compiler/Loader/Macro.vuna"
and v_processLetRec = (fun (fuel : int) (site : t_MacroSite) (macroName : string) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_collectRecPats (fuel - 1)) site) macroName) params) env) binds)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__156; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__157 } -> (let env2 = ((B_dData_dList.v_append dtb__157) env) in ((Base_dCheck.v_bind (((((((v_processRecValues (fuel - 1)) site) macroName) params) env2) binds) dtb__156)) (fun (binds3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((v_processExpr (fuel - 1)) site) macroName) params) env2) body)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = binds3; B_dData_dTuple.f_Tuple2_t2_u1 = body2 })))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 386 "Vuna/Compiler/Loader/Macro.vuna"
and v_processRecValues = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processBindingSig (mc0 - 1)) mc1) mc2) mc3) mc4) (dtb__158).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((v_processBindingValue (mc0 - 1)) mc1) mc2) mc3) mc4) (dtb__158).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_processRecValues (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__159) dtb__161)) (fun (tail : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__160).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__158).Frontend_dAst.f_Binding_bindRef }, tail)))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 398 "Vuna/Compiler/Loader/Macro.vuna"
and v_processBinding = (fun (fuel : int) (site : t_MacroSite) (macroName : string) (params : string B_dData_dList.t_List) (env : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processBindingSig (fuel - 1)) site) macroName) params) env) (b).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((v_processBindingValue (fuel - 1)) site) macroName) params) env) (b).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((v_resolveRenamePat site) macroName) params) env) (b).Frontend_dAst.f_Binding_bindPat)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = dtb__162; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (b).Frontend_dAst.f_Binding_bindRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 416 "Vuna/Compiler/Loader/Macro.vuna"
and v_processBindingSig = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) cx))) (dtb__164).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) (dtb__164).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2; Frontend_dAst.f_BindingSig_sigRef = (dtb__164).Frontend_dAst.f_BindingSig_sigRef })))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 427 "Vuna/Compiler/Loader/Macro.vuna"
and v_processBindingValue = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_BindingValue) -> (match mc5 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__165) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processClauses (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__165)) (fun (cs : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cs)))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__166) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__166)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2)))))))
  | _ -> failwith "DT: impossible branch"
))
# 444 "Vuna/Compiler/Loader/Macro.vuna"
and v_processClauses = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processLocalPats (mc0 - 1)) mc1) mc2) mc3) mc4) (dtb__167).Frontend_dAst.f_LocalClause_lcPats)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) ((B_dData_dList.v_append dtb__170) mc4)) (dtb__167).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processClauses (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__168)) (fun (rest2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_LocalClause_lcPats = dtb__169; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (dtb__167).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (dtb__167).Frontend_dAst.f_LocalClause_lcHead }, rest2))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 475 "Vuna/Compiler/Loader/Macro.vuna"
and v_processDo = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (match dtb__171 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__173, dtb__174, dtb__175) -> ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__174)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_resolveRenamePat mc1) mc2) mc3) mc4) dtb__173)) (fun (r : (Frontend_dAst.t_Pat, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> ((Base_dCheck.v_bind ((((((v_processDo (mc0 - 1)) mc1) mc2) mc3) ((B_dData_dList.v_append dtb__177) mc4)) dtb__172)) (fun (rr : (Frontend_dAst.t_DoStmt B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__176, e2, dtb__175)), dtb__178)); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__180, dtb__181) -> ((Base_dCheck.v_bind ((((((v_processExpr (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__180)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processDo (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__172)) (fun (rr : (Frontend_dAst.t_DoStmt B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__181)), dtb__182)); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
)))))
  | Frontend_dAst.C_DoStmt_DLet (dtb__184, dtb__185) -> ((Base_dCheck.v_bind ((((((v_processLetStmt (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__184)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> ((Base_dCheck.v_bind ((((((v_processDo (mc0 - 1)) mc1) mc2) mc3) ((B_dData_dList.v_append dtb__187) mc4)) dtb__172)) (fun (rr : (Frontend_dAst.t_DoStmt B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet (dtb__186, dtb__185)), dtb__188)); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
))
# 518 "Vuna/Compiler/Loader/Macro.vuna"
and v_processLetStmt = (fun (mc0 : int) (mc1 : t_MacroSite) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCheck.v_bind ((((((v_processBinding (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__190)) (fun (r : (Frontend_dAst.t_Binding, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> ((Base_dCheck.v_bind ((((((v_processLetStmt (mc0 - 1)) mc1) mc2) mc3) ((B_dData_dList.v_append dtb__193) mc4)) dtb__191)) (fun (rr : (Frontend_dAst.t_Binding B_dData_dList.t_List, (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__194)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__193) dtb__195) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Loader/Macro.vuna"
let rec v_processDeclsGo = (fun (mc0 : t_MacroSite) (mc1 : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (mc2 : t_MacroDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> ((Base_dCheck.v_bind ((v_checkParams mc0) dtb__196)) (fun (_u : string B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Loader_dFixity.v_reorderExpr (mc0).f_MacroSite_macroSiteFixity) (dtb__196).Frontend_dAst.f_MacroDecl_macroBody)) (fun (body : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_processExpr v_macroResolveFuel) mc0) (dtb__196).Frontend_dAst.f_MacroDecl_macroName) (dtb__196).Frontend_dAst.f_MacroDecl_macroParams) B_dData_dList.C_List_Nil) body)) (fun (body2 : Frontend_dAst.t_Expr) -> (((v_processDeclsGo mc0) dtb__197) (B_dData_dList.C_List__x58__x58_ ({ f_MacroDef_macroDefName = (dtb__196).Frontend_dAst.f_MacroDecl_macroName; f_MacroDef_macroDefParams = (dtb__196).Frontend_dAst.f_MacroDecl_macroParams; f_MacroDef_macroDefBody = body2; f_MacroDef_macroDefRef = (dtb__196).Frontend_dAst.f_MacroDecl_macroRef; f_MacroDef_macroDefModule = (mc0).f_MacroSite_macroSiteModule }, mc2)))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Loader/Macro.vuna"
let v_processDecls = (fun (site : t_MacroSite) (decls : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> ((Base_dCheck.v_bind (v_checkNames decls)) (fun (_u : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (((v_processDeclsGo site) decls) B_dData_dList.C_List_Nil))))

# 30 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefName = (fun (p : t_MacroDef) -> (match p with
  | { f_MacroDef_macroDefName = dtb__198; f_MacroDef_macroDefParams = dtb__199; f_MacroDef_macroDefBody = dtb__200; f_MacroDef_macroDefRef = dtb__201; f_MacroDef_macroDefModule = dtb__202 } -> dtb__198
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefParams = (fun (p : t_MacroDef) -> (match p with
  | { f_MacroDef_macroDefName = dtb__203; f_MacroDef_macroDefParams = dtb__204; f_MacroDef_macroDefBody = dtb__205; f_MacroDef_macroDefRef = dtb__206; f_MacroDef_macroDefModule = dtb__207 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefBody = (fun (p : t_MacroDef) -> (match p with
  | { f_MacroDef_macroDefName = dtb__208; f_MacroDef_macroDefParams = dtb__209; f_MacroDef_macroDefBody = dtb__210; f_MacroDef_macroDefRef = dtb__211; f_MacroDef_macroDefModule = dtb__212 } -> dtb__210
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefRef = (fun (p : t_MacroDef) -> (match p with
  | { f_MacroDef_macroDefName = dtb__213; f_MacroDef_macroDefParams = dtb__214; f_MacroDef_macroDefBody = dtb__215; f_MacroDef_macroDefRef = dtb__216; f_MacroDef_macroDefModule = dtb__217 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroDefModule = (fun (p : t_MacroDef) -> (match p with
  | { f_MacroDef_macroDefName = dtb__218; f_MacroDef_macroDefParams = dtb__219; f_MacroDef_macroDefBody = dtb__220; f_MacroDef_macroDefRef = dtb__221; f_MacroDef_macroDefModule = dtb__222 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroTableDefs = (fun (p : t_MacroTable) -> (match p with
  | { f_MacroTable_macroTableDefs = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroEnvEntry = (fun (p : t_MacroEnv) -> (match p with
  | { f_MacroEnv_macroEnvEntry = dtb__224; f_MacroEnv_macroEnvModules = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroEnvModules = (fun (p : t_MacroEnv) -> (match p with
  | { f_MacroEnv_macroEnvEntry = dtb__226; f_MacroEnv_macroEnvModules = dtb__227 } -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteModule = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__228; f_MacroSite_macroSiteLabel = dtb__229; f_MacroSite_macroSitePrefix = dtb__230; f_MacroSite_macroSiteModules = dtb__231; f_MacroSite_macroSiteNamespaces = dtb__232; f_MacroSite_macroSiteImports = dtb__233; f_MacroSite_macroSiteFixity = dtb__234 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteLabel = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__235; f_MacroSite_macroSiteLabel = dtb__236; f_MacroSite_macroSitePrefix = dtb__237; f_MacroSite_macroSiteModules = dtb__238; f_MacroSite_macroSiteNamespaces = dtb__239; f_MacroSite_macroSiteImports = dtb__240; f_MacroSite_macroSiteFixity = dtb__241 } -> dtb__236
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSitePrefix = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__242; f_MacroSite_macroSiteLabel = dtb__243; f_MacroSite_macroSitePrefix = dtb__244; f_MacroSite_macroSiteModules = dtb__245; f_MacroSite_macroSiteNamespaces = dtb__246; f_MacroSite_macroSiteImports = dtb__247; f_MacroSite_macroSiteFixity = dtb__248 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteModules = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__249; f_MacroSite_macroSiteLabel = dtb__250; f_MacroSite_macroSitePrefix = dtb__251; f_MacroSite_macroSiteModules = dtb__252; f_MacroSite_macroSiteNamespaces = dtb__253; f_MacroSite_macroSiteImports = dtb__254; f_MacroSite_macroSiteFixity = dtb__255 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteNamespaces = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__256; f_MacroSite_macroSiteLabel = dtb__257; f_MacroSite_macroSitePrefix = dtb__258; f_MacroSite_macroSiteModules = dtb__259; f_MacroSite_macroSiteNamespaces = dtb__260; f_MacroSite_macroSiteImports = dtb__261; f_MacroSite_macroSiteFixity = dtb__262 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteImports = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__263; f_MacroSite_macroSiteLabel = dtb__264; f_MacroSite_macroSitePrefix = dtb__265; f_MacroSite_macroSiteModules = dtb__266; f_MacroSite_macroSiteNamespaces = dtb__267; f_MacroSite_macroSiteImports = dtb__268; f_MacroSite_macroSiteFixity = dtb__269 } -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Loader/Macro.vuna"
let v_macroSiteFixity = (fun (p : t_MacroSite) -> (match p with
  | { f_MacroSite_macroSiteModule = dtb__270; f_MacroSite_macroSiteLabel = dtb__271; f_MacroSite_macroSitePrefix = dtb__272; f_MacroSite_macroSiteModules = dtb__273; f_MacroSite_macroSiteNamespaces = dtb__274; f_MacroSite_macroSiteImports = dtb__275; f_MacroSite_macroSiteFixity = dtb__276 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))
