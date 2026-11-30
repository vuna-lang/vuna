open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_MainInfo = { f_MainInfo_miKind : string; f_MainInfo_miHostTags : string B_dData_dList.t_List }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermAux : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf parts)))) (B_dData_dPair.v_firstOf parts)))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u4 : string) (dtb_u_u9 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u10 : string) -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u16 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u2) dtb_u_u9) dtb_u_u10) dtb_u_u16) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u9)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21)))))))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21))))

# 106 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck = (fun (dtb_u_u29 : string) (dtb_u_u30 : string) (dtb_u_u31 : string) (dtb_u_u36 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u37 : string) -> (Obj.repr ((fun (dtb_u_u42 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u42) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u29) dtb_u_u36) dtb_u_u37) dtb_u_u42) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u42) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u36)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
)))))))

# 106 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
))))

# 118 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts = (fun (dtb_u_u70 : string) (dtb_u_u71 : string) (dtb_u_u72 : string) (dtb_u_u77 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u78 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u83) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect dtb_u_u70) dtb_u_u77) dtb_u_u78) dtb_u_u83) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u83) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u77)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
)))))))

# 118 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect nFs) ctx) names) _u_ueffTok) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
))))

# 239 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 242 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | Frontend_dAst.C_Decl_DSig (dtb__24, dtb__25, dtb__26, dtb__27) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else ((v_opaqueSigType mc0) dtb__23))
  | _ -> ((v_opaqueSigType mc0) dtb__23)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 219 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (match dtb__29 with
  | Frontend_dAst.C_Decl_DFun (dtb__31, dtb__32, dtb__33, dtb__34) -> (if ((B_dData_dList.v_memName dtb__31) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30))) dtb__31), ((v_sealAbstractAfter dtb__30) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 206 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (B_dData_dList.v_reverse modules))) entryDecls))

# 278 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__35) -> false
  | Base_dDiag.C_Check_OkC (dtb__36) -> (let nd_uscrut4 = dtb__36 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__37; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__38; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__39; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__40; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__41; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__42; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__43 } -> (match dtb__37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u155 : string) (dtb_u_u160 : string) -> (Obj.repr ((fun (dtb_u_u165 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u160) dtb_u_u165) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader dtb_u_u160) dtb_u_u168) in dtb_u_u170))))))

# 271 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader path) dtb_u_u168) in dtb_u_u170)))

# 368 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u174 : string) (dtb_u_u179 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u180 : string) (dtb_u_u181 : string) -> (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u172) dtb_u_u179) dtb_u_u180) dtb_u_u181) dtb_u_u186) in (let dtb_u_u191 = (match dtb_u_u189 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u193))
  | Base_dDiag.C_Check_OkC (dtb_u_u194) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u179)) dtb_u_u194) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u195) -> (Base_dDiag.C_Check_ErrC (dtb_u_u195))
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u196))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u196)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u197) -> (Base_dDiag.C_Check_ErrC (dtb_u_u197))
  | Base_dDiag.C_Check_OkC (dtb_u_u198) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u196)) (Elab_dTypes.v_dtProgWarnings dtb_u_u198))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u191))))))

# 368 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u189 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u191 = (match dtb_u_u189 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u193))
  | Base_dDiag.C_Check_OkC (dtb_u_u194) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u194) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u195) -> (Base_dDiag.C_Check_ErrC (dtb_u_u195))
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u196))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u196)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u197) -> (Base_dDiag.C_Check_ErrC (dtb_u_u197))
  | Base_dDiag.C_Check_OkC (dtb_u_u198) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u196)) (Elab_dTypes.v_dtProgWarnings dtb_u_u198))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u191)))

# 389 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__55) <> mc0) then (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__55)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__55), (((v_missingDepModules mc0) dtb__56) mc2))) else (((v_missingDepModules mc0) dtb__56) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 648 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dPair.f_Pair_first = dtb__59; B_dData_dPair.f_Pair_second = dtb__60 } -> (match (((v_allocMetas mc0) dtb__60) dtb__58) with
  | { B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__61)); B_dData_dPair.f_Pair_second = dtb__62 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__63, ((v_buildPi dtb__64) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (match dtb__65 with
  | { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = dtb__68 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__68)) with
  | { B_dData_dPair.f_Pair_first = dtb__69; B_dData_dPair.f_Pair_second = dtb__70 } -> (match (((v_allocMetas mc0) dtb__70) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dPair.f_Pair_first = dtb__71; B_dData_dPair.f_Pair_second = dtb__72 } -> (let nd_uscrut18 = dtb__71 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__74 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__72) dtb__66) with
  | { B_dData_dPair.f_Pair_first = dtb__75; B_dData_dPair.f_Pair_second = dtb__76 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = ((v_buildPi dtb__69) dtb__73) }, dtb__75)); B_dData_dPair.f_Pair_second = dtb__76 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__72 }
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__72 }
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if ((Elab_dTypes.v_dtDefName dtb__77) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__77)) else ((v_findDtDef mc0) dtb__78))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u237 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) (dtb_u_u244 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u245 : string) -> (Obj.repr ((fun (dtb_u_u250 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u253 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u237) dtb_u_u244) "<repl>") dtb_u_u245) dtb_u_u250) in (let dtb_u_u255 = (match dtb_u_u253 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u257) -> (Base_dDiag.C_Check_ErrC (dtb_u_u257))
  | Base_dDiag.C_Check_OkC (dtb_u_u258) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u244)) dtb_u_u258) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u259) -> (Base_dDiag.C_Check_ErrC (dtb_u_u259))
  | Base_dDiag.C_Check_OkC (dtb_u_u260) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u260))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u255))))))

# 675 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u253 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u255 = (match dtb_u_u253 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u257) -> (Base_dDiag.C_Check_ErrC (dtb_u_u257))
  | Base_dDiag.C_Check_OkC (dtb_u_u258) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u258) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u259) -> (Base_dDiag.C_Check_ErrC (dtb_u_u259))
  | Base_dDiag.C_Check_OkC (dtb_u_u260) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u260))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u255)))

# 689 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u261 : string) (dtb_u_u262 : string) (dtb_u_u263 : string) (dtb_u_u268 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u269 : string) -> (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = ((((((v_loadReplDecls_u_udirect dtb_u_u261) dtb_u_u262) dtb_u_u263) dtb_u_u268) dtb_u_u269) dtb_u_u274) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u282) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u283) -> (Base_dDiag.C_Check_ErrC (dtb_u_u283))
  | Base_dDiag.C_Check_OkC (dtb_u_u284) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u284) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u285; B_dData_dPair.f_Pair_second = dtb_u_u286 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u287 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u287); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u285) 0) (Elab_dTypes.v_dtDefType dtb_u_u287))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u284))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279))))))

# 689 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u277 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u282) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u283) -> (Base_dDiag.C_Check_ErrC (dtb_u_u283))
  | Base_dDiag.C_Check_OkC (dtb_u_u284) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u284) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u285; B_dData_dPair.f_Pair_second = dtb_u_u286 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u287 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u287); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u285) 0) (Elab_dTypes.v_dtDefType dtb_u_u287))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u284))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279)))

# 733 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (let cand = (if (dtb__93 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__93)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__94) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 742 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__95).f_GenMeta_genMetaId) (dtb__95).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__96) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 747 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (Core_dTerm.C_Term_TPi ((dtb__97).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__97).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__98) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__100)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 759 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__101, dtb__102, dtb__103) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__101)) ((B_dData_dList.v_append (v_metaIdsOf dtb__102)) (v_metaIdsOf dtb__103)))
  | Core_dTerm.C_Term_TCase (dtb__104, dtb__105) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__104)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__105))
  | Core_dTerm.C_Term_TCon (dtb__106, dtb__107) -> (v_metaIdsOfArgs dtb__107)
  | Core_dTerm.C_Term_TApp (dtb__108, dtb__109, dtb__110) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__108)) (v_metaIdsOf dtb__109))
  | Core_dTerm.C_Term_TLam (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> (let tys = (let nd_uscrut6 = dtb__113 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match dtb__116 with
  | { B_dData_dPair.f_Pair_first = dtb__117; B_dData_dPair.f_Pair_second = dtb__118 } -> (match dtb__118 with
  | { B_dData_dPair.f_Pair_first = dtb__119; B_dData_dPair.f_Pair_second = dtb__120 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__119)) (v_metaIdsOfMaybe dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__115)))
  | Core_dTerm.C_Term_TPi (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__124)) (v_metaIdsOf dtb__125))
  | Core_dTerm.C_Term_TMeta (dtb__126) -> (B_dData_dList.C_List__x58__x58_ (dtb__126, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 775 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (v_metaIdsOf dtb__127)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 779 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | { B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = dtb__131 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__130)) (v_metaIdsOfArgs dtb__129))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 783 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__132; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__133; Core_dTerm.f_CaseAlt_caseAltBody = dtb__134 } -> (v_metaIdsOf dtb__134)
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (if ((Elab_dMeta.v_memMetaId dtb__135) dtb__136) then (v_dedupInts dtb__136) else (B_dData_dList.C_List__x58__x58_ (dtb__135, (v_dedupInts dtb__136))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 823 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__137) -> (mc0 = dtb__137)
  | Core_dTerm.C_Term_TApp (dtb__138, dtb__139, dtb__140) -> ((v_headIsMeta mc0) dtb__138)
  | _ -> false
))

# 828 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__141, dtb__142, dtb__143) -> (1 + (v_spineLen dtb__141))
  | _ -> 0
))

# 820 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 832 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 791 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__144, dtb__145, dtb__146) -> ((v_imax ((v_maxMetaArity mc0) dtb__144)) ((v_imax ((v_maxMetaArity mc0) dtb__145)) ((v_maxMetaArity mc0) dtb__146)))
  | Core_dTerm.C_Term_TCase (dtb__147, dtb__148) -> ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArityAlts mc0) dtb__148))
  | Core_dTerm.C_Term_TCon (dtb__149, dtb__150) -> ((v_maxMetaArityArgs mc0) dtb__150)
  | Core_dTerm.C_Term_TLam (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (let tys = (let nd_uscrut7 = dtb__153 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (match dtb__156 with
  | { B_dData_dPair.f_Pair_first = dtb__157; B_dData_dPair.f_Pair_second = dtb__158 } -> (match dtb__158 with
  | { B_dData_dPair.f_Pair_first = dtb__159; B_dData_dPair.f_Pair_second = dtb__160 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__159)) ((v_maxMetaArityMaybe mc0) dtb__160))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__155)))
  | Core_dTerm.C_Term_TPi (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165) -> ((v_imax ((v_maxMetaArity mc0) dtb__164)) ((v_maxMetaArity mc0) dtb__165))
  | Core_dTerm.C_Term_TApp (dtb__166, dtb__167, dtb__168) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__166, dtb__167, dtb__168)))) ((v_imax ((v_maxMetaArity mc0) dtb__166)) ((v_maxMetaArity mc0) dtb__167)))
  | _ -> 0
))
# 808 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> ((v_maxMetaArity mc0) dtb__169)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 812 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (match dtb__170 with
  | { B_dData_dPair.f_Pair_first = dtb__172; B_dData_dPair.f_Pair_second = dtb__173 } -> ((v_imax ((v_maxMetaArity mc0) dtb__172)) ((v_maxMetaArityArgs mc0) dtb__171))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 816 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__174))) ((v_maxMetaArityAlts mc0) dtb__175))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__176) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__176; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__177) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (1 + (v_listLen dtb__179))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 627 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (match dtb__180 with
  | Frontend_dAst.C_Decl_DFun (dtb__182, dtb__183, dtb__184, dtb__185) -> (if (dtb__182 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__183))) else ((v_findArity mc0) dtb__181))
  | _ -> ((v_findArity mc0) dtb__181)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (match ((v_findArity dtb__186) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__186; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__187) mc1)) (fun (more : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__186; B_dData_dPair.f_Pair_second = dtb__188 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 660 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match ((v_findDtDef dtb__189) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__189))
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__191))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__190) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__189; B_dData_dPair.f_Pair_second = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u451 : string) (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u458 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u459 : string) (dtb_u_u460 : string B_dData_dList.t_List) (dtb_u_u461 : string) -> (if ((B_dData_dList.v_length dtb_u_u460) = 0) then (let dtb_u_u463 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u464 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u463)))) else (let dtb_u_u465 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u461) in (match dtb_u_u465 with
  | Base_dDiag.C_Check_OkC (dtb_u_u466) -> (match dtb_u_u466 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u467; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u468; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u469; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u470; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u471; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u472; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u473 } -> (match dtb_u_u467 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u474) -> (let dtb_u_u476 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u477 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u476))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u460) dtb_u_u470) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiag.C_Check_ErrC (dtb_u_u478)) in (Obj.repr ((fun (dtb_u_u481 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u480))))
  | Base_dDiag.C_Check_OkC (dtb_u_u482) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u482) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u483; B_dData_dPair.f_Pair_second = dtb_u_u484 } -> (let dtb_u_u485 = ((B_dData_dList.v_append dtb_u_u483) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u490 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u493 = ((((((v_loadReplDecls_u_udirect dtb_u_u451) dtb_u_u452) dtb_u_u453) dtb_u_u458) (String.concat "" [dtb_u_u459; "\n"; dtb_u_u461; "\n"])) dtb_u_u490) in (let dtb_u_u495 = (match dtb_u_u493 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u497) -> (Base_dDiag.C_Check_ErrC (dtb_u_u497))
  | Base_dDiag.C_Check_OkC (dtb_u_u498) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u484) dtb_u_u485) dtb_u_u498) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u499) -> (Base_dDiag.C_Check_ErrC (dtb_u_u499))
  | Base_dDiag.C_Check_OkC (dtb_u_u500) -> (let dtb_u_u501 = (Frontend_dAst.v_topNames dtb_u_u498) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u500) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u502; B_dData_dPair.f_Pair_second = dtb_u_u503 } -> ((((v_inferEachType dtb_u_u460) dtb_u_u500) dtb_u_u502) dtb_u_u501)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u495))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u504) -> (let dtb_u_u506 = (Base_dDiag.C_Check_ErrC (dtb_u_u504)) in (Obj.repr ((fun (dtb_u_u507 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u506))))
  | _ -> failwith "DT: impossible branch"
))))

# 586 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u463 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u463) else (let dtb_u_u465 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u465 with
  | Base_dDiag.C_Check_OkC (dtb_u_u466) -> (match dtb_u_u466 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u467; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u468; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u469; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u470; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u471; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u472; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u473 } -> (match dtb_u_u467 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u474) -> (let dtb_u_u476 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u476)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u470) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiag.C_Check_ErrC (dtb_u_u478)) in dtb_u_u480)
  | Base_dDiag.C_Check_OkC (dtb_u_u482) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u482) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u483; B_dData_dPair.f_Pair_second = dtb_u_u484 } -> (let dtb_u_u485 = ((B_dData_dList.v_append dtb_u_u483) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u493 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u495 = (match dtb_u_u493 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u497) -> (Base_dDiag.C_Check_ErrC (dtb_u_u497))
  | Base_dDiag.C_Check_OkC (dtb_u_u498) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u484) dtb_u_u485) dtb_u_u498) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u499) -> (Base_dDiag.C_Check_ErrC (dtb_u_u499))
  | Base_dDiag.C_Check_OkC (dtb_u_u500) -> (let dtb_u_u501 = (Frontend_dAst.v_topNames dtb_u_u498) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u500) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u502; B_dData_dPair.f_Pair_second = dtb_u_u503 } -> ((((v_inferEachType targets) dtb_u_u500) dtb_u_u502) dtb_u_u501)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u495)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u504) -> (let dtb_u_u506 = (Base_dDiag.C_Check_ErrC (dtb_u_u504)) in dtb_u_u506)
  | _ -> failwith "DT: impossible branch"
))))

# 840 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u508 : string) (dtb_u_u509 : string) (dtb_u_u510 : string) (dtb_u_u515 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u516 : string) (dtb_u_u517 : string) -> (Obj.repr ((fun (dtb_u_u522 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u525 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u508) dtb_u_u515) dtb_u_u516) dtb_u_u517) dtb_u_u522) in (let dtb_u_u527 = (match dtb_u_u525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u529) -> (Base_dDiag.C_Check_ErrC (dtb_u_u529))
  | Base_dDiag.C_Check_OkC (dtb_u_u530) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u515)) dtb_u_u530) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u531) -> (Base_dDiag.C_Check_ErrC (dtb_u_u531))
  | Base_dDiag.C_Check_OkC (dtb_u_u532) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u532)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u527))))))

# 840 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u525 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u527 = (match dtb_u_u525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u529) -> (Base_dDiag.C_Check_ErrC (dtb_u_u529))
  | Base_dDiag.C_Check_OkC (dtb_u_u530) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u530) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u531) -> (Base_dDiag.C_Check_ErrC (dtb_u_u531))
  | Base_dDiag.C_Check_OkC (dtb_u_u532) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u532)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u527)))

# 854 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u533 : string) (dtb_u_u534 : string) (dtb_u_u535 : string) (dtb_u_u540 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u541 : string) (dtb_u_u542 : string) -> (Obj.repr ((fun (dtb_u_u547 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u550 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u533) dtb_u_u540) dtb_u_u541) dtb_u_u542) dtb_u_u547) in (let dtb_u_u552 = (match dtb_u_u550 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u554) -> (Base_dDiag.C_Check_ErrC (dtb_u_u554))
  | Base_dDiag.C_Check_OkC (dtb_u_u555) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u540)) dtb_u_u555) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u556) -> (Base_dDiag.C_Check_ErrC (dtb_u_u556))
  | Base_dDiag.C_Check_OkC (dtb_u_u557) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u557)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u552))))))

# 854 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u550 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u552 = (match dtb_u_u550 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u554) -> (Base_dDiag.C_Check_ErrC (dtb_u_u554))
  | Base_dDiag.C_Check_OkC (dtb_u_u555) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u555) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u556) -> (Base_dDiag.C_Check_ErrC (dtb_u_u556))
  | Base_dDiag.C_Check_OkC (dtb_u_u557) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u557)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u552)))

# 868 "Vuna/Compiler/Driver/Dt.vuna"
let v_mainKindNames = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Base_dIntrinsics.v_intTypeName; B_dData_dPair.f_Pair_second = "Int" }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Base_dIntrinsics.v_natTypeName; B_dData_dPair.f_Pair_second = "Nat" }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Base_dIntrinsics.v_strTypeName; B_dData_dPair.f_Pair_second = "String" }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Base_dIntrinsics.v_boolTypeName; B_dData_dPair.f_Pair_second = "Bool" }, B_dData_dList.C_List_Nil))))))))

# 878 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_lookupMainKind = (fun (mc0 : string) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (if ((B_dData_dPair.v_firstOf dtb__226) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__226))) else ((v_lookupMainKind mc0) dtb__227))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 872 "Vuna/Compiler/Driver/Dt.vuna"
let v_mainKindForName = (fun (g : string) -> (match ((v_lookupMainKind g) v_mainKindNames) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (Base_dDiag.C_Check_OkC (dtb__228))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ("Other"))
  | _ -> failwith "DT: impossible branch"
))

# 889 "Vuna/Compiler/Driver/Dt.vuna"
let v_mainInfoForName = (fun (g : string) -> (match (v_mainKindForName g) with
  | Base_dDiag.C_Check_ErrC (dtb__229) -> (Base_dDiag.C_Check_ErrC (dtb__229))
  | Base_dDiag.C_Check_OkC (dtb__230) -> (Base_dDiag.C_Check_OkC ({ f_MainInfo_miKind = dtb__230; f_MainInfo_miHostTags = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 944 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 948 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (match dtb__231 with
  | Frontend_dAst.C_Decl_DFun (dtb__233, dtb__234, dtb__235, dtb__236) -> (if (dtb__233 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb__232); B_dData_dPair.f_Pair_second = dtb__235 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 324 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u577 : string) (dtb_u_u582 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u583 : string) (dtb_u_u584 : string) -> (Obj.repr ((fun (dtb_u_u589 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u592 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u575) dtb_u_u582) "<repl>") (String.concat "" [dtb_u_u583; "\n"; v_replExprName; " = "; dtb_u_u584; "\n"])) dtb_u_u589) in (let dtb_u_u594 = (match dtb_u_u592 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u596) -> (Base_dDiag.C_Check_ErrC (dtb_u_u596))
  | Base_dDiag.C_Check_OkC (dtb_u_u597) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u582)) dtb_u_u597) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u598) -> (Base_dDiag.C_Check_ErrC (dtb_u_u598))
  | Base_dDiag.C_Check_OkC (dtb_u_u599) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u599))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u599)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u601)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u602) -> (Base_dDiag.C_Check_ErrC (dtb_u_u602))
  | Base_dDiag.C_Check_OkC (dtb_u_u603) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u603; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u601) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u594))))))

# 324 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u592 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u594 = (match dtb_u_u592 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u596) -> (Base_dDiag.C_Check_ErrC (dtb_u_u596))
  | Base_dDiag.C_Check_OkC (dtb_u_u597) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u597) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u598) -> (Base_dDiag.C_Check_ErrC (dtb_u_u598))
  | Base_dDiag.C_Check_OkC (dtb_u_u599) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u599))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u599)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u601)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u602) -> (Base_dDiag.C_Check_ErrC (dtb_u_u602))
  | Base_dDiag.C_Check_OkC (dtb_u_u603) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u603; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u601) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u594)))

# 343 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u604 : string) (dtb_u_u605 : string) (dtb_u_u606 : string) (dtb_u_u611 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u612 : string) (dtb_u_u613 : string) -> (Obj.repr ((fun (dtb_u_u618 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u621 = (((((((v_replProgramFull_u_udirect dtb_u_u604) dtb_u_u605) dtb_u_u606) dtb_u_u611) dtb_u_u612) dtb_u_u613) dtb_u_u618) in (let dtb_u_u623 = (match dtb_u_u621 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u625) -> (Base_dDiag.C_Check_ErrC (dtb_u_u625))
  | Base_dDiag.C_Check_OkC (dtb_u_u626) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u626)) (B_dData_dPair.v_secondOf dtb_u_u626))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u623))))))

# 343 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u621 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u623 = (match dtb_u_u621 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u625) -> (Base_dDiag.C_Check_ErrC (dtb_u_u625))
  | Base_dDiag.C_Check_OkC (dtb_u_u626) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u626)) (B_dData_dPair.v_secondOf dtb_u_u626))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u623)))

# 356 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u627 : string) (dtb_u_u628 : string) (dtb_u_u629 : string) (dtb_u_u634 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u635 : string) (dtb_u_u636 : string) -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u644 = (((((((v_replProgramFull_u_udirect dtb_u_u627) dtb_u_u628) dtb_u_u629) dtb_u_u634) dtb_u_u635) dtb_u_u636) dtb_u_u641) in (let dtb_u_u646 = (match dtb_u_u644 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u648))
  | Base_dDiag.C_Check_OkC (dtb_u_u649) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u649)) (B_dData_dPair.v_secondOf dtb_u_u649))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u646))))))

# 356 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u644 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u646 = (match dtb_u_u644 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u648))
  | Base_dDiag.C_Check_OkC (dtb_u_u649) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u649)) (B_dData_dPair.v_secondOf dtb_u_u649))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u646)))

# 1020 "Vuna/Compiler/Driver/Dt.vuna"
let v_stuckText = (fun (v : Core_dTerm.t_Value) -> (let s = ((Core_dEval.v_showValueAt 6) v) in (if ((String.length s) > 300) then ((((B_dData_dString.v_substring 0) 300) s) ^ "\226\128\166") else s)))

# 1011 "Vuna/Compiler/Driver/Dt.vuna"
let v_interpMainShow = (fun (table : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (sols : Core_dTerm.t_Sols) (mainVal : Core_dTerm.t_Value) -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) table)) sols) Core_dEval.v_normalizeFuelBound) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_mainShowDefName, (B_dData_dList.C_List__x58__x58_ (mainVal, B_dData_dList.C_List_Nil))))))) with
  | Core_dTerm.C_Value_VStr (dtb__255) -> (Base_dDiag.C_Check_OkC (dtb__255))
  | _ -> ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_MainNotValue (""))) (v_stuckText mainVal))
))

# 1027 "Vuna/Compiler/Driver/Dt.vuna"
let v_mainActionKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__256, dtb__257, dtb__258) -> (match dtb__256 with
  | Core_dTerm.C_Term_TApp (dtb__259, dtb__260, dtb__261) -> (match dtb__259 with
  | Core_dTerm.C_Term_TGlobal (dtb__262) -> (if (dtb__262 = Base_dIntrinsics.v_effTypeName) then "Eff" else "")
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 1035 "Vuna/Compiler/Driver/Dt.vuna"
let v_isNilRowTermDt = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCon (dtb__263, dtb__264) -> (match dtb__264 with
  | B_dData_dList.C_List_Nil -> (dtb__263 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
)
  | Core_dTerm.C_Term_TGlobal (dtb__265) -> (dtb__265 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 1040 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findMainDef = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__266, dtb__267) -> (if ((Elab_dTypes.v_dtDefName dtb__266) = "main") then (B_dData_dMaybe.C_Maybe_Just (dtb__266)) else (v_findMainDef dtb__267))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1045 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_defTableOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (match (Elab_dTypes.v_dtDefBody dtb__268) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb__268); B_dData_dPair.f_Pair_second = dtb__270 }, (v_defTableOf dtb__269)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_defTableOf dtb__269)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 925 "Vuna/Compiler/Driver/Dt.vuna"
let v_mainInfoOfDefs = (fun (entry : string) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match (v_findMainDef defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dCg.v_cgErr0At { Base_dSource.f_Span_spanFile = entry; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) Base_dDiagnostics_dCg.C_CgErr_NoMain)
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (if ((v_mainActionKind (Elab_dTypes.v_dtDefType dtb__271)) = "Eff") then (Base_dDiag.C_Check_OkC ({ f_MainInfo_miKind = "Eff"; f_MainInfo_miHostTags = (Lowering_dEntry.v_mainRowTags (Elab_dTypes.v_dtDefType dtb__271)) })) else (match ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (v_defTableOf defs))) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__271))) with
  | Core_dTerm.C_Value_VNeutral (dtb__272) -> (match dtb__272 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__273, dtb__274) -> (match dtb__274 with
  | B_dData_dList.C_List_Nil -> (v_mainInfoForName dtb__273)
  | _ -> (Base_dDiag.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = B_dData_dList.C_List_Nil }))
)
  | _ -> (Base_dDiag.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = B_dData_dList.C_List_Nil }))
)
  | _ -> (Base_dDiag.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = B_dData_dList.C_List_Nil }))
))
  | _ -> failwith "DT: impossible branch"
))

# 912 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtMainInfo = (fun (dtb_u_u681 : string) (dtb_u_u682 : string) (dtb_u_u683 : string) (dtb_u_u688 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u689 : string) -> (Obj.repr ((fun (dtb_u_u694 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u697 = ((((((v_dtLoad_u_udirect dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u688) dtb_u_u689) dtb_u_u694) in (let dtb_u_u699 = (match dtb_u_u697 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u701) -> (Base_dDiag.C_Check_ErrC (dtb_u_u701))
  | Base_dDiag.C_Check_OkC (dtb_u_u702) -> (match (Elab_dDriver.v_elabProgram (B_dData_dPair.v_firstOf dtb_u_u702)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u703) -> (Base_dDiag.C_Check_ErrC (dtb_u_u703))
  | Base_dDiag.C_Check_OkC (dtb_u_u704) -> ((v_mainInfoOfDefs dtb_u_u689) (B_dData_dPair.v_secondOf dtb_u_u704))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u699))))))

# 912 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtMainInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u697 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u699 = (match dtb_u_u697 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u701) -> (Base_dDiag.C_Check_ErrC (dtb_u_u701))
  | Base_dDiag.C_Check_OkC (dtb_u_u702) -> (match (Elab_dDriver.v_elabProgram (B_dData_dPair.v_firstOf dtb_u_u702)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u703) -> (Base_dDiag.C_Check_ErrC (dtb_u_u703))
  | Base_dDiag.C_Check_OkC (dtb_u_u704) -> ((v_mainInfoOfDefs entry) (B_dData_dPair.v_secondOf dtb_u_u704))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u699)))

# 901 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtMainKind = (fun (dtb_u_u705 : string) (dtb_u_u706 : string) (dtb_u_u707 : string) (dtb_u_u712 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u713 : string) -> (Obj.repr ((fun (dtb_u_u718 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u721 = ((((((v_dtMainInfo_u_udirect dtb_u_u705) dtb_u_u706) dtb_u_u707) dtb_u_u712) dtb_u_u713) dtb_u_u718) in (let dtb_u_u723 = (match dtb_u_u721 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u725) -> (Base_dDiag.C_Check_ErrC (dtb_u_u725))
  | Base_dDiag.C_Check_OkC (dtb_u_u726) -> (Base_dDiag.C_Check_OkC ((dtb_u_u726).f_MainInfo_miKind))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u723))))))

# 901 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtMainKind_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u721 = ((((((v_dtMainInfo_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u723 = (match dtb_u_u721 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u725) -> (Base_dDiag.C_Check_ErrC (dtb_u_u725))
  | Base_dDiag.C_Check_OkC (dtb_u_u726) -> (Base_dDiag.C_Check_OkC ((dtb_u_u726).f_MainInfo_miKind))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u723)))

# 971 "Vuna/Compiler/Driver/Dt.vuna"
let v_evalDtMainCore = (fun (program : Elab_dTypes.t_DtProgram) -> (match (v_findMainDef (Elab_dTypes.v_dtProgDefs program)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain)
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (let table = (v_defTableOf (Elab_dTypes.v_dtProgDefs program)) in (let sols = Core_dTerm.v_solsEmpty in (let mainVal = ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) table)) sols) Core_dEval.v_normalizeFuelBound) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ("main", B_dData_dList.C_List_Nil))))) in (if (B_dData_dBool.v_not ((v_mainActionKind (Elab_dTypes.v_dtDefType dtb__285)) = "")) then (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_InterpCannotExecuteEffects) else (let nd_uscrut6 = mainVal in (match nd_uscrut6 with
  | Core_dTerm.C_Value_VFloat (dtb__286) -> (Base_dDiag.C_Check_OkC ((Core_dEval.v_showFloatOf dtb__286)))
  | Core_dTerm.C_Value_VIf (dtb__287, dtb__288, dtb__289) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VBool (dtb__290) -> (Base_dDiag.C_Check_OkC ((Core_dEval.v_showValue mainVal)))
  | Core_dTerm.C_Value_VStr (dtb__291) -> (Base_dDiag.C_Check_OkC ((Core_dEval.v_showValue mainVal)))
  | Core_dTerm.C_Value_VInt (dtb__292) -> (Base_dDiag.C_Check_OkC ((string_of_int dtb__292)))
  | Core_dTerm.C_Value_VProj (dtb__293, dtb__294, dtb__295, dtb__296, dtb__297) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VCase (dtb__298, dtb__299) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VCon (dtb__300, dtb__301) -> (match (Core_dEval.v_natValueToInt mainVal) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__302) -> (Base_dDiag.C_Check_OkC ((string_of_int dtb__302)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_interpMainShow table) sols) mainVal)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VApp (dtb__303, dtb__304) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VMeta (dtb__305, dtb__306) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VNeutral (dtb__307) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VLam (dtb__308, dtb__309, dtb__310) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VPi (dtb__311, dtb__312, dtb__313, dtb__314, dtb__315) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VType (dtb__316) -> (((v_interpMainShow table) sols) mainVal)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 960 "Vuna/Compiler/Driver/Dt.vuna"
let v_evalDtMain = (fun (program : Elab_dTypes.t_DtProgram) -> (v_evalDtMainCore program))

# 300 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u765 : string) (dtb_u_u766 : string) (dtb_u_u767 : string) (dtb_u_u772 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u773 : string) -> (Obj.repr ((fun (dtb_u_u778 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u781 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u765) dtb_u_u766) dtb_u_u767) dtb_u_u772) dtb_u_u773) dtb_u_u778) in (let dtb_u_u783 = (match dtb_u_u781 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u785) -> (Base_dDiag.C_Check_ErrC (dtb_u_u785))
  | Base_dDiag.C_Check_OkC (dtb_u_u786) -> (let dtb_u_u787 = (B_dData_dPair.v_secondOf dtb_u_u786) in (let dtb_u_u788 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u787)) (B_dData_dPair.v_firstOf dtb_u_u787)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u788)) v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u783))))))

# 300 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u781 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u783 = (match dtb_u_u781 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u785) -> (Base_dDiag.C_Check_ErrC (dtb_u_u785))
  | Base_dDiag.C_Check_OkC (dtb_u_u786) -> (let dtb_u_u787 = (B_dData_dPair.v_secondOf dtb_u_u786) in (let dtb_u_u788 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u787)) (B_dData_dPair.v_firstOf dtb_u_u787)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u788)) v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u783)))

# 1056 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry))

# 1056 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))

# 1065 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 1062 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 1134 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaList = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__321, dtb__322) -> ((v_maxMetaList (if (dtb__321 > mc0) then dtb__321 else mc0)) dtb__322)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1138 "Vuna/Compiler/Driver/Dt.vuna"
let v_maxMetaDef = (fun (m : int) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> ((v_maxMetaList m) (Elab_dMeta.v_termMetasAll dtb__323))
  | B_dData_dMaybe.C_Maybe_Nothing -> m
  | _ -> failwith "DT: impossible branch"
))

# 1144 "Vuna/Compiler/Driver/Dt.vuna"
let v_maxMetaCached = (fun (m : int) (cp : Driver_dCache.t_CachedProgram) -> (((B_dData_dList.v_foldl v_maxMetaDef) m) (Driver_dCache.v_cachedDefs cp)))

# 1147 "Vuna/Compiler/Driver/Dt.vuna"
let v_maxMetaCps = (fun (cps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (((B_dData_dList.v_foldl v_maxMetaCached) (0 - 1)) cps))

# 1150 "Vuna/Compiler/Driver/Dt.vuna"
let v_cleanStartNext = (fun (cps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let m = (v_maxMetaCps cps) in (if (m < 0) then 0 else (m + 1))))

# 1163 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_dedupKeepLastGo = (fun mc0 mc1 (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) mc3 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325) -> (let k = (mc0 dtb__324) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) k) mc2) then ((((v_dedupKeepLastGo mc0) dtb__325) mc2) mc3) else ((((v_dedupKeepLastGo mc0) dtb__325) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) k) true) mc2)) (B_dData_dList.C_List__x58__x58_ (dtb__324, mc3)))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1160 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupKeepLast = (fun key xs -> ((((v_dedupKeepLastGo key) (B_dData_dList.v_reverse xs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 1178 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupDefs = (fun (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDefName) ds))

# 1181 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_bodyPairs = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match (Elab_dTypes.v_dtDefBody dtb__326) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb__326); B_dData_dPair.f_Pair_second = dtb__328 }, (v_bodyPairs dtb__327)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_bodyPairs dtb__327)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1175 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupDefBodies = (fun (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (v_bodyPairs (v_dedupDefs ds)))

# 1188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupDatas = (fun (ds : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtDataName) ds))

# 1191 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupInsts = (fun (ds : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtInstKey) ds))

# 1194 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupClasses = (fun (ds : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> ((v_dedupKeepLast Elab_dTypes.v_dtClassName) ds))

# 1197 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((v_dedupKeepLast (fun (g : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic g)))) gs))

# 1105 "Vuna/Compiler/Driver/Dt.vuna"
let v_depStartOfAt = (fun (next : int) (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let datas = (v_dedupDatas ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) progs)) in (let dataKeys = ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) datas)) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) datas)) in (let defGlobals = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf (Obj.magic p))) dataKeys)) false))) (v_dedupGlobals ((B_dData_dList.v_append Elab_dPrelude.v_preludeGlobals) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) progs)))) in (let globals = ((B_dData_dList.v_append defGlobals) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDataName d); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtDataKind d) })) datas)) in (let opaqueNames = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_concatMap Driver_dCache.v_cachedOpaqueOf) progs)) in (let bodies = ((B_dData_dList.v_filter (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf (Obj.magic p))) opaqueNames)))) (v_dedupDefBodies ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) progs))) in (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((Elab_dDriver.v_addDatasEc ec0) datas) in (let ec2 = ((Elab_dDriver.v_addInstsEc ec1) (v_dedupInsts ((B_dData_dList.v_concatMap Driver_dCache.v_cachedInsts) progs))) in (let ec3 = ((Elab_dDriver.v_addClassesEc ec2) (v_dedupClasses ((B_dData_dList.v_concatMap Driver_dCache.v_cachedClasses) progs))) in (let ec4 = ((Elab_dTypes.v_ecPutNext ec3) next) in (let ec5 = ((Elab_dTypes.v_ecPutGlobalsTbl ec4) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) globals)) in (let ec6 = ((Elab_dTypes.v_ecPutDefTbl ec5) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) bodies)) in { B_dData_dPair.f_Pair_first = ec6; B_dData_dPair.f_Pair_second = globals }))))))))))))))

# 1130 "Vuna/Compiler/Driver/Dt.vuna"
let v_depStartOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((v_depStartOfAt 0) progs))

# 1235 "Vuna/Compiler/Driver/Dt.vuna"
let v_sortNames = (B_dData_dSort.v_sortBy (fun (a : string) (b : string) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (Obj.magic a)) (Obj.magic b))))

# 1243 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_dedupSortedGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> ((v_dedupSortedGo dtb__330) (B_dData_dList.C_List__x58__x58_ (dtb__329, mc1)))
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> (if (dtb__329 = dtb__331) then ((v_dedupSortedGo dtb__330) mc1) else ((v_dedupSortedGo dtb__330) (B_dData_dList.C_List__x58__x58_ (dtb__329, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1240 "Vuna/Compiler/Driver/Dt.vuna"
let v_dedupSortedNames = (fun (xs : string B_dData_dList.t_List) -> (B_dData_dList.v_reverse ((v_dedupSortedGo xs) B_dData_dList.C_List_Nil)))

# 1250 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_nameSlotTbl = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__333; B_dData_dPair.f_Pair_second = mc1 }, ((v_nameSlotTbl dtb__334) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_depSlotsOf = (fun (names0 : string B_dData_dList.t_List) -> (let names = (v_dedupSortedNames (v_sortNames names0)) in (if ((B_dData_dList.v_length names) <> (B_dData_dList.v_length names0)) then (Base_dDiag.v_icInternal "iface: duplicate dependency module name") else (Base_dDiag.C_Check_OkC (((v_nameSlotTbl names) 0))))))

# 1254 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_shiftedDepProgramsGo = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (match ((B_dData_dList.v_lookupPair (Driver_dIface.v_miNameOf dtb__335)) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("iface: dependency module missing from shift table: " ^ (Driver_dIface.v_miNameOf dtb__335)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> ((Base_dCommon.v_bind ((Driver_dCache.v_shiftCachedProgram ((dtb__337 + 1) * Driver_dCache.v_summaryMetaSegment)) (Driver_dIface.v_miCachedOf dtb__335))) (fun (cp : Driver_dCache.t_CachedProgram) -> ((Base_dCommon.v_bind ((v_shiftedDepProgramsGo mc0) dtb__336)) (fun (rest2 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (cp, rest2))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1216 "Vuna/Compiler/Driver/Dt.vuna"
let v_shiftedDepPrograms = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match (v_depSlotsOf ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) with
  | Base_dDiag.C_Check_ErrC (dtb__338) -> (Base_dDiag.C_Check_ErrC (dtb__338))
  | Base_dDiag.C_Check_OkC (dtb__339) -> ((v_shiftedDepProgramsGo dtb__339) ifaces)
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtPrepareTermAux = (fun (aux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls aux)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings (B_dData_dPair.v_secondOf p))) (fun (ds : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (ds)))))))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dtAuxForTermination = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> (match dtb__340 with
  | Frontend_dAst.C_Decl_DFun (dtb__342, dtb__343, dtb__344, dtb__345) -> (match (Elab_dTermination_dMeasure.v_projectionOfDef { B_dData_dPair.f_Pair_first = dtb__342; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_map (fun (x : Frontend_dAst.t_Pat) -> (Obj.magic x))) dtb__343); B_dData_dPair.f_Pair_second = dtb__344 }, B_dData_dList.C_List_Nil)) }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (B_dData_dList.C_List__x58__x58_ (dtb__340, (v_dtAuxForTermination dtb__341)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_dtAuxForTermination dtb__341)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__340, (v_dtAuxForTermination dtb__341)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1323 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWith termAux) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__347; B_dData_dPair.f_Pair_second = dtb__348 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__348)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__347) (v_dtAuxForTermination preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleIface) -> (String.concat "" [(Driver_dIface.v_miNameOf m); ":"; (Driver_dIface.v_miIfaceHashOf m)]))

# 1348 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 1353 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (if ((dtb__349).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__349)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf parts)) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termAux = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (Base_dDiag.C_Check_OkC ((dtb__350).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_dtPrepareTermAux termAux)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termAux) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) })))))))))))))))))))))))

# 434 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckParts = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind ((((((v_replCheckPartsAux start) pkgName) deps) parts) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : ((Elab_dTypes.t_DtProgram, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf r))))))

# 1386 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dPair.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termAux = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly)) ((B_dData_dList.v_concatMap Driver_dIface.v_miDeclsOf) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (Base_dDiag.C_Check_OkC ((dtb__354).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let missingPrepared = ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_length (Driver_dIface.v_miPreparedOf mi)) = 0))) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> (dtb__353).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_miCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (dtb__352).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_depStartOfAt (v_cleanStartNext cleanCps)) ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (Base_dDiag.C_Check_OkC ((dtb__351).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((B_dData_dList.v_length ifacePrepared) > 0) then ((B_dData_dList.v_length missingPrepared) = 0) else false) then (Base_dDiag.C_Check_OkC (ifacePrepared)) else (v_dtPrepareTermAux termAux))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dPair.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dPair.v_secondOf start); f_DtIncrSetup_dsTermAux = termAux; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))))))

# 1463 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermAux) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1543 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Lowering_dEnv.v_mkLwEnv allDatas) defs) globals) "")) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerUnitOf env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) unitDatas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Lowering_dEnv.v_lwEnvShared env)) unitIr)))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))))))

# 1498 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1524 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDatas = (Elab_dTypes.v_dtProgDatas prog) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) newDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache }))))))))

# 1677 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1680 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleNamed = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (if ((Loader_dModules.v_moduleNameOf dtb__355) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__355)) else ((v_findModuleNamed dtb__356) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1685 "Vuna/Compiler/Driver/Dt.vuna"
let v_topoDepsOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1692 "Vuna/Compiler/Driver/Dt.vuna"
let v_moduleOrderLess = (fun (a : Loader_dModules.t_Module) (b : Loader_dModules.t_Module) -> (let ka = (Base_dHash.v_contentKey (Loader_dModules.v_moduleNameOf a)) in (let kb = (Base_dHash.v_contentKey (Loader_dModules.v_moduleNameOf b)) in (if (ka <> kb) then (ka < kb) else ((Loader_dModules.v_moduleNameOf a) <= (Loader_dModules.v_moduleNameOf b))))))

# 1699 "Vuna/Compiler/Driver/Dt.vuna"
let v_topoModules = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> (let sorted = ((B_dData_dSort.v_sortBy v_moduleOrderLess) mods) in (((Loader_dClosure.v_topoOrderBy Loader_dModules.v_moduleNameOf) v_topoDepsOf) sorted)))

# 1707 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : (string, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1707 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : (string, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1042 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u1043 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u1044 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u1042) dtb_u_u1043) extraDefLocs)) _u_ueffTok)))))

# 1715 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u1045 : string) (dtb_u_u1046 : string) (dtb_u_u1047 : string) (dtb_u_u1048 : string) (dtb_u_u1054 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1055 : string) (dtb_u_u1056 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1057 : t_CheckedPackage) (dtb_u_u1058 : bool) (dtb_u_u1059 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1060 = (v_topoModules (B_dData_dPair.v_secondOf dtb_u_u1056)) in (let dtb_u_u1061 = ((B_dData_dList.v_map (fun (dtb_u_u1075 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1075); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1075) })) dtb_u_u1060) in (Obj.repr ((fun (dtb_u_u1066 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1069 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1045) dtb_u_u1046) dtb_u_u1047) dtb_u_u1048) dtb_u_u1054) dtb_u_u1061) (B_dData_dPair.v_firstOf dtb_u_u1056)) (dtb_u_u1057).f_CheckedPackage_checkedProgram) dtb_u_u1058) dtb_u_u1059) dtb_u_u1066) in (let dtb_u_u1071 = (match dtb_u_u1069 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1073) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1073))
  | Base_dDiag.C_Check_OkC (dtb_u_u1074) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1074; B_dData_dPair.f_Pair_second = dtb_u_u1057 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1071))))))))

# 1715 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1060 = (v_topoModules (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1061 = ((B_dData_dList.v_map (fun (dtb_u_u1075 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1075); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1075) })) dtb_u_u1060) in (let dtb_u_u1069 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1061) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1071 = (match dtb_u_u1069 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1073) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1073))
  | Base_dDiag.C_Check_OkC (dtb_u_u1074) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1074; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1071)))))

# 1747 "Vuna/Compiler/Driver/Dt.vuna"
let v_moduleOfIface = (fun (mi : Driver_dIface.t_ModuleIface) -> { Loader_dModules.f_Module_moduleNameOf = (Driver_dIface.v_miNameOf mi); Loader_dModules.f_Module_modulePackageOf = (Driver_dIface.v_miPackageOf mi); Loader_dModules.f_Module_moduleImportsOf = (Driver_dIface.v_miImportsOf mi); Loader_dModules.f_Module_moduleImplicitImportsOf = (Driver_dIface.v_miImplicitImportsOf mi); Loader_dModules.f_Module_moduleDeclsOf = (Driver_dIface.v_miDeclsOf mi); Loader_dModules.f_Module_moduleExportsOf = (Driver_dIface.v_miExportsOf mi); Loader_dModules.f_Module_moduleFixitiesOf = (Driver_dIface.v_miFixitiesOf mi); Loader_dModules.f_Module_moduleReexportsOf = B_dData_dList.C_List_Nil; Loader_dModules.f_Module_moduleOpaqueOf = (Driver_dCache.v_cachedOpaqueOf (Driver_dIface.v_miCachedOf mi)); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf (Driver_dIface.v_miExportsOf mi)); Loader_dModules.f_Module_moduleFixFactsOf = Frontend_dCst.v_emptyFixityFacts })

# 1264 "Vuna/Compiler/Driver/Dt.vuna"
let v_modulesOfIfaces = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) ifaces)))

# 1767 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1776 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__361)) + (v_importsEdgeCount dtb__362))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1773 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1780 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__363, dtb__364) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__363) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__364) else (match ((v_findModuleNamed mc1) dtb__363) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__363, mc2))) dtb__364)
  | B_dData_dMaybe.C_Maybe_Just (dtb__365) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__363, mc2))) ((B_dData_dList.v_append dtb__364) (v_importsOfModuleNames dtb__365)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1792 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__366; Loader_dModules.f_Project_projectEntryImports = dtb__367; Loader_dModules.f_Project_projectImplicitImports = dtb__368; Loader_dModules.f_Project_projectModules = dtb__369; Loader_dModules.f_Project_projectEntryPkg = dtb__370; Loader_dModules.f_Project_projectEntryFixities = dtb__371; Loader_dModules.f_Project_projectEntryName = dtb__372; Loader_dModules.f_Project_projectEntryFacts = dtb__373 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__367) dtb__368)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__369)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__369) starts)) dtb__369) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__369) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__366; Loader_dModules.f_Project_projectEntryImports = dtb__367; Loader_dModules.f_Project_projectImplicitImports = dtb__368; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__370; Loader_dModules.f_Project_projectEntryFixities = dtb__371; Loader_dModules.f_Project_projectEntryName = dtb__372; Loader_dModules.f_Project_projectEntryFacts = dtb__373 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1802 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental = (fun (dtb_u_u1111 : string) (dtb_u_u1112 : string) (dtb_u_u1113 : string) (dtb_u_u1118 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1119 : string) (dtb_u_u1120 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1121 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1122 = ((B_dData_dList.v_append (v_modulesOfIfaces dtb_u_u1120)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) dtb_u_u1121))) in (let dtb_u_u1123 = ((B_dData_dList.v_append dtb_u_u1120) dtb_u_u1121) in (Obj.repr ((fun (dtb_u_u1128 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1131 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1128) in (let dtb_u_u1139 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u1111) dtb_u_u1118) dtb_u_u1119) dtb_u_u1122) dtb_u_u1128) in (match dtb_u_u1139 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1140) -> (let dtb_u_u1142 = (Base_dDiag.C_Check_ErrC (dtb_u_u1140)) in dtb_u_u1142)
  | Base_dDiag.C_Check_OkC (dtb_u_u1144) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1118)) dtb_u_u1144) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1145; B_dData_dPair.f_Pair_second = dtb_u_u1146 } -> (let dtb_u_u1154 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1128) in (let dtb_u_u1156 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1118)) ((v_preloadKeepOf dtb_u_u1123) dtb_u_u1146)) dtb_u_u1145) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1122 = ((B_dData_dList.v_append (v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1123 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1131 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1139 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) dtb_u_u1122) _u_ueffTok) in (match dtb_u_u1139 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1140) -> (let dtb_u_u1142 = (Base_dDiag.C_Check_ErrC (dtb_u_u1140)) in dtb_u_u1142)
  | Base_dDiag.C_Check_OkC (dtb_u_u1144) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1144) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1145; B_dData_dPair.f_Pair_second = dtb_u_u1146 } -> (let dtb_u_u1154 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1156 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1123) dtb_u_u1146)) dtb_u_u1145) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1806 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) depNames))) ifaces)))

# 486 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u1164 : string) (dtb_u_u1165 : string) (dtb_u_u1166 : string) (dtb_u_u1167 : string) (dtb_u_u1168 : string) (dtb_u_u1175 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1176 : string) (dtb_u_u1177 : string) (dtb_u_u1178 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1179 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1180 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1178)))) else 0) in (let dtb_u_u1181 = (String.concat "" [dtb_u_u1176; "\n"; v_replExprName; " = "; dtb_u_u1177; "\n"]) in (Obj.repr ((fun (dtb_u_u1186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1189 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u1164) dtb_u_u1175) "<repl>") dtb_u_u1181) (v_modulesOfIfaces dtb_u_u1178)) dtb_u_u1186) in (match dtb_u_u1189 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1190) -> (let dtb_u_u1192 = (Base_dDiag.C_Check_ErrC (dtb_u_u1190)) in dtb_u_u1192)
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1175)) dtb_u_u1194) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1195; B_dData_dPair.f_Pair_second = dtb_u_u1196 } -> (let dtb_u_u1197 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1175)) dtb_u_u1196) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1178)) in (let dtb_u_u1198 = (if ((B_dData_dList.v_length dtb_u_u1197) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1197))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1197) = 0) then (let dtb_u_u1200 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1175)) ((v_preloadKeepOf dtb_u_u1178) dtb_u_u1196)) dtb_u_u1195) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1202) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1202))
  | Base_dDiag.C_Check_OkC (dtb_u_u1203) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1175)) (B_dData_dPair.v_secondOf dtb_u_u1203)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1178))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1204))
  | Base_dDiag.C_Check_OkC (dtb_u_u1205) -> (let dtb_u_u1206 = (B_dData_dPair.v_secondOf dtb_u_u1203) in ((((((v_replCheckPartsAux (v_depStartOf dtb_u_u1205)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1175)) dtb_u_u1205) dtb_u_u1206) dtb_u_u1178) dtb_u_u1179))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1200) else (let dtb_u_u1214 = (((((((v_replProgramFull_u_udirect dtb_u_u1164) dtb_u_u1165) dtb_u_u1166) dtb_u_u1175) dtb_u_u1176) dtb_u_u1177) dtb_u_u1186) in (let dtb_u_u1216 = (match dtb_u_u1214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1218))
  | Base_dDiag.C_Check_OkC (dtb_u_u1219) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1219; B_dData_dPair.f_Pair_second = dtb_u_u1179 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1216)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 486 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1180 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1181 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u1189 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u1181) (v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1189 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1190) -> (let dtb_u_u1192 = (Base_dDiag.C_Check_ErrC (dtb_u_u1190)) in dtb_u_u1192)
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1194) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1195; B_dData_dPair.f_Pair_second = dtb_u_u1196 } -> (let dtb_u_u1197 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1196) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u1198 = (if ((B_dData_dList.v_length dtb_u_u1197) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1197))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1197) = 0) then (let dtb_u_u1200 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1196)) dtb_u_u1195) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1202) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1202))
  | Base_dDiag.C_Check_OkC (dtb_u_u1203) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1203)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1204))
  | Base_dDiag.C_Check_OkC (dtb_u_u1205) -> (let dtb_u_u1206 = (B_dData_dPair.v_secondOf dtb_u_u1203) in ((((((v_replCheckPartsAux (v_depStartOf dtb_u_u1205)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1205) dtb_u_u1206) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1200) else (let dtb_u_u1214 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u1216 = (match dtb_u_u1214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1218))
  | Base_dDiag.C_Check_OkC (dtb_u_u1219) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1219; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1216)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 475 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1220 : string) (dtb_u_u1221 : string) (dtb_u_u1222 : string) (dtb_u_u1223 : string) (dtb_u_u1224 : string) (dtb_u_u1231 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1232 : string) (dtb_u_u1233 : string) (dtb_u_u1234 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1242 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1220) dtb_u_u1221) dtb_u_u1222) dtb_u_u1223) dtb_u_u1224) dtb_u_u1231) dtb_u_u1232) dtb_u_u1233) dtb_u_u1234) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1239) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiag.C_Check_OkC (dtb_u_u1247) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1247)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244))))))

# 475 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1242 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiag.C_Check_OkC (dtb_u_u1247) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1247)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244)))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1250 : string) (dtb_u_u1251 : string) (dtb_u_u1252 : string) (dtb_u_u1259 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1260 : string) (dtb_u_u1261 : string) (dtb_u_u1262 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1263 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1268 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1271 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1248) dtb_u_u1249) dtb_u_u1250) dtb_u_u1251) dtb_u_u1252) dtb_u_u1259) dtb_u_u1260) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1268) in (let dtb_u_u1273 = (match dtb_u_u1271 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1275))
  | Base_dDiag.C_Check_OkC (dtb_u_u1276) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1276))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1276))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1277) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1277))
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1278; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1276) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1273))))))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1271 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1273 = (match dtb_u_u1271 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1275))
  | Base_dDiag.C_Check_OkC (dtb_u_u1276) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1276))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1276))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1277) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1277))
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1278; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1276) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1273)))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : string) (dtb_u_u1290 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1291 : string) (dtb_u_u1292 : string) (dtb_u_u1293 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1294 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1302 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1279) dtb_u_u1280) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1290) dtb_u_u1291) dtb_u_u1292) dtb_u_u1293) dtb_u_u1294) dtb_u_u1299) in (let dtb_u_u1304 = (match dtb_u_u1302 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1307))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1307))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1308))
  | Base_dDiag.C_Check_OkC (dtb_u_u1309) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1309; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1307) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1304))))))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1302 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1304 = (match dtb_u_u1302 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1307))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1307))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1308))
  | Base_dDiag.C_Check_OkC (dtb_u_u1309) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1309; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1307) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1304)))

# 549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1310 : string) (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1321 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1322 : string) (dtb_u_u1323 : string) (dtb_u_u1324 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1329 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1332 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1313) dtb_u_u1314) dtb_u_u1321) dtb_u_u1322) dtb_u_u1323) dtb_u_u1324) dtb_u_u1329) in (let dtb_u_u1334 = (match dtb_u_u1332 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1337)) (B_dData_dPair.v_secondOf dtb_u_u1337))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1334))))))

# 549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1332 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1334 = (match dtb_u_u1332 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1337)) (B_dData_dPair.v_secondOf dtb_u_u1337))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1334)))

# 559 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1338 : string) (dtb_u_u1339 : string) (dtb_u_u1340 : string) (dtb_u_u1341 : string) (dtb_u_u1342 : string) (dtb_u_u1349 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1350 : string) (dtb_u_u1351 : string) (dtb_u_u1352 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1357 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1360 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1338) dtb_u_u1339) dtb_u_u1340) dtb_u_u1341) dtb_u_u1342) dtb_u_u1349) dtb_u_u1350) dtb_u_u1351) dtb_u_u1352) dtb_u_u1357) in (let dtb_u_u1362 = (match dtb_u_u1360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1365)) (B_dData_dPair.v_secondOf dtb_u_u1365))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1362))))))

# 559 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1360 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1362 = (match dtb_u_u1360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1365)) (B_dData_dPair.v_secondOf dtb_u_u1365))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1362)))

# 1812 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ourNames))) ifaces)))

# 1598 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1372 : string) (dtb_u_u1373 : string) (dtb_u_u1374 : string) (dtb_u_u1379 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1380 : string) (dtb_u_u1381 : string) (dtb_u_u1382 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1383 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1384 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1385 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1379) in (let dtb_u_u1386 = ((B_dData_dList.v_append (v_modulesOfIfaces dtb_u_u1382)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) dtb_u_u1383))) in (let dtb_u_u1387 = ((B_dData_dList.v_append dtb_u_u1382) dtb_u_u1383) in (Obj.repr ((fun (dtb_u_u1392 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1395 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1372) dtb_u_u1379) dtb_u_u1380) dtb_u_u1381) dtb_u_u1386) dtb_u_u1392) in (let dtb_u_u1397 = (match dtb_u_u1395 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1399))
  | Base_dDiag.C_Check_OkC (dtb_u_u1400) -> (match ((v_filterProjectToImports dtb_u_u1385) dtb_u_u1400) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1401; B_dData_dPair.f_Pair_second = dtb_u_u1402 } -> (let dtb_u_u1403 = (((v_missingDepModules dtb_u_u1385) dtb_u_u1402) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1387)) in (let dtb_u_u1404 = (if ((B_dData_dList.v_length dtb_u_u1403) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1403) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1384 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1379)) ((v_preloadKeepOf dtb_u_u1387) dtb_u_u1402)) dtb_u_u1401) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1405) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1405))
  | Base_dDiag.C_Check_OkC (dtb_u_u1406) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1379) dtb_u_u1406) (((v_materializedDeps dtb_u_u1385) (B_dData_dPair.v_secondOf dtb_u_u1406)) dtb_u_u1382)) (((v_materializedOwn dtb_u_u1385) (B_dData_dPair.v_secondOf dtb_u_u1406)) dtb_u_u1383)) dtb_u_u1384) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1407) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1407))
  | Base_dDiag.C_Check_OkC (dtb_u_u1408) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1408 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1397)))))))))

# 1598 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1385 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1386 = ((B_dData_dList.v_append (v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1387 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1395 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1386) _u_ueffTok) in (let dtb_u_u1397 = (match dtb_u_u1395 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1399))
  | Base_dDiag.C_Check_OkC (dtb_u_u1400) -> (match ((v_filterProjectToImports dtb_u_u1385) dtb_u_u1400) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1401; B_dData_dPair.f_Pair_second = dtb_u_u1402 } -> (let dtb_u_u1403 = (((v_missingDepModules dtb_u_u1385) dtb_u_u1402) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1387)) in (let dtb_u_u1404 = (if ((B_dData_dList.v_length dtb_u_u1403) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1403) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1387) dtb_u_u1402)) dtb_u_u1401) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1405) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1405))
  | Base_dDiag.C_Check_OkC (dtb_u_u1406) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1406) (((v_materializedDeps dtb_u_u1385) (B_dData_dPair.v_secondOf dtb_u_u1406)) depIfaces)) (((v_materializedOwn dtb_u_u1385) (B_dData_dPair.v_secondOf dtb_u_u1406)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1407) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1407))
  | Base_dDiag.C_Check_OkC (dtb_u_u1408) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1408 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1397))))))

# 1819 "Vuna/Compiler/Driver/Dt.vuna"
let v_isPureTestKind = (fun (kind : string) -> (if (if (if (kind = "String") then true else (kind = "Int")) then true else (kind = "Nat")) then true else (kind = "Bool")))

# 1822 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1826 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__432) -> (Base_dDiag.C_Check_ErrC (dtb__432))
  | Base_dDiag.C_Check_OkC (dtb__433) -> (if (v_isPureTestKind (dtb__433).f_MainInfo_miKind) then (match (v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__434) -> (Base_dDiag.C_Check_ErrC (dtb__434))
  | Base_dDiag.C_Check_OkC (dtb__435) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__433).f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__435 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__433).f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1839 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1417 : string) (dtb_u_u1418 : string) (dtb_u_u1419 : string) (dtb_u_u1424 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1425 : string) -> (Obj.repr ((fun (dtb_u_u1430 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1433 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1417) dtb_u_u1418) dtb_u_u1419) dtb_u_u1424) dtb_u_u1425) dtb_u_u1430) in (let dtb_u_u1435 = (match dtb_u_u1433 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1437) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1437))
  | Base_dDiag.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1439 = (B_dData_dPair.v_secondOf dtb_u_u1438) in (let dtb_u_u1440 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1439)) (B_dData_dPair.v_firstOf dtb_u_u1439)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1440)) (fun (dtb_u_u1441 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1425) dtb_u_u1441)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1435))))))

# 1839 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1433 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1435 = (match dtb_u_u1433 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1437) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1437))
  | Base_dDiag.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1439 = (B_dData_dPair.v_secondOf dtb_u_u1438) in (let dtb_u_u1440 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1439)) (B_dData_dPair.v_firstOf dtb_u_u1439)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1440)) (fun (dtb_u_u1441 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1441)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1435)))

# 1880 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces = (fun (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1449 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1450 : string) (dtb_u_u1451 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1456 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1459 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1456) in (let dtb_u_u1467 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u1442) dtb_u_u1449) dtb_u_u1450) (v_modulesOfIfaces dtb_u_u1451)) dtb_u_u1456) in (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1468) -> (let dtb_u_u1470 = (Base_dDiag.C_Check_ErrC (dtb_u_u1468)) in dtb_u_u1470)
  | Base_dDiag.C_Check_OkC (dtb_u_u1472) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1449)) dtb_u_u1472) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1473; B_dData_dPair.f_Pair_second = dtb_u_u1474 } -> (let dtb_u_u1482 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1456) in (let dtb_u_u1484 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1449)) ((v_preloadKeepOf dtb_u_u1451) dtb_u_u1474)) dtb_u_u1473) in dtb_u_u1484))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1880 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1459 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1467 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) (v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1468) -> (let dtb_u_u1470 = (Base_dDiag.C_Check_ErrC (dtb_u_u1468)) in dtb_u_u1470)
  | Base_dDiag.C_Check_OkC (dtb_u_u1472) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1472) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1473; B_dData_dPair.f_Pair_second = dtb_u_u1474 } -> (let dtb_u_u1482 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1484 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1474)) dtb_u_u1473) in dtb_u_u1484))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1894 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces = (fun (dtb_u_u1486 : string) (dtb_u_u1487 : string) (dtb_u_u1488 : string) (dtb_u_u1493 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1494 : string B_dData_dList.t_List) (dtb_u_u1495 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1503 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1500) in (let dtb_u_u1511 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1486) dtb_u_u1493) dtb_u_u1494) (v_modulesOfIfaces dtb_u_u1495)) dtb_u_u1500) in (match dtb_u_u1511 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1512) -> (let dtb_u_u1514 = (Base_dDiag.C_Check_ErrC (dtb_u_u1512)) in dtb_u_u1514)
  | Base_dDiag.C_Check_OkC (dtb_u_u1516) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1493)) dtb_u_u1516) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1517; B_dData_dPair.f_Pair_second = dtb_u_u1518 } -> (let dtb_u_u1526 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1500) in (let dtb_u_u1528 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1493)) ((v_preloadKeepOf dtb_u_u1495) dtb_u_u1518)) dtb_u_u1517) in dtb_u_u1528))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1894 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1503 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1511 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) (v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1511 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1512) -> (let dtb_u_u1514 = (Base_dDiag.C_Check_ErrC (dtb_u_u1512)) in dtb_u_u1514)
  | Base_dDiag.C_Check_OkC (dtb_u_u1516) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1516) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1517; B_dData_dPair.f_Pair_second = dtb_u_u1518 } -> (let dtb_u_u1526 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1528 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1518)) dtb_u_u1517) in dtb_u_u1528))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1921 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental = (fun (dtb_u_u1530 : string) (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1537 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1538 : string B_dData_dList.t_List) (dtb_u_u1539 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1540 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1541 = ((B_dData_dList.v_append (v_modulesOfIfaces dtb_u_u1539)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) dtb_u_u1540))) in (let dtb_u_u1542 = ((B_dData_dList.v_append dtb_u_u1539) dtb_u_u1540) in (Obj.repr ((fun (dtb_u_u1547 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1550 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1547) in (let dtb_u_u1558 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1530) dtb_u_u1537) dtb_u_u1538) dtb_u_u1541) dtb_u_u1547) in (match dtb_u_u1558 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiag.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiag.C_Check_OkC (dtb_u_u1563) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1537)) dtb_u_u1563) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1564; B_dData_dPair.f_Pair_second = dtb_u_u1565 } -> (let dtb_u_u1573 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1547) in (let dtb_u_u1575 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1537)) ((v_preloadKeepOf dtb_u_u1542) dtb_u_u1565)) dtb_u_u1564) in dtb_u_u1575))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1921 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1541 = ((B_dData_dList.v_append (v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1542 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1550 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1558 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) dtb_u_u1541) _u_ueffTok) in (match dtb_u_u1558 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiag.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiag.C_Check_OkC (dtb_u_u1563) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1563) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1564; B_dData_dPair.f_Pair_second = dtb_u_u1565 } -> (let dtb_u_u1573 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1575 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1542) dtb_u_u1565)) dtb_u_u1564) in dtb_u_u1575))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1986 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1577 : string) (dtb_u_u1578 : string) (dtb_u_u1579 : string) (dtb_u_u1580 : string) (dtb_u_u1586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1587 : string) (dtb_u_u1588 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1589 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1590 : bool) (dtb_u_u1591 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1592 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1586) in (let dtb_u_u1593 = (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf dtb_u_u1588)) in (let dtb_u_u1594 = ((B_dData_dList.v_filter (fun (dtb_u_u1622 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1622) = dtb_u_u1592))) dtb_u_u1593) in (let dtb_u_u1595 = ((B_dData_dList.v_filter (fun (dtb_u_u1621 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1621) <> dtb_u_u1592))) dtb_u_u1593) in (let dtb_u_u1596 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1594)) (B_dData_dPair.v_firstOf dtb_u_u1588)) in (let dtb_u_u1597 = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1595) in (let dtb_u_u1598 = (v_depStartOf dtb_u_u1589) in (match ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf dtb_u_u1598)) (B_dData_dPair.v_secondOf dtb_u_u1598)) dtb_u_u1597) dtb_u_u1596) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1599) -> (let dtb_u_u1601 = (Base_dDiag.C_Check_ErrC (dtb_u_u1599)) in (Obj.repr ((fun (dtb_u_u1602 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1601))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1603) -> (let dtb_u_u1604 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1589)) (Elab_dTypes.v_dtProgDatas dtb_u_u1603)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1589)) (Elab_dTypes.v_dtProgDefs dtb_u_u1603)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1603).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1603).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1603) } in (let dtb_u_u1605 = ((B_dData_dList.v_map (fun (dtb_u_u1620 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1620); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1620) })) dtb_u_u1593) in (let dtb_u_u1606 = { f_CheckedPackage_checkedProgram = dtb_u_u1603; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1588); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1588); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1589); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1603) } in (Obj.repr ((fun (dtb_u_u1611 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1614 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1577) dtb_u_u1578) dtb_u_u1579) dtb_u_u1580) dtb_u_u1586) dtb_u_u1605) (B_dData_dPair.v_firstOf dtb_u_u1588)) dtb_u_u1604) dtb_u_u1590) dtb_u_u1591) dtb_u_u1611) in (let dtb_u_u1616 = (match dtb_u_u1614 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1618) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1618))
  | Base_dDiag.C_Check_OkC (dtb_u_u1619) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1619; B_dData_dPair.f_Pair_second = dtb_u_u1606 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1616))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1986 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1592 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1593 = (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1594 = ((B_dData_dList.v_filter (fun (dtb_u_u1622 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1622) = dtb_u_u1592))) dtb_u_u1593) in (let dtb_u_u1595 = ((B_dData_dList.v_filter (fun (dtb_u_u1621 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1621) <> dtb_u_u1592))) dtb_u_u1593) in (let dtb_u_u1596 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1594)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1597 = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1595) in (let dtb_u_u1598 = (v_depStartOf deps) in (match ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf dtb_u_u1598)) (B_dData_dPair.v_secondOf dtb_u_u1598)) dtb_u_u1597) dtb_u_u1596) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1599) -> (let dtb_u_u1601 = (Base_dDiag.C_Check_ErrC (dtb_u_u1599)) in dtb_u_u1601)
  | Base_dDiag.C_Check_OkC (dtb_u_u1603) -> (let dtb_u_u1604 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1603)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1603)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1603); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1603).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1603).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1603) } in (let dtb_u_u1605 = ((B_dData_dList.v_map (fun (dtb_u_u1620 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1620); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1620) })) dtb_u_u1593) in (let dtb_u_u1606 = { f_CheckedPackage_checkedProgram = dtb_u_u1603; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1603) } in (let dtb_u_u1614 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1605) (B_dData_dPair.v_firstOf parts)) dtb_u_u1604) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1616 = (match dtb_u_u1614 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1618) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1618))
  | Base_dDiag.C_Check_OkC (dtb_u_u1619) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1619; B_dData_dPair.f_Pair_second = dtb_u_u1606 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1616)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1967 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1632 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1633 : string) (dtb_u_u1634 : bool) (dtb_u_u1635 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1640 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1643 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1640) in (let dtb_u_u1651 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u1623) dtb_u_u1625) dtb_u_u1626) dtb_u_u1632) dtb_u_u1633) dtb_u_u1635) dtb_u_u1640) in (let dtb_u_u1657 = Obj.obj ((match dtb_u_u1651 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1659) -> (Obj.magic (let dtb_u_u1661 = (Base_dDiag.C_Check_ErrC (dtb_u_u1659)) in (Obj.repr ((fun (dtb_u_u1662 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1661)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1663) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1632)) (B_dData_dPair.v_secondOf dtb_u_u1663)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1635))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1664) -> (Obj.magic (let dtb_u_u1666 = (Base_dDiag.C_Check_ErrC (dtb_u_u1664)) in (Obj.repr ((fun (dtb_u_u1667 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1666)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1668) -> ((((((((((v_dtSplitPartsOursWith dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1626) dtb_u_u1632) dtb_u_u1633) (B_dData_dPair.v_secondOf dtb_u_u1663)) dtb_u_u1668) dtb_u_u1634) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1669 = (dtb_u_u1657 dtb_u_u1640) in (let dtb_u_u1677 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1640) in (let dtb_u_u1679 = dtb_u_u1669 in dtb_u_u1679))))))))))

# 1967 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1643 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1651 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u1657 = Obj.obj ((match dtb_u_u1651 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1659) -> (Obj.magic (let dtb_u_u1661 = (Base_dDiag.C_Check_ErrC (dtb_u_u1659)) in (Obj.repr ((fun (dtb_u_u1662 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1661)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1663) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1663)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1664) -> (Obj.magic (let dtb_u_u1666 = (Base_dDiag.C_Check_ErrC (dtb_u_u1664)) in (Obj.repr ((fun (dtb_u_u1667 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1666)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1668) -> ((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1663)) dtb_u_u1668) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1669 = (dtb_u_u1657 _u_ueffTok) in (let dtb_u_u1677 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1679 = dtb_u_u1669 in dtb_u_u1679)))))))

# 1982 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOurs = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (printResult : bool) -> ((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) parts) deps) printResult) B_dData_dList.C_List_Nil))

# 1982 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOurs_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (printResult : bool) _u_ueffTok -> ((Obj.magic ((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) parts) deps) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 2030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1695 : string) (dtb_u_u1696 : string) (dtb_u_u1697 : string) (dtb_u_u1698 : string) (dtb_u_u1704 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1705 : string) (dtb_u_u1706 : bool) -> (Obj.repr ((fun (dtb_u_u1711 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1714 = ((((((v_dtLoadParts_u_udirect dtb_u_u1695) dtb_u_u1697) dtb_u_u1698) dtb_u_u1704) dtb_u_u1705) dtb_u_u1711) in (match dtb_u_u1714 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1715) -> (let dtb_u_u1717 = (Base_dDiag.C_Check_ErrC (dtb_u_u1715)) in dtb_u_u1717)
  | Base_dDiag.C_Check_OkC (dtb_u_u1719) -> (let dtb_u_u1720 = (B_dData_dPair.v_secondOf dtb_u_u1719) in (let dtb_u_u1721 = (B_dData_dPair.v_firstOf dtb_u_u1719) in (let dtb_u_u1722 = (v_topoModules (B_dData_dPair.v_secondOf dtb_u_u1720)) in (let dtb_u_u1723 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1722)) (B_dData_dPair.v_firstOf dtb_u_u1720)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1723) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1724) -> (let dtb_u_u1726 = (Base_dDiag.C_Check_ErrC (dtb_u_u1724)) in dtb_u_u1726)
  | Base_dDiag.C_Check_OkC (dtb_u_u1728) -> (let dtb_u_u1737 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1695) dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1704) ((B_dData_dList.v_map (fun (dtb_u_u1736 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1736); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1736) })) dtb_u_u1722)) (B_dData_dPair.v_firstOf dtb_u_u1720)) dtb_u_u1728) dtb_u_u1706) B_dData_dList.C_List_Nil) dtb_u_u1711) in (let dtb_u_u1739 = (match dtb_u_u1737 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1741) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1741))
  | Base_dDiag.C_Check_OkC (dtb_u_u1742) -> (let dtb_u_u1743 = ((B_dData_dList.v_append dtb_u_u1721) (Elab_dTypes.v_dtProgWarnings dtb_u_u1728)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1742; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1728; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1720); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1720); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1743 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1739))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 2030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1714 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (match dtb_u_u1714 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1715) -> (let dtb_u_u1717 = (Base_dDiag.C_Check_ErrC (dtb_u_u1715)) in dtb_u_u1717)
  | Base_dDiag.C_Check_OkC (dtb_u_u1719) -> (let dtb_u_u1720 = (B_dData_dPair.v_secondOf dtb_u_u1719) in (let dtb_u_u1721 = (B_dData_dPair.v_firstOf dtb_u_u1719) in (let dtb_u_u1722 = (v_topoModules (B_dData_dPair.v_secondOf dtb_u_u1720)) in (let dtb_u_u1723 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1722)) (B_dData_dPair.v_firstOf dtb_u_u1720)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1723) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1724) -> (let dtb_u_u1726 = (Base_dDiag.C_Check_ErrC (dtb_u_u1724)) in dtb_u_u1726)
  | Base_dDiag.C_Check_OkC (dtb_u_u1728) -> (let dtb_u_u1737 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((B_dData_dList.v_map (fun (dtb_u_u1736 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1736); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1736) })) dtb_u_u1722)) (B_dData_dPair.v_firstOf dtb_u_u1720)) dtb_u_u1728) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1739 = (match dtb_u_u1737 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1741) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1741))
  | Base_dDiag.C_Check_OkC (dtb_u_u1742) -> (let dtb_u_u1743 = ((B_dData_dList.v_append dtb_u_u1721) (Elab_dTypes.v_dtProgWarnings dtb_u_u1728)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1742; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1728; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1720); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1720); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1743 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1739))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 2082 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeTermGlobals = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__498) -> (Core_dTerm.v_termGlobalNames dtb__498)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2078 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtDefGlobalNames = (fun (d : Elab_dTypes.t_DtDef) -> ((B_dData_dList.v_append (v_maybeTermGlobals (Elab_dTypes.v_dtDefBody d))) (Core_dTerm.v_termGlobalNames (Elab_dTypes.v_dtDefType d))))

# 2091 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_warnUnusedDefsTbl = (fun (mc0 : (string) -> bool) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__499, dtb__500) -> (let name = (Elab_dTypes.v_dtDefName dtb__499) in (let skip = (if (if (if (mc0 name) then true else ((Base_dSource.v_lastSeg name) = "main")) then true else ((B_dData_dString.v_startsWith "_") name)) then true else ((B_dData_dString.v_startsWith "$") name)) in (if skip then (((v_warnUnusedDefsTbl mc0) dtb__500) mc2) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) mc2) then (((v_warnUnusedDefsTbl mc0) dtb__500) mc2) else (match (Elab_dTypes.v_dtDefSpan dtb__499) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__501) -> (B_dData_dList.C_List__x58__x58_ (((((Base_dDiagnostics_dWarning.v_warnDiagAtMod (fun (x : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = (String.concat "" ["remove unused definition `"; name; "`"]); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiag.f_DiagEdit_editSpan = dtb__501; Base_dDiag.f_DiagEdit_editNewText = "" }, B_dData_dList.C_List_Nil)) }) x))) dtb__501) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedDefinition (name))) (B_dData_dVec.C_Vec__x58__x58_ (name, B_dData_dVec.C_Vec_Nil))), (((v_warnUnusedDefsTbl mc0) dtb__500) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_warnUnusedDefsTbl mc0) dtb__500) mc2)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2070 "Vuna/Compiler/Driver/Dt.vuna"
let v_warnUnusedDefsKeeping = (fun (keep : (string) -> bool) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let used = ((B_dData_dList.v_concatMap v_dtDefGlobalNames) defs) in (((v_warnUnusedDefsTbl keep) defs) (B_dContainer_dHashMap.v_ofNames used))))

# 2065 "Vuna/Compiler/Driver/Dt.vuna"
let v_warnUnusedDefsIn = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_warnUnusedDefsKeeping (fun (_u : string) -> false)) defs))

# 1457 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__502) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__502))) (v_warnUnusedDefsIn mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1441 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermAux) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((v_incrementalUnusedWarns unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 1357 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__503) -> (Base_dDiag.C_Check_OkC (dtb__503))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1567 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1782 : string) (dtb_u_u1783 : string) (dtb_u_u1784 : string) (dtb_u_u1785 : string) (dtb_u_u1786 : string) (dtb_u_u1793 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1794 : string) (dtb_u_u1795 : string) (dtb_u_u1796 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1797 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1798 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1799 : bool) (dtb_u_u1800 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1801 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1793) in (let dtb_u_u1802 = ((B_dData_dList.v_append (v_modulesOfIfaces dtb_u_u1796)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) dtb_u_u1797))) in (let dtb_u_u1803 = ((B_dData_dList.v_append dtb_u_u1796) dtb_u_u1797) in (Obj.repr ((fun (dtb_u_u1808 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1811 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1782) dtb_u_u1793) dtb_u_u1794) dtb_u_u1795) dtb_u_u1802) dtb_u_u1808) in (let dtb_u_u1813 = (match dtb_u_u1811 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1815) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1815))
  | Base_dDiag.C_Check_OkC (dtb_u_u1816) -> (match ((v_filterProjectToImports dtb_u_u1801) dtb_u_u1816) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1817; B_dData_dPair.f_Pair_second = dtb_u_u1818 } -> (let dtb_u_u1819 = (((v_missingDepModules dtb_u_u1801) dtb_u_u1818) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1803)) in (let dtb_u_u1820 = (if ((B_dData_dList.v_length dtb_u_u1819) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1819))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1819) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1798 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1793)) ((v_preloadKeepOf dtb_u_u1803) dtb_u_u1818)) dtb_u_u1817) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1821) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1821))
  | Base_dDiag.C_Check_OkC (dtb_u_u1822) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1793) dtb_u_u1822) (((v_materializedDeps dtb_u_u1801) (B_dData_dPair.v_secondOf dtb_u_u1822)) dtb_u_u1796)) (((v_materializedOwn dtb_u_u1801) (B_dData_dPair.v_secondOf dtb_u_u1822)) dtb_u_u1797)) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1823) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1823))
  | Base_dDiag.C_Check_OkC (dtb_u_u1824) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1824 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1813)))))))))

# 1567 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1801 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1802 = ((B_dData_dList.v_append (v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1803 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1811 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1802) _u_ueffTok) in (let dtb_u_u1813 = (match dtb_u_u1811 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1815) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1815))
  | Base_dDiag.C_Check_OkC (dtb_u_u1816) -> (match ((v_filterProjectToImports dtb_u_u1801) dtb_u_u1816) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1817; B_dData_dPair.f_Pair_second = dtb_u_u1818 } -> (let dtb_u_u1819 = (((v_missingDepModules dtb_u_u1801) dtb_u_u1818) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1803)) in (let dtb_u_u1820 = (if ((B_dData_dList.v_length dtb_u_u1819) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1819))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1819) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1803) dtb_u_u1818)) dtb_u_u1817) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1821) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1821))
  | Base_dDiag.C_Check_OkC (dtb_u_u1822) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1822) (((v_materializedDeps dtb_u_u1801) (B_dData_dPair.v_secondOf dtb_u_u1822)) depIfaces)) (((v_materializedOwn dtb_u_u1801) (B_dData_dPair.v_secondOf dtb_u_u1822)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1823) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1823))
  | Base_dDiag.C_Check_OkC (dtb_u_u1824) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1824 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1813))))))

# 1556 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1556 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1563 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1563 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1630 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1860 : string) (dtb_u_u1861 : string) (dtb_u_u1862 : string) (dtb_u_u1863 : string) (dtb_u_u1864 : string) (dtb_u_u1871 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1872 : string) (dtb_u_u1873 : string) (dtb_u_u1874 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1875 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1880 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1883 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1860) dtb_u_u1861) dtb_u_u1862) dtb_u_u1863) dtb_u_u1864) dtb_u_u1871) dtb_u_u1872) dtb_u_u1873) dtb_u_u1874) B_dData_dList.C_List_Nil) dtb_u_u1875) true) dtb_u_u1880) in (let dtb_u_u1885 = (match dtb_u_u1883 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1887) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1887))
  | Base_dDiag.C_Check_OkC (dtb_u_u1888) -> (match (B_dData_dPair.v_secondOf dtb_u_u1888) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1889; B_dData_dPair.f_Pair_second = dtb_u_u1890 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1890) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1891) -> (match (v_evalDtMain (dtb_u_u1891).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1892) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1892))
  | Base_dDiag.C_Check_OkC (dtb_u_u1893) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1888); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1893; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1890) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1888); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1890) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1885))))))

# 1630 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1883 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1885 = (match dtb_u_u1883 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1887) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1887))
  | Base_dDiag.C_Check_OkC (dtb_u_u1888) -> (match (B_dData_dPair.v_secondOf dtb_u_u1888) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1889; B_dData_dPair.f_Pair_second = dtb_u_u1890 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1890) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1891) -> (match (v_evalDtMain (dtb_u_u1891).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1892) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1892))
  | Base_dDiag.C_Check_OkC (dtb_u_u1893) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1888); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1893; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1890) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1888); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1890) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1885)))

# 1729 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1894 : string) (dtb_u_u1895 : string) (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1907 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1908 : string) (dtb_u_u1909 : bool) (dtb_u_u1910 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1911 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1916 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1919 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1894) dtb_u_u1896) dtb_u_u1897) dtb_u_u1907) dtb_u_u1908) dtb_u_u1910) dtb_u_u1911) dtb_u_u1916) in (match dtb_u_u1919 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1920) -> (let dtb_u_u1922 = (Base_dDiag.C_Check_ErrC (dtb_u_u1920)) in dtb_u_u1922)
  | Base_dDiag.C_Check_OkC (dtb_u_u1924) -> (let dtb_u_u1925 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1907) in (let dtb_u_u1926 = (B_dData_dPair.v_secondOf dtb_u_u1924) in (let dtb_u_u1927 = (((v_materializedOwn dtb_u_u1925) dtb_u_u1926) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1911)) in (let dtb_u_u1928 = (((v_materializedDeps dtb_u_u1925) dtb_u_u1926) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1910)) in (match ((((v_dtIncrementalChecked dtb_u_u1907) dtb_u_u1924) dtb_u_u1928) dtb_u_u1927) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1929) -> (let dtb_u_u1931 = (Base_dDiag.C_Check_ErrC (dtb_u_u1929)) in dtb_u_u1931)
  | Base_dDiag.C_Check_OkC (dtb_u_u1933) -> ((Obj.magic ((((((((((v_dtGenerateIncremental dtb_u_u1894) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1907) dtb_u_u1908) dtb_u_u1926) dtb_u_u1933) dtb_u_u1909) B_dData_dList.C_List_Nil)) dtb_u_u1916)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1729 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1919 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1919 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1920) -> (let dtb_u_u1922 = (Base_dDiag.C_Check_ErrC (dtb_u_u1920)) in dtb_u_u1922)
  | Base_dDiag.C_Check_OkC (dtb_u_u1924) -> (let dtb_u_u1925 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1926 = (B_dData_dPair.v_secondOf dtb_u_u1924) in (let dtb_u_u1927 = (((v_materializedOwn dtb_u_u1925) dtb_u_u1926) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1928 = (((v_materializedDeps dtb_u_u1925) dtb_u_u1926) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1924) dtb_u_u1928) dtb_u_u1927) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1929) -> (let dtb_u_u1931 = (Base_dDiag.C_Check_ErrC (dtb_u_u1929)) in dtb_u_u1931)
  | Base_dDiag.C_Check_OkC (dtb_u_u1933) -> ((Obj.magic ((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1926) dtb_u_u1933) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1859 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1934 : string) (dtb_u_u1935 : string) (dtb_u_u1936 : string) (dtb_u_u1941 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1942 : string) (dtb_u_u1943 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1944 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1943 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1945) -> (let dtb_u_u1946 = (v_maybeIfaces dtb_u_u1944) in (Obj.repr ((fun (dtb_u_u1951 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1954 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1934) dtb_u_u1935) dtb_u_u1936) dtb_u_u1941) dtb_u_u1942) dtb_u_u1945) dtb_u_u1946) dtb_u_u1951) in (let dtb_u_u1956 = (match dtb_u_u1954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1958))
  | Base_dDiag.C_Check_OkC (dtb_u_u1959) -> (let dtb_u_u1960 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1941) in (let dtb_u_u1961 = (((v_materializedDeps dtb_u_u1960) (B_dData_dPair.v_secondOf dtb_u_u1959)) dtb_u_u1945) in (let dtb_u_u1962 = (((v_materializedOwn dtb_u_u1960) (B_dData_dPair.v_secondOf dtb_u_u1959)) dtb_u_u1946) in (let dtb_u_u1963 = (((((((v_dtIncrementalCheckedCore dtb_u_u1941) dtb_u_u1959) dtb_u_u1961) dtb_u_u1962) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1963 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1964) -> (match dtb_u_u1964 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1965; B_dData_dPair.f_Pair_second = dtb_u_u1966 } -> (match dtb_u_u1966 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1967; B_dData_dPair.f_Pair_second = dtb_u_u1968 } -> (match dtb_u_u1967 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1969) -> ((v_testEntryOutcome dtb_u_u1942) (dtb_u_u1969).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1970) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1970))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1956))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1934) dtb_u_u1935) dtb_u_u1936) dtb_u_u1941) dtb_u_u1942)
  | _ -> failwith "DT: impossible branch"
))

# 1859 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1945) -> (let dtb_u_u1946 = (v_maybeIfaces mc3) in (let dtb_u_u1954 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u1945) dtb_u_u1946) _u_ueffTok) in (let dtb_u_u1956 = (match dtb_u_u1954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1958))
  | Base_dDiag.C_Check_OkC (dtb_u_u1959) -> (let dtb_u_u1960 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1961 = (((v_materializedDeps dtb_u_u1960) (B_dData_dPair.v_secondOf dtb_u_u1959)) dtb_u_u1945) in (let dtb_u_u1962 = (((v_materializedOwn dtb_u_u1960) (B_dData_dPair.v_secondOf dtb_u_u1959)) dtb_u_u1946) in (let dtb_u_u1963 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1959) dtb_u_u1961) dtb_u_u1962) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1963 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1964) -> (match dtb_u_u1964 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1965; B_dData_dPair.f_Pair_second = dtb_u_u1966 } -> (match dtb_u_u1966 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1967; B_dData_dPair.f_Pair_second = dtb_u_u1968 } -> (match dtb_u_u1967 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1969) -> ((v_testEntryOutcome mc1) (dtb_u_u1969).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1970) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1970))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1956)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2110 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownModuleNamesOf = (fun (pkg : string) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) mods)))

# 2114 "Vuna/Compiler/Driver/Dt.vuna"
let v_packageDefsOf = (fun (pkg : string) (mods : Loader_dModules.t_Module B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let own = (B_dData_dList.C_List__x58__x58_ ("", ((v_ownModuleNamesOf pkg) mods))) in ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtDef) -> ((B_dData_dList.v_memName (Base_dSource.v_prefixOfName (Elab_dTypes.v_dtDefName d))) own))) defs)))

# 2127 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findRootByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__541, dtb__542) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__541) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__541)) else ((v_findRootByName mc0) dtb__542))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2121 "Vuna/Compiler/Driver/Dt.vuna"
let v_pkgExportedModulesOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match ((v_findRootByName (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (dtb__543).Frontend_dPackages_dPkg.f_Root_rootExports
  | _ -> failwith "DT: impossible branch"
))

# 2143 "Vuna/Compiler/Driver/Dt.vuna"
let v_exportTargetName = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 2133 "Vuna/Compiler/Driver/Dt.vuna"
let v_pkgExportedNamesOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> (let publicMods = (match (v_pkgExportedModulesOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> dtb__544
  | _ -> failwith "DT: impossible branch"
) in (let entries = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleExportsOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) publicMods))) mods)) in ((B_dData_dList.v_map v_exportTargetName) entries))))

# 2147 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) ((f (checked).f_CheckedPackage_checkedModules) (Elab_dTypes.v_dtProgDefs (checked).f_CheckedPackage_checkedProgram))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } })))

# 2154 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair f) p))))))

# 2158 "Vuna/Compiler/Driver/Dt.vuna"
let v_unusedWarnsForPackage = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dModules.t_Module B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (v_warnUnusedDefsIn (((v_packageDefsOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) mods) defs)))

# 1661 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts = (fun (dtb_u_u2002 : string) (dtb_u_u2003 : string) (dtb_u_u2004 : string) (dtb_u_u2009 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2010 : string) (dtb_u_u2011 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2012 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2017 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2020 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u2002) dtb_u_u2003) dtb_u_u2004) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2012) dtb_u_u2017) in (let dtb_u_u2022 = (match dtb_u_u2020 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2024) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2024))
  | Base_dDiag.C_Check_OkC (dtb_u_u2025) -> (match ((((v_dtIncrementalChecked dtb_u_u2009) dtb_u_u2025) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2009)) (B_dData_dPair.v_secondOf dtb_u_u2025)) dtb_u_u2011)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2009)) (B_dData_dPair.v_secondOf dtb_u_u2025)) dtb_u_u2012)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2026) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2026))
  | Base_dDiag.C_Check_OkC (dtb_u_u2027) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForPackage dtb_u_u2009)) { B_dData_dPair.f_Pair_first = (dtb_u_u2027).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u2027 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2022))))))

# 1661 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2020 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u2022 = (match dtb_u_u2020 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2024) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2024))
  | Base_dDiag.C_Check_OkC (dtb_u_u2025) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u2025) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2025)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2025)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2026) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2026))
  | Base_dDiag.C_Check_OkC (dtb_u_u2027) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForPackage ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u2027).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u2027 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2022)))

# 2164 "Vuna/Compiler/Driver/Dt.vuna"
let v_unusedWarnsForLibrary = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dModules.t_Module B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let own = (((v_packageDefsOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) mods) defs) in (let pub = ((v_pkgExportedNamesOf ctx) mods) in ((v_warnUnusedDefsKeeping (fun (n : string) -> ((B_dData_dList.v_memName n) pub))) own))))

# 1938 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts = (fun (dtb_u_u2034 : string) (dtb_u_u2035 : string) (dtb_u_u2036 : string) (dtb_u_u2041 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2042 : string B_dData_dList.t_List) (dtb_u_u2043 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2044 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2049 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2052 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect dtb_u_u2034) dtb_u_u2035) dtb_u_u2036) dtb_u_u2041) dtb_u_u2042) dtb_u_u2043) dtb_u_u2044) dtb_u_u2049) in (let dtb_u_u2054 = (match dtb_u_u2052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2056))
  | Base_dDiag.C_Check_OkC (dtb_u_u2057) -> (match ((((v_dtIncrementalChecked dtb_u_u2041) dtb_u_u2057) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2041)) (B_dData_dPair.v_secondOf dtb_u_u2057)) dtb_u_u2043)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2041)) (B_dData_dPair.v_secondOf dtb_u_u2057)) dtb_u_u2044)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2058))
  | Base_dDiag.C_Check_OkC (dtb_u_u2059) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForLibrary dtb_u_u2041)) { B_dData_dPair.f_Pair_first = (dtb_u_u2059).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u2059 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2054))))))

# 1938 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2052 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) names) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u2054 = (match dtb_u_u2052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2056))
  | Base_dDiag.C_Check_OkC (dtb_u_u2057) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u2057) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2057)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2057)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2058))
  | Base_dDiag.C_Check_OkC (dtb_u_u2059) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForLibrary ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u2059).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u2059 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2054)))

# 2175 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u2060 : string) (dtb_u_u2061 : string) (dtb_u_u2062 : string) (dtb_u_u2067 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2068 : string) -> (Obj.repr ((fun (dtb_u_u2073 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2076 = ((((((v_dtLoad_u_udirect dtb_u_u2060) dtb_u_u2061) dtb_u_u2062) dtb_u_u2067) dtb_u_u2068) dtb_u_u2073) in (let dtb_u_u2078 = (match dtb_u_u2076 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2080) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2080))
  | Base_dDiag.C_Check_OkC (dtb_u_u2081) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u2081))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2078))))))

# 2175 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2076 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u2078 = (match dtb_u_u2076 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2080) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2080))
  | Base_dDiag.C_Check_OkC (dtb_u_u2081) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u2081))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2078)))

# 2186 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u2082 : string) (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2089 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2090 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2095 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2098 = ((((((v_dtLoadModulesParts_u_udirect dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2089) dtb_u_u2090) dtb_u_u2095) in (let dtb_u_u2100 = (match dtb_u_u2098 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2102) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2102))
  | Base_dDiag.C_Check_OkC (dtb_u_u2103) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u2103)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2100))))))

# 2186 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2098 = ((((((v_dtLoadModulesParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u2100 = (match dtb_u_u2098 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2102) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2102))
  | Base_dDiag.C_Check_OkC (dtb_u_u2103) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u2103)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2100)))

# 2198 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerProgramOf datas) defs) globals)))) (fun (programIr : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Vuna_dIr_dModel.v_irProgSharedOf programIr)) (Vuna_dIr_dModel.v_irProgUnitOf programIr))))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))

# 142 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__565) -> (Base_dDiag.C_Check_ErrC (dtb__565))
  | Base_dDiag.C_Check_OkC (dtb__566) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__566)) (Elab_dTypes.v_dtProgDefs dtb__566)) (Elab_dTypes.v_dtProgGlobals dtb__566)) with
  | Base_dDiag.C_Check_ErrC (dtb__567) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__567)))
  | Base_dDiag.C_Check_OkC (dtb__568) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__566)) (v_warnUnusedDefsIn (Elab_dTypes.v_dtProgDefs dtb__566)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 132 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckDecls = (fun (dtb_u_u2124 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2129 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2130 = Obj.obj (dtb_u_u2124) in (let dtb_u_u2132 = (dtb_u_u2130 dtb_u_u2129) in (let dtb_u_u2134 = (match dtb_u_u2132 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2136) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2136))
  | Base_dDiag.C_Check_OkC (dtb_u_u2137) -> ((v_checkDeclsWithWarns (B_dData_dPair.v_secondOf dtb_u_u2137)) (B_dData_dPair.v_firstOf dtb_u_u2137))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2134)))))))

# 132 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckDecls_u_udirect = (fun (loaded : (Frontend_dAst.t_Decl B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2130 = Obj.obj (loaded) in (let dtb_u_u2132 = (dtb_u_u2130 _u_ueffTok) in (let dtb_u_u2134 = (match dtb_u_u2132 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2136) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2136))
  | Base_dDiag.C_Check_OkC (dtb_u_u2137) -> ((v_checkDeclsWithWarns (B_dData_dPair.v_secondOf dtb_u_u2137)) (B_dData_dPair.v_firstOf dtb_u_u2137))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2134))))

# 174 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u2139 : string) (dtb_u_u2140 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2146 = Obj.obj (dtb_u_u2140) in (let dtb_u_u2148 = (dtb_u_u2146 dtb_u_u2145) in (let dtb_u_u2150 = (match dtb_u_u2148 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2152) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2152))
  | Base_dDiag.C_Check_OkC (dtb_u_u2153) -> (let dtb_u_u2154 = (B_dData_dPair.v_secondOf dtb_u_u2153) in (let dtb_u_u2155 = (B_dData_dPair.v_firstOf dtb_u_u2153) in (let dtb_u_u2156 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u2154)) (B_dData_dPair.v_firstOf dtb_u_u2154)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u2157 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u2158 : int) -> dtb_u_u2156))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2159) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2159))
  | Base_dDiag.C_Check_OkC (dtb_u_u2160) -> (let dtb_u_u2161 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u2162 = ((B_dData_dList.v_append dtb_u_u2155) (Elab_dTypes.v_dtProgWarnings dtb_u_u2160)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u2163 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u2160)) (Elab_dTypes.v_dtProgDefs dtb_u_u2160)) (Elab_dTypes.v_dtProgGlobals dtb_u_u2160)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2164) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u2164)))
  | Base_dDiag.C_Check_OkC (dtb_u_u2165) -> (let dtb_u_u2166 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2162; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u2160; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u2154); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u2154); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u2162 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2150)))))))

# 174 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (pkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2146 = Obj.obj (loaded) in (let dtb_u_u2148 = (dtb_u_u2146 _u_ueffTok) in (let dtb_u_u2150 = (match dtb_u_u2148 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2152) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2152))
  | Base_dDiag.C_Check_OkC (dtb_u_u2153) -> (let dtb_u_u2154 = (B_dData_dPair.v_secondOf dtb_u_u2153) in (let dtb_u_u2155 = (B_dData_dPair.v_firstOf dtb_u_u2153) in (let dtb_u_u2156 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u2154)) (B_dData_dPair.v_firstOf dtb_u_u2154)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u2157 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u2158 : int) -> dtb_u_u2156))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2159) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2159))
  | Base_dDiag.C_Check_OkC (dtb_u_u2160) -> (let dtb_u_u2161 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u2162 = ((B_dData_dList.v_append dtb_u_u2155) (Elab_dTypes.v_dtProgWarnings dtb_u_u2160)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u2163 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u2160)) (Elab_dTypes.v_dtProgDefs dtb_u_u2160)) (Elab_dTypes.v_dtProgGlobals dtb_u_u2160)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2164) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u2164)))
  | Base_dDiag.C_Check_OkC (dtb_u_u2165) -> (let dtb_u_u2166 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2162; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u2160; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u2154); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u2154); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u2162 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2150))))

# 164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry)))

# 164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))

# 168 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts = (fun (dtb_u_u2176 : string) (dtb_u_u2177 : string) (dtb_u_u2178 : string) (dtb_u_u2183 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2184 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2189 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2192 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2183)) (((((v_dtLoadModulesParts dtb_u_u2176) dtb_u_u2177) dtb_u_u2178) dtb_u_u2183) dtb_u_u2184)) dtb_u_u2189) in (let dtb_u_u2194 = ((v_addUnusedWarns (v_unusedWarnsForLibrary dtb_u_u2183)) dtb_u_u2192) in dtb_u_u2194))))))

# 168 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2192 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadModulesParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok) in (let dtb_u_u2194 = ((v_addUnusedWarns (v_unusedWarnsForLibrary ctx)) dtb_u_u2192) in dtb_u_u2194)))

# 250 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u2196 : string) (dtb_u_u2197 : string) (dtb_u_u2198 : string) (dtb_u_u2203 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2204 : string) -> (Obj.repr ((fun (dtb_u_u2209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2212 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u2196) dtb_u_u2197) dtb_u_u2198) dtb_u_u2203) dtb_u_u2204) dtb_u_u2209) in (let dtb_u_u2214 = (match dtb_u_u2212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2216) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2216))
  | Base_dDiag.C_Check_OkC (dtb_u_u2217) -> (let dtb_u_u2218 = (B_dData_dPair.v_secondOf dtb_u_u2217) in (let dtb_u_u2219 = (B_dData_dPair.v_secondOf dtb_u_u2218) in (let dtb_u_u2220 = ((v_sealOpaqueDecls dtb_u_u2219) (B_dData_dPair.v_firstOf dtb_u_u2218)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u2217)) dtb_u_u2220))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2214))))))

# 250 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2212 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u2214 = (match dtb_u_u2212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2216) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2216))
  | Base_dDiag.C_Check_OkC (dtb_u_u2217) -> (let dtb_u_u2218 = (B_dData_dPair.v_secondOf dtb_u_u2217) in (let dtb_u_u2219 = (B_dData_dPair.v_secondOf dtb_u_u2218) in (let dtb_u_u2220 = ((v_sealOpaqueDecls dtb_u_u2219) (B_dData_dPair.v_firstOf dtb_u_u2218)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u2217)) dtb_u_u2220))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2214)))

# 1071 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termAux = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly) in (let start = (v_depStartOf deps) in ((Base_dCommon.v_bind ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 397 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u2239 : string) (dtb_u_u2240 : string) (dtb_u_u2241 : string) (dtb_u_u2246 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2247 : string) (dtb_u_u2248 : string) (dtb_u_u2249 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u2250 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2249)))) else 0) in (Obj.repr ((fun (dtb_u_u2255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2258 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u2239) dtb_u_u2246) dtb_u_u2247) dtb_u_u2248) (v_modulesOfIfaces dtb_u_u2249)) dtb_u_u2255) in (match dtb_u_u2258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2259) -> (let dtb_u_u2261 = (Base_dDiag.C_Check_ErrC (dtb_u_u2259)) in dtb_u_u2261)
  | Base_dDiag.C_Check_OkC (dtb_u_u2263) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2246)) dtb_u_u2263) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2264; B_dData_dPair.f_Pair_second = dtb_u_u2265 } -> (let dtb_u_u2266 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2246)) dtb_u_u2265) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2249)) in (let dtb_u_u2267 = (if ((B_dData_dList.v_length dtb_u_u2266) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u2266))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u2266) = 0) then (let dtb_u_u2269 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u2246)) ((v_preloadKeepOf dtb_u_u2249) dtb_u_u2265)) dtb_u_u2264) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2271))
  | Base_dDiag.C_Check_OkC (dtb_u_u2272) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2246)) (B_dData_dPair.v_secondOf dtb_u_u2272)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2249))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2273))
  | Base_dDiag.C_Check_OkC (dtb_u_u2274) -> (match (((v_dtCheckOursParts dtb_u_u2246) dtb_u_u2272) dtb_u_u2274) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2275))
  | Base_dDiag.C_Check_OkC (dtb_u_u2276) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2276)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2269) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u2239) dtb_u_u2240) dtb_u_u2241) dtb_u_u2246) dtb_u_u2247) dtb_u_u2248)) dtb_u_u2255))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 397 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2250 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u2258 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u2258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2259) -> (let dtb_u_u2261 = (Base_dDiag.C_Check_ErrC (dtb_u_u2259)) in dtb_u_u2261)
  | Base_dDiag.C_Check_OkC (dtb_u_u2263) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2263) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2264; B_dData_dPair.f_Pair_second = dtb_u_u2265 } -> (let dtb_u_u2266 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2265) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u2267 = (if ((B_dData_dList.v_length dtb_u_u2266) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u2266))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u2266) = 0) then (let dtb_u_u2269 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u2265)) dtb_u_u2264) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2271))
  | Base_dDiag.C_Check_OkC (dtb_u_u2272) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2272)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2273))
  | Base_dDiag.C_Check_OkC (dtb_u_u2274) -> (match (((v_dtCheckOursParts ctx) dtb_u_u2272) dtb_u_u2274) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2275))
  | Base_dDiag.C_Check_OkC (dtb_u_u2276) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2276)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2269) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1470 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackage = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in ((Base_dCommon.v_bind (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas assembled)) (Elab_dTypes.v_dtProgDefs assembled)) (Elab_dTypes.v_dtProgGlobals assembled))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next }))))))))

# 1650 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u2287 : string) (dtb_u_u2288 : string) (dtb_u_u2289 : string) (dtb_u_u2294 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2295 : string) (dtb_u_u2296 : string) -> (Obj.repr ((fun (dtb_u_u2301 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2304 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u2287) dtb_u_u2294) dtb_u_u2295) dtb_u_u2296) dtb_u_u2301) in (match dtb_u_u2304 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2305) -> (let dtb_u_u2307 = (Base_dDiag.C_Check_ErrC (dtb_u_u2305)) in dtb_u_u2307)
  | Base_dDiag.C_Check_OkC (dtb_u_u2309) -> (let dtb_u_u2317 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u2301) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2294)) (let dtb_u_u2319 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u2294)) dtb_u_u2309) in (Obj.repr ((fun (dtb_u_u2320 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2319)))))) dtb_u_u2301))
  | _ -> failwith "DT: impossible branch"
))))))

# 1650 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u2304 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u2304 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2305) -> (let dtb_u_u2307 = (Base_dDiag.C_Check_ErrC (dtb_u_u2305)) in dtb_u_u2307)
  | Base_dDiag.C_Check_OkC (dtb_u_u2309) -> (let dtb_u_u2317 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u2319 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u2309) in (Obj.repr ((fun (dtb_u_u2320 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2319)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 288 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u2321 : string) (dtb_u_u2322 : string) (dtb_u_u2323 : string) (dtb_u_u2328 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2329 : string) -> (Obj.repr ((fun (dtb_u_u2334 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2337 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u2321) dtb_u_u2329) dtb_u_u2334) in (let dtb_u_u2345 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2328) dtb_u_u2329) dtb_u_u2337) dtb_u_u2334) in (let dtb_u_u2347 = (match dtb_u_u2345 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2349) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2349))
  | Base_dDiag.C_Check_OkC (dtb_u_u2350) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2350)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2347)))))))

# 288 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u2337 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u2345 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u2337) _u_ueffTok) in (let dtb_u_u2347 = (match dtb_u_u2345 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2349) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2349))
  | Base_dDiag.C_Check_OkC (dtb_u_u2350) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2350)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2347))))

# 1908 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts = (fun (dtb_u_u2351 : string) (dtb_u_u2352 : string) (dtb_u_u2353 : string) (dtb_u_u2358 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2359 : string) (dtb_u_u2360 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2365 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2368 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u2351) dtb_u_u2352) dtb_u_u2353) dtb_u_u2358) dtb_u_u2359) dtb_u_u2360) dtb_u_u2365) in (let dtb_u_u2370 = (match dtb_u_u2368 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2372) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2372))
  | Base_dDiag.C_Check_OkC (dtb_u_u2373) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2358)) (B_dData_dPair.v_secondOf dtb_u_u2373)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2360))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2374))
  | Base_dDiag.C_Check_OkC (dtb_u_u2375) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts dtb_u_u2358) dtb_u_u2373) dtb_u_u2375)) (fun (dtb_u_u2376 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForPackage dtb_u_u2358)) dtb_u_u2376)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2370))))))

# 1908 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2368 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u2370 = (match dtb_u_u2368 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2372) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2372))
  | Base_dDiag.C_Check_OkC (dtb_u_u2373) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2373)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2374))
  | Base_dDiag.C_Check_OkC (dtb_u_u2375) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts ctx) dtb_u_u2373) dtb_u_u2375)) (fun (dtb_u_u2376 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForPackage ctx)) dtb_u_u2376)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2370)))

# 1951 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts = (fun (dtb_u_u2377 : string) (dtb_u_u2378 : string) (dtb_u_u2379 : string) (dtb_u_u2384 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2385 : string B_dData_dList.t_List) (dtb_u_u2386 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2391 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2394 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect dtb_u_u2377) dtb_u_u2378) dtb_u_u2379) dtb_u_u2384) dtb_u_u2385) dtb_u_u2386) dtb_u_u2391) in (let dtb_u_u2396 = (match dtb_u_u2394 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2398) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2398))
  | Base_dDiag.C_Check_OkC (dtb_u_u2399) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2384)) (B_dData_dPair.v_secondOf dtb_u_u2399)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2386))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2400) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2400))
  | Base_dDiag.C_Check_OkC (dtb_u_u2401) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts dtb_u_u2384) dtb_u_u2399) dtb_u_u2401)) (fun (dtb_u_u2402 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForLibrary dtb_u_u2384)) dtb_u_u2402)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2396))))))

# 1951 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2394 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) names) ifaces) _u_ueffTok) in (let dtb_u_u2396 = (match dtb_u_u2394 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2398) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2398))
  | Base_dDiag.C_Check_OkC (dtb_u_u2399) -> (match (v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2399)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2400) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2400))
  | Base_dDiag.C_Check_OkC (dtb_u_u2401) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts ctx) dtb_u_u2399) dtb_u_u2401)) (fun (dtb_u_u2402 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (v_unusedWarnsForLibrary ctx)) dtb_u_u2402)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2396)))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__623; f_CheckedPackage_checkedModules = dtb__624; f_CheckedPackage_checkedEntryDecls = dtb__625; f_CheckedPackage_checkedInherited = dtb__626; f_CheckedPackage_checkedWarnings = dtb__627 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__628; f_CheckedPackage_checkedModules = dtb__629; f_CheckedPackage_checkedEntryDecls = dtb__630; f_CheckedPackage_checkedInherited = dtb__631; f_CheckedPackage_checkedWarnings = dtb__632 } -> dtb__629
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__633; f_CheckedPackage_checkedModules = dtb__634; f_CheckedPackage_checkedEntryDecls = dtb__635; f_CheckedPackage_checkedInherited = dtb__636; f_CheckedPackage_checkedWarnings = dtb__637 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__638; f_CheckedPackage_checkedModules = dtb__639; f_CheckedPackage_checkedEntryDecls = dtb__640; f_CheckedPackage_checkedInherited = dtb__641; f_CheckedPackage_checkedWarnings = dtb__642 } -> dtb__641
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__643; f_CheckedPackage_checkedModules = dtb__644; f_CheckedPackage_checkedEntryDecls = dtb__645; f_CheckedPackage_checkedInherited = dtb__646; f_CheckedPackage_checkedWarnings = dtb__647 } -> dtb__647
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__648; f_GenMeta_genMetaName = dtb__649; f_GenMeta_genMetaKind = dtb__650 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__651; f_GenMeta_genMetaName = dtb__652; f_GenMeta_genMetaKind = dtb__653 } -> dtb__652
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__654; f_GenMeta_genMetaName = dtb__655; f_GenMeta_genMetaKind = dtb__656 } -> dtb__656
  | _ -> failwith "DT: impossible branch"
))

# 885 "Vuna/Compiler/Driver/Dt.vuna"
let v_miKind = (fun (p : t_MainInfo) -> (match p with
  | { f_MainInfo_miKind = dtb__657; f_MainInfo_miHostTags = dtb__658 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

# 886 "Vuna/Compiler/Driver/Dt.vuna"
let v_miHostTags = (fun (p : t_MainInfo) -> (match p with
  | { f_MainInfo_miKind = dtb__659; f_MainInfo_miHostTags = dtb__660 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 1338 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__661; f_AuxCache_auxCacheDecls = dtb__662; f_AuxCache_auxCacheStart = dtb__663; f_AuxCache_auxCacheDepCps = dtb__664; f_AuxCache_auxCacheCleanCps = dtb__665 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__666; f_AuxCache_auxCacheDecls = dtb__667; f_AuxCache_auxCacheStart = dtb__668; f_AuxCache_auxCacheDepCps = dtb__669; f_AuxCache_auxCacheCleanCps = dtb__670 } -> dtb__667
  | _ -> failwith "DT: impossible branch"
))

# 1340 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__671; f_AuxCache_auxCacheDecls = dtb__672; f_AuxCache_auxCacheStart = dtb__673; f_AuxCache_auxCacheDepCps = dtb__674; f_AuxCache_auxCacheCleanCps = dtb__675 } -> dtb__673
  | _ -> failwith "DT: impossible branch"
))

# 1341 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__676; f_AuxCache_auxCacheDecls = dtb__677; f_AuxCache_auxCacheStart = dtb__678; f_AuxCache_auxCacheDepCps = dtb__679; f_AuxCache_auxCacheCleanCps = dtb__680 } -> dtb__679
  | _ -> failwith "DT: impossible branch"
))

# 1342 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__681; f_AuxCache_auxCacheDecls = dtb__682; f_AuxCache_auxCacheStart = dtb__683; f_AuxCache_auxCacheDepCps = dtb__684; f_AuxCache_auxCacheCleanCps = dtb__685 } -> dtb__685
  | _ -> failwith "DT: impossible branch"
))

# 1375 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__686; f_DtIncrSetup_dsStartGlobals = dtb__687; f_DtIncrSetup_dsTermAux = dtb__688; f_DtIncrSetup_dsPrepared = dtb__689; f_DtIncrSetup_dsDecls = dtb__690; f_DtIncrSetup_dsWarns = dtb__691; f_DtIncrSetup_dsDepCps = dtb__692; f_DtIncrSetup_dsCleanCps = dtb__693; f_DtIncrSetup_dsNext = dtb__694 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 1376 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__695; f_DtIncrSetup_dsStartGlobals = dtb__696; f_DtIncrSetup_dsTermAux = dtb__697; f_DtIncrSetup_dsPrepared = dtb__698; f_DtIncrSetup_dsDecls = dtb__699; f_DtIncrSetup_dsWarns = dtb__700; f_DtIncrSetup_dsDepCps = dtb__701; f_DtIncrSetup_dsCleanCps = dtb__702; f_DtIncrSetup_dsNext = dtb__703 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermAux = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__704; f_DtIncrSetup_dsStartGlobals = dtb__705; f_DtIncrSetup_dsTermAux = dtb__706; f_DtIncrSetup_dsPrepared = dtb__707; f_DtIncrSetup_dsDecls = dtb__708; f_DtIncrSetup_dsWarns = dtb__709; f_DtIncrSetup_dsDepCps = dtb__710; f_DtIncrSetup_dsCleanCps = dtb__711; f_DtIncrSetup_dsNext = dtb__712 } -> dtb__706
  | _ -> failwith "DT: impossible branch"
))

# 1378 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__713; f_DtIncrSetup_dsStartGlobals = dtb__714; f_DtIncrSetup_dsTermAux = dtb__715; f_DtIncrSetup_dsPrepared = dtb__716; f_DtIncrSetup_dsDecls = dtb__717; f_DtIncrSetup_dsWarns = dtb__718; f_DtIncrSetup_dsDepCps = dtb__719; f_DtIncrSetup_dsCleanCps = dtb__720; f_DtIncrSetup_dsNext = dtb__721 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 1379 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__722; f_DtIncrSetup_dsStartGlobals = dtb__723; f_DtIncrSetup_dsTermAux = dtb__724; f_DtIncrSetup_dsPrepared = dtb__725; f_DtIncrSetup_dsDecls = dtb__726; f_DtIncrSetup_dsWarns = dtb__727; f_DtIncrSetup_dsDepCps = dtb__728; f_DtIncrSetup_dsCleanCps = dtb__729; f_DtIncrSetup_dsNext = dtb__730 } -> dtb__726
  | _ -> failwith "DT: impossible branch"
))

# 1380 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__731; f_DtIncrSetup_dsStartGlobals = dtb__732; f_DtIncrSetup_dsTermAux = dtb__733; f_DtIncrSetup_dsPrepared = dtb__734; f_DtIncrSetup_dsDecls = dtb__735; f_DtIncrSetup_dsWarns = dtb__736; f_DtIncrSetup_dsDepCps = dtb__737; f_DtIncrSetup_dsCleanCps = dtb__738; f_DtIncrSetup_dsNext = dtb__739 } -> dtb__736
  | _ -> failwith "DT: impossible branch"
))

# 1381 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__740; f_DtIncrSetup_dsStartGlobals = dtb__741; f_DtIncrSetup_dsTermAux = dtb__742; f_DtIncrSetup_dsPrepared = dtb__743; f_DtIncrSetup_dsDecls = dtb__744; f_DtIncrSetup_dsWarns = dtb__745; f_DtIncrSetup_dsDepCps = dtb__746; f_DtIncrSetup_dsCleanCps = dtb__747; f_DtIncrSetup_dsNext = dtb__748 } -> dtb__746
  | _ -> failwith "DT: impossible branch"
))

# 1382 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__749; f_DtIncrSetup_dsStartGlobals = dtb__750; f_DtIncrSetup_dsTermAux = dtb__751; f_DtIncrSetup_dsPrepared = dtb__752; f_DtIncrSetup_dsDecls = dtb__753; f_DtIncrSetup_dsWarns = dtb__754; f_DtIncrSetup_dsDepCps = dtb__755; f_DtIncrSetup_dsCleanCps = dtb__756; f_DtIncrSetup_dsNext = dtb__757 } -> dtb__756
  | _ -> failwith "DT: impossible branch"
))

# 1383 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__758; f_DtIncrSetup_dsStartGlobals = dtb__759; f_DtIncrSetup_dsTermAux = dtb__760; f_DtIncrSetup_dsPrepared = dtb__761; f_DtIncrSetup_dsDecls = dtb__762; f_DtIncrSetup_dsWarns = dtb__763; f_DtIncrSetup_dsDepCps = dtb__764; f_DtIncrSetup_dsCleanCps = dtb__765; f_DtIncrSetup_dsNext = dtb__766 } -> dtb__766
  | _ -> failwith "DT: impossible branch"
))
