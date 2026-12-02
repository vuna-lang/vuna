open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 82 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntry (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__2) -> "check-lib"
  | C_CheckTarget_TargetEntry (dtb__3) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Driver/Dt.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 100 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dPair.v_firstOf parts)) (B_dData_dPair.v_secondOf parts)))

# 104 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : string) -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u9) dtb_u_u16) dtb_u_u17) dtb_u_u23) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u34)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28)))))))

# 104 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u34)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28))))

# 129 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u36 : string) (dtb_u_u37 : string) (dtb_u_u38 : string) (dtb_u_u43 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u44 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u49) in (let dtb_u_u58 = Obj.obj ((match dtb_u_u44 with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject dtb_u_u36) dtb_u_u43) dtb_u_u60)
  | C_CheckTarget_TargetModules (dtb_u_u61) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u36) dtb_u_u43) dtb_u_u61)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u62 = (dtb_u_u58 dtb_u_u49) in (match dtb_u_u62 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u63) -> (let dtb_u_u65 = (Base_dDiag.C_Check_ErrC (dtb_u_u63)) in dtb_u_u65)
  | Base_dDiag.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u75 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u49) in (let dtb_u_u77 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u43)) dtb_u_u67) in dtb_u_u77))
  | _ -> failwith "DT: impossible branch"
))))))))

# 129 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u58 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u60)
  | C_CheckTarget_TargetModules (dtb_u_u61) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u61)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u62 = (dtb_u_u58 _u_ueffTok) in (match dtb_u_u62 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u63) -> (let dtb_u_u65 = (Base_dDiag.C_Check_ErrC (dtb_u_u63)) in dtb_u_u65)
  | Base_dDiag.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u75 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u77 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u67) in dtb_u_u77))
  | _ -> failwith "DT: impossible branch"
)))))

# 237 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 240 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | Frontend_dAst.C_Decl_DSig (dtb__22, dtb__23, dtb__24, dtb__25) -> (if (dtb__22 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__24)) else ((v_opaqueSigType mc0) dtb__21))
  | _ -> ((v_opaqueSigType mc0) dtb__21)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> dtb__26
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 217 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | Frontend_dAst.C_Decl_DFun (dtb__29, dtb__30, dtb__31, dtb__32) -> (if ((B_dData_dList.v_memName dtb__29) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__27, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28))) dtb__29), ((v_sealAbstractAfter dtb__28) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__27, ((v_sealAbstractAfter dtb__28) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__27, ((v_sealAbstractAfter dtb__28) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 203 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 276 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__33) -> false
  | Base_dDiag.C_Check_OkC (dtb__34) -> (let nd_uscrut4 = dtb__34 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__35; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__36; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__37; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__38; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__39; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__40; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__41 } -> (match dtb__35 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u121 : string) (dtb_u_u122 : string) (dtb_u_u123 : string) (dtb_u_u128 : string) -> (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u121) dtb_u_u128) dtb_u_u133) in (let dtb_u_u138 = ((v_dtSourceHasModuleHeader dtb_u_u128) dtb_u_u136) in dtb_u_u138))))))

# 269 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u138 = ((v_dtSourceHasModuleHeader path) dtb_u_u136) in dtb_u_u138)))

# 298 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u140 : string) (dtb_u_u141 : string) (dtb_u_u142 : string) (dtb_u_u147 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u148 : string) -> (Obj.repr ((fun (dtb_u_u153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u156 = ((((((v_dtLoadParts_u_udirect dtb_u_u140) dtb_u_u141) dtb_u_u142) dtb_u_u147) (C_CheckTarget_TargetEntry (dtb_u_u148))) dtb_u_u153) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u160))
  | Base_dDiag.C_Check_OkC (dtb_u_u161) -> (let dtb_u_u162 = (B_dData_dPair.v_secondOf dtb_u_u161) in (let dtb_u_u163 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u162)) (B_dData_dPair.v_firstOf dtb_u_u162)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u163)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158))))))

# 298 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u156 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u160))
  | Base_dDiag.C_Check_OkC (dtb_u_u161) -> (let dtb_u_u162 = (B_dData_dPair.v_secondOf dtb_u_u161) in (let dtb_u_u163 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u162)) (B_dData_dPair.v_firstOf dtb_u_u162)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u163)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158)))

# 366 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u171 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u172 : string) (dtb_u_u173 : string) -> (Obj.repr ((fun (dtb_u_u178 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u181 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u164) dtb_u_u171) dtb_u_u172) dtb_u_u173) dtb_u_u178) in (let dtb_u_u183 = (match dtb_u_u181 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u185) -> (Base_dDiag.C_Check_ErrC (dtb_u_u185))
  | Base_dDiag.C_Check_OkC (dtb_u_u186) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u171)) dtb_u_u186) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u187))
  | Base_dDiag.C_Check_OkC (dtb_u_u188) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u188))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u188)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u189) -> (Base_dDiag.C_Check_ErrC (dtb_u_u189))
  | Base_dDiag.C_Check_OkC (dtb_u_u190) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u188)) (Elab_dTypes.v_dtProgWarnings dtb_u_u190))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u183))))))

# 366 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u181 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u183 = (match dtb_u_u181 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u185) -> (Base_dDiag.C_Check_ErrC (dtb_u_u185))
  | Base_dDiag.C_Check_OkC (dtb_u_u186) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u186) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u187))
  | Base_dDiag.C_Check_OkC (dtb_u_u188) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u188))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u188)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u189) -> (Base_dDiag.C_Check_ErrC (dtb_u_u189))
  | Base_dDiag.C_Check_OkC (dtb_u_u190) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u188)) (Elab_dTypes.v_dtProgWarnings dtb_u_u190))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u183)))

# 387 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__57) <> mc0) then (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__57)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__57), (((v_missingDepModules mc0) dtb__58) mc2))) else (((v_missingDepModules mc0) dtb__58) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 } -> (match (((v_allocMetas mc0) dtb__62) dtb__60) with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__63)); B_dData_dPair.f_Pair_second = dtb__64 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__65, ((v_buildPi dtb__66) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | { B_dData_dPair.f_Pair_first = dtb__69; B_dData_dPair.f_Pair_second = dtb__70 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__70)) with
  | { B_dData_dPair.f_Pair_first = dtb__71; B_dData_dPair.f_Pair_second = dtb__72 } -> (match (((v_allocMetas mc0) dtb__72) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dPair.f_Pair_first = dtb__73; B_dData_dPair.f_Pair_second = dtb__74 } -> (let nd_uscrut18 = dtb__73 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__74) dtb__68) with
  | { B_dData_dPair.f_Pair_first = dtb__77; B_dData_dPair.f_Pair_second = dtb__78 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__69; B_dData_dPair.f_Pair_second = ((v_buildPi dtb__71) dtb__75) }, dtb__77)); B_dData_dPair.f_Pair_second = dtb__78 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__74 }
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__74 }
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

# 653 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((Elab_dTypes.v_dtDefName dtb__79) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__79)) else ((v_findDtDef mc0) dtb__80))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u229 : string) (dtb_u_u230 : string) (dtb_u_u231 : string) (dtb_u_u236 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u237 : string) -> (Obj.repr ((fun (dtb_u_u242 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u245 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u229) dtb_u_u236) "<repl>") dtb_u_u237) dtb_u_u242) in (let dtb_u_u247 = (match dtb_u_u245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u249) -> (Base_dDiag.C_Check_ErrC (dtb_u_u249))
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u236)) dtb_u_u250) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u251) -> (Base_dDiag.C_Check_ErrC (dtb_u_u251))
  | Base_dDiag.C_Check_OkC (dtb_u_u252) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u252))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u247))))))

# 658 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u245 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u247 = (match dtb_u_u245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u249) -> (Base_dDiag.C_Check_ErrC (dtb_u_u249))
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u250) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u251) -> (Base_dDiag.C_Check_ErrC (dtb_u_u251))
  | Base_dDiag.C_Check_OkC (dtb_u_u252) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u252))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u247)))

# 672 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u253 : string) (dtb_u_u254 : string) (dtb_u_u255 : string) (dtb_u_u260 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u261 : string) -> (Obj.repr ((fun (dtb_u_u266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u269 = ((((((v_loadReplDecls_u_udirect dtb_u_u253) dtb_u_u254) dtb_u_u255) dtb_u_u260) dtb_u_u261) dtb_u_u266) in (let dtb_u_u271 = (match dtb_u_u269 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u273))
  | Base_dDiag.C_Check_OkC (dtb_u_u274) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u274) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u275))
  | Base_dDiag.C_Check_OkC (dtb_u_u276) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u276) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u277; B_dData_dPair.f_Pair_second = dtb_u_u278 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u279 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u279); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u277) 0) (Elab_dTypes.v_dtDefType dtb_u_u279))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u276))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u271))))))

# 672 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u269 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u271 = (match dtb_u_u269 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u273))
  | Base_dDiag.C_Check_OkC (dtb_u_u274) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u274) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u275))
  | Base_dDiag.C_Check_OkC (dtb_u_u276) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u276) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u277; B_dData_dPair.f_Pair_second = dtb_u_u278 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u279 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u279); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u277) 0) (Elab_dTypes.v_dtDefType dtb_u_u279))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u276))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u271)))

# 716 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (let cand = (if (dtb__95 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__95)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__96) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 725 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__97).f_GenMeta_genMetaId) (dtb__97).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__98) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (Core_dTerm.C_Term_TPi ((dtb__99).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__99).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__100) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__102)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 742 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__103, dtb__104, dtb__105) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__103)) ((B_dData_dList.v_append (v_metaIdsOf dtb__104)) (v_metaIdsOf dtb__105)))
  | Core_dTerm.C_Term_TCase (dtb__106, dtb__107) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__106)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__107))
  | Core_dTerm.C_Term_TCon (dtb__108, dtb__109) -> (v_metaIdsOfArgs dtb__109)
  | Core_dTerm.C_Term_TApp (dtb__110, dtb__111, dtb__112) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__110)) (v_metaIdsOf dtb__111))
  | Core_dTerm.C_Term_TLam (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> (let tys = (let nd_uscrut6 = dtb__115 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match dtb__118 with
  | { B_dData_dPair.f_Pair_first = dtb__119; B_dData_dPair.f_Pair_second = dtb__120 } -> (match dtb__120 with
  | { B_dData_dPair.f_Pair_first = dtb__121; B_dData_dPair.f_Pair_second = dtb__122 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__121)) (v_metaIdsOfMaybe dtb__122))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__117)))
  | Core_dTerm.C_Term_TPi (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__126)) (v_metaIdsOf dtb__127))
  | Core_dTerm.C_Term_TMeta (dtb__128) -> (B_dData_dList.C_List__x58__x58_ (dtb__128, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 758 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (v_metaIdsOf dtb__129)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 762 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__132)) (v_metaIdsOfArgs dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 766 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__134; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__135; Core_dTerm.f_CaseAlt_caseAltBody = dtb__136 } -> (v_metaIdsOf dtb__136)
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (if ((Elab_dMeta.v_memMetaId dtb__137) dtb__138) then (v_dedupInts dtb__138) else (B_dData_dList.C_List__x58__x58_ (dtb__137, (v_dedupInts dtb__138))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__139) -> (mc0 = dtb__139)
  | Core_dTerm.C_Term_TApp (dtb__140, dtb__141, dtb__142) -> ((v_headIsMeta mc0) dtb__140)
  | _ -> false
))

# 811 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__143, dtb__144, dtb__145) -> (1 + (v_spineLen dtb__143))
  | _ -> 0
))

# 803 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 815 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 774 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__146, dtb__147, dtb__148) -> ((v_imax ((v_maxMetaArity mc0) dtb__146)) ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArity mc0) dtb__148)))
  | Core_dTerm.C_Term_TCase (dtb__149, dtb__150) -> ((v_imax ((v_maxMetaArity mc0) dtb__149)) ((v_maxMetaArityAlts mc0) dtb__150))
  | Core_dTerm.C_Term_TCon (dtb__151, dtb__152) -> ((v_maxMetaArityArgs mc0) dtb__152)
  | Core_dTerm.C_Term_TLam (dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (let tys = (let nd_uscrut7 = dtb__155 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match dtb__158 with
  | { B_dData_dPair.f_Pair_first = dtb__159; B_dData_dPair.f_Pair_second = dtb__160 } -> (match dtb__160 with
  | { B_dData_dPair.f_Pair_first = dtb__161; B_dData_dPair.f_Pair_second = dtb__162 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__161)) ((v_maxMetaArityMaybe mc0) dtb__162))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__157)))
  | Core_dTerm.C_Term_TPi (dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> ((v_imax ((v_maxMetaArity mc0) dtb__166)) ((v_maxMetaArity mc0) dtb__167))
  | Core_dTerm.C_Term_TApp (dtb__168, dtb__169, dtb__170) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__168, dtb__169, dtb__170)))) ((v_imax ((v_maxMetaArity mc0) dtb__168)) ((v_maxMetaArity mc0) dtb__169)))
  | _ -> 0
))
# 791 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> ((v_maxMetaArity mc0) dtb__171)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 795 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__172 with
  | { B_dData_dPair.f_Pair_first = dtb__174; B_dData_dPair.f_Pair_second = dtb__175 } -> ((v_imax ((v_maxMetaArity mc0) dtb__174)) ((v_maxMetaArityArgs mc0) dtb__173))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 799 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__176))) ((v_maxMetaArityAlts mc0) dtb__177))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__178) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__178; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__179) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 818 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (1 + (v_listLen dtb__181))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__182 with
  | Frontend_dAst.C_Decl_DFun (dtb__184, dtb__185, dtb__186, dtb__187) -> (if (dtb__184 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__185))) else ((v_findArity mc0) dtb__183))
  | _ -> ((v_findArity mc0) dtb__183)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (match ((v_findArity dtb__188) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__188; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__189) mc1)) (fun (more : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__188; B_dData_dPair.f_Pair_second = dtb__190 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 643 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match ((v_findDtDef dtb__191) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__191))
  | B_dData_dMaybe.C_Maybe_Just (dtb__193) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__193))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__192) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__191; B_dData_dPair.f_Pair_second = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u443 : string) (dtb_u_u444 : string) (dtb_u_u445 : string) (dtb_u_u450 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u451 : string) (dtb_u_u452 : string B_dData_dList.t_List) (dtb_u_u453 : string) -> (if ((B_dData_dList.v_length dtb_u_u452) = 0) then (let dtb_u_u455 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u456 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u455)))) else (let dtb_u_u457 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u453) in (match dtb_u_u457 with
  | Base_dDiag.C_Check_OkC (dtb_u_u458) -> (match dtb_u_u458 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u459; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u460; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u461; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u462; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u463; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u464; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u465 } -> (match dtb_u_u459 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u469 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u468))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u452) dtb_u_u462) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u470) -> (let dtb_u_u472 = (Base_dDiag.C_Check_ErrC (dtb_u_u470)) in (Obj.repr ((fun (dtb_u_u473 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u472))))
  | Base_dDiag.C_Check_OkC (dtb_u_u474) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u474) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u475; B_dData_dPair.f_Pair_second = dtb_u_u476 } -> (let dtb_u_u477 = ((B_dData_dList.v_append dtb_u_u475) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u482 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u485 = ((((((v_loadReplDecls_u_udirect dtb_u_u443) dtb_u_u444) dtb_u_u445) dtb_u_u450) (String.concat "" [dtb_u_u451; "\n"; dtb_u_u453; "\n"])) dtb_u_u482) in (let dtb_u_u487 = (match dtb_u_u485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u489) -> (Base_dDiag.C_Check_ErrC (dtb_u_u489))
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u476) dtb_u_u477) dtb_u_u490) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u491) -> (Base_dDiag.C_Check_ErrC (dtb_u_u491))
  | Base_dDiag.C_Check_OkC (dtb_u_u492) -> (let dtb_u_u493 = (Frontend_dAst.v_topNames dtb_u_u490) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u492) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u494; B_dData_dPair.f_Pair_second = dtb_u_u495 } -> ((((v_inferEachType dtb_u_u452) dtb_u_u492) dtb_u_u494) dtb_u_u493)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u487))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u496) -> (let dtb_u_u498 = (Base_dDiag.C_Check_ErrC (dtb_u_u496)) in (Obj.repr ((fun (dtb_u_u499 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u498))))
  | _ -> failwith "DT: impossible branch"
))))

# 569 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u455 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u455) else (let dtb_u_u457 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u457 with
  | Base_dDiag.C_Check_OkC (dtb_u_u458) -> (match dtb_u_u458 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u459; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u460; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u461; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u462; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u463; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u464; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u465 } -> (match dtb_u_u459 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u468)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u462) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u470) -> (let dtb_u_u472 = (Base_dDiag.C_Check_ErrC (dtb_u_u470)) in dtb_u_u472)
  | Base_dDiag.C_Check_OkC (dtb_u_u474) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u474) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u475; B_dData_dPair.f_Pair_second = dtb_u_u476 } -> (let dtb_u_u477 = ((B_dData_dList.v_append dtb_u_u475) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u485 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u487 = (match dtb_u_u485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u489) -> (Base_dDiag.C_Check_ErrC (dtb_u_u489))
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u476) dtb_u_u477) dtb_u_u490) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u491) -> (Base_dDiag.C_Check_ErrC (dtb_u_u491))
  | Base_dDiag.C_Check_OkC (dtb_u_u492) -> (let dtb_u_u493 = (Frontend_dAst.v_topNames dtb_u_u490) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u492) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u494; B_dData_dPair.f_Pair_second = dtb_u_u495 } -> ((((v_inferEachType targets) dtb_u_u492) dtb_u_u494) dtb_u_u493)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u487)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u496) -> (let dtb_u_u498 = (Base_dDiag.C_Check_ErrC (dtb_u_u496)) in dtb_u_u498)
  | _ -> failwith "DT: impossible branch"
))))

# 823 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u500 : string) (dtb_u_u501 : string) (dtb_u_u502 : string) (dtb_u_u507 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u508 : string) (dtb_u_u509 : string) -> (Obj.repr ((fun (dtb_u_u514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u517 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u500) dtb_u_u507) dtb_u_u508) dtb_u_u509) dtb_u_u514) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u507)) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u524)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519))))))

# 823 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u517 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u524)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519)))

# 837 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u525 : string) (dtb_u_u526 : string) (dtb_u_u527 : string) (dtb_u_u532 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u533 : string) (dtb_u_u534 : string) -> (Obj.repr ((fun (dtb_u_u539 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u542 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u525) dtb_u_u532) dtb_u_u533) dtb_u_u534) dtb_u_u539) in (let dtb_u_u544 = (match dtb_u_u542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u546) -> (Base_dDiag.C_Check_ErrC (dtb_u_u546))
  | Base_dDiag.C_Check_OkC (dtb_u_u547) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u532)) dtb_u_u547) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u548) -> (Base_dDiag.C_Check_ErrC (dtb_u_u548))
  | Base_dDiag.C_Check_OkC (dtb_u_u549) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u549)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u544))))))

# 837 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u542 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u544 = (match dtb_u_u542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u546) -> (Base_dDiag.C_Check_ErrC (dtb_u_u546))
  | Base_dDiag.C_Check_OkC (dtb_u_u547) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u547) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u548) -> (Base_dDiag.C_Check_ErrC (dtb_u_u548))
  | Base_dDiag.C_Check_OkC (dtb_u_u549) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u549)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u544)))

# 851 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 855 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> (match dtb__228 with
  | Frontend_dAst.C_Decl_DFun (dtb__230, dtb__231, dtb__232, dtb__233) -> (if (dtb__230 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb__229); B_dData_dPair.f_Pair_second = dtb__232 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 322 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u558 : string) (dtb_u_u559 : string) (dtb_u_u560 : string) (dtb_u_u565 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u566 : string) (dtb_u_u567 : string) -> (Obj.repr ((fun (dtb_u_u572 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u575 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u558) dtb_u_u565) "<repl>") (String.concat "" [dtb_u_u566; "\n"; v_replExprName; " = "; dtb_u_u567; "\n"])) dtb_u_u572) in (let dtb_u_u577 = (match dtb_u_u575 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u579) -> (Base_dDiag.C_Check_ErrC (dtb_u_u579))
  | Base_dDiag.C_Check_OkC (dtb_u_u580) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u565)) dtb_u_u580) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u582))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u582)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u583) -> (Base_dDiag.C_Check_ErrC (dtb_u_u583))
  | Base_dDiag.C_Check_OkC (dtb_u_u584) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u584)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u585) -> (Base_dDiag.C_Check_ErrC (dtb_u_u585))
  | Base_dDiag.C_Check_OkC (dtb_u_u586) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u586; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u584) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u577))))))

# 322 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u575 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u577 = (match dtb_u_u575 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u579) -> (Base_dDiag.C_Check_ErrC (dtb_u_u579))
  | Base_dDiag.C_Check_OkC (dtb_u_u580) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u580) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u582))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u582)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u583) -> (Base_dDiag.C_Check_ErrC (dtb_u_u583))
  | Base_dDiag.C_Check_OkC (dtb_u_u584) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u584)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u585) -> (Base_dDiag.C_Check_ErrC (dtb_u_u585))
  | Base_dDiag.C_Check_OkC (dtb_u_u586) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u586; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u584) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u577)))

# 341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u587 : string) (dtb_u_u588 : string) (dtb_u_u589 : string) (dtb_u_u594 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u595 : string) (dtb_u_u596 : string) -> (Obj.repr ((fun (dtb_u_u601 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u604 = (((((((v_replProgramFull_u_udirect dtb_u_u587) dtb_u_u588) dtb_u_u589) dtb_u_u594) dtb_u_u595) dtb_u_u596) dtb_u_u601) in (let dtb_u_u606 = (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u608) -> (Base_dDiag.C_Check_ErrC (dtb_u_u608))
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u609)) (B_dData_dPair.v_secondOf dtb_u_u609))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606))))))

# 341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u604 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u606 = (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u608) -> (Base_dDiag.C_Check_ErrC (dtb_u_u608))
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u609)) (B_dData_dPair.v_secondOf dtb_u_u609))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606)))

# 354 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u610 : string) (dtb_u_u611 : string) (dtb_u_u612 : string) (dtb_u_u617 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u618 : string) (dtb_u_u619 : string) -> (Obj.repr ((fun (dtb_u_u624 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u627 = (((((((v_replProgramFull_u_udirect dtb_u_u610) dtb_u_u611) dtb_u_u612) dtb_u_u617) dtb_u_u618) dtb_u_u619) dtb_u_u624) in (let dtb_u_u629 = (match dtb_u_u627 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u631) -> (Base_dDiag.C_Check_ErrC (dtb_u_u631))
  | Base_dDiag.C_Check_OkC (dtb_u_u632) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u632)) (B_dData_dPair.v_secondOf dtb_u_u632))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u629))))))

# 354 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u627 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u629 = (match dtb_u_u627 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u631) -> (Base_dDiag.C_Check_ErrC (dtb_u_u631))
  | Base_dDiag.C_Check_OkC (dtb_u_u632) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u632)) (B_dData_dPair.v_secondOf dtb_u_u632))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u629)))

# 875 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 872 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 946 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__252; B_dData_dPair.f_Pair_second = dtb__253 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__253)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__252) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 971 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 976 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> (if ((dtb__254).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__254)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (Base_dDiag.C_Check_OkC ((dtb__255).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1009 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dPair.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (Base_dDiag.C_Check_OkC ((dtb__259).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (dtb__258).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (dtb__257).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dDt_dElabStart.v_depStartOfAt (Driver_dDt_dElabStart.v_cleanStartNext cleanCps)) ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (Base_dDiag.C_Check_OkC ((dtb__256).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dPair.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dPair.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))))

# 1076 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__260))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1139 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1095 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1121 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache })))))))

# 1060 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf resolved))) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 980 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (Base_dDiag.C_Check_OkC (dtb__261))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1270 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1275 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (if ((Driver_dIface.v_msNameOf dtb__262) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__262)) else ((v_findModuleIface mc0) dtb__263))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1280 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__264))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1286 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1291 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1291 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u791 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u792 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u793 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u791) dtb_u_u792) extraDefLocs)) _u_ueffTok)))))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u794 : string) (dtb_u_u795 : string) (dtb_u_u796 : string) (dtb_u_u797 : string) (dtb_u_u803 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u804 : string) (dtb_u_u805 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u806 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u807 : t_CheckedPackage) (dtb_u_u808 : bool) (dtb_u_u809 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u810 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u805)) in (let dtb_u_u811 = ((v_unitOwnersOfModules dtb_u_u810) dtb_u_u806) in (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u819 = (((((((((((v_splitGenerate_u_udirect dtb_u_u794) dtb_u_u795) dtb_u_u796) dtb_u_u797) dtb_u_u803) dtb_u_u811) (B_dData_dPair.v_firstOf dtb_u_u805)) (dtb_u_u807).f_CheckedPackage_checkedProgram) dtb_u_u808) dtb_u_u809) dtb_u_u816) in (let dtb_u_u821 = (match dtb_u_u819 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u823) -> (Base_dDiag.C_Check_ErrC (dtb_u_u823))
  | Base_dDiag.C_Check_OkC (dtb_u_u824) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u824; B_dData_dPair.f_Pair_second = dtb_u_u807 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u821))))))))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u810 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u811 = ((v_unitOwnersOfModules dtb_u_u810) ifaces) in (let dtb_u_u819 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u811) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u821 = (match dtb_u_u819 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u823) -> (Base_dDiag.C_Check_ErrC (dtb_u_u823))
  | Base_dDiag.C_Check_OkC (dtb_u_u824) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u824; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u821)))))

# 1336 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__269)) + (v_importsEdgeCount dtb__270))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1342 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1349 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__271) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__272) else (match ((Loader_dModules.v_findModule mc1) dtb__271) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__271, mc2))) dtb__272)
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__271, mc2))) ((B_dData_dList.v_append dtb__272) (v_importsOfModuleNames dtb__273)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1361 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__274; Loader_dModules.f_Project_projectEntryImports = dtb__275; Loader_dModules.f_Project_projectImplicitImports = dtb__276; Loader_dModules.f_Project_projectModules = dtb__277; Loader_dModules.f_Project_projectEntryPkg = dtb__278; Loader_dModules.f_Project_projectEntryFixities = dtb__279; Loader_dModules.f_Project_projectEntryName = dtb__280; Loader_dModules.f_Project_projectEntryModule = dtb__281; Loader_dModules.f_Project_projectEntryFacts = dtb__282 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__275) dtb__276)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__277)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__277) starts)) dtb__277) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__277) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__274; Loader_dModules.f_Project_projectEntryImports = dtb__275; Loader_dModules.f_Project_projectImplicitImports = dtb__276; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__278; Loader_dModules.f_Project_projectEntryFixities = dtb__279; Loader_dModules.f_Project_projectEntryName = dtb__280; Loader_dModules.f_Project_projectEntryModule = dtb__281; Loader_dModules.f_Project_projectEntryFacts = dtb__282 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1371 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 923 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u859 : string) (dtb_u_u860 : string) (dtb_u_u861 : string) (dtb_u_u866 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u867 : t_CheckTarget) (dtb_u_u868 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u869 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u870 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u868)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u869))) in (let dtb_u_u871 = ((B_dData_dList.v_append dtb_u_u868) dtb_u_u869) in (Obj.repr ((fun (dtb_u_u876 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u879 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u876) in (let dtb_u_u885 = Obj.obj ((match dtb_u_u867 with
  | C_CheckTarget_TargetEntry (dtb_u_u887) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u859) dtb_u_u866) dtb_u_u887) dtb_u_u870)
  | C_CheckTarget_TargetModules (dtb_u_u888) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u859) dtb_u_u866) dtb_u_u888) dtb_u_u870)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u889 = (dtb_u_u885 dtb_u_u876) in (match dtb_u_u889 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u890) -> (let dtb_u_u892 = (Base_dDiag.C_Check_ErrC (dtb_u_u890)) in dtb_u_u892)
  | Base_dDiag.C_Check_OkC (dtb_u_u894) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u866)) dtb_u_u894) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u895; B_dData_dPair.f_Pair_second = dtb_u_u896 } -> (let dtb_u_u904 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u876) in (let dtb_u_u906 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u866)) ((v_preloadKeepOf dtb_u_u871) dtb_u_u896)) dtb_u_u895) in dtb_u_u906))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 923 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u870 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u871 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u879 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u885 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u887) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u887) dtb_u_u870)
  | C_CheckTarget_TargetModules (dtb_u_u888) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u888) dtb_u_u870)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u889 = (dtb_u_u885 _u_ueffTok) in (match dtb_u_u889 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u890) -> (let dtb_u_u892 = (Base_dDiag.C_Check_ErrC (dtb_u_u890)) in dtb_u_u892)
  | Base_dDiag.C_Check_OkC (dtb_u_u894) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u894) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u895; B_dData_dPair.f_Pair_second = dtb_u_u896 } -> (let dtb_u_u904 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u906 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u871) dtb_u_u896)) dtb_u_u895) in dtb_u_u906))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1375 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 469 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u914 : string) (dtb_u_u915 : string) (dtb_u_u916 : string) (dtb_u_u917 : string) (dtb_u_u918 : string) (dtb_u_u925 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u926 : string) (dtb_u_u927 : string) (dtb_u_u928 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u929 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u930 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u928)))) else 0) in (let dtb_u_u931 = (String.concat "" [dtb_u_u926; "\n"; v_replExprName; " = "; dtb_u_u927; "\n"]) in (Obj.repr ((fun (dtb_u_u936 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u939 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u914) dtb_u_u925) "<repl>") dtb_u_u931) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u928)) dtb_u_u936) in (match dtb_u_u939 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u940) -> (let dtb_u_u942 = (Base_dDiag.C_Check_ErrC (dtb_u_u940)) in dtb_u_u942)
  | Base_dDiag.C_Check_OkC (dtb_u_u944) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u925)) dtb_u_u944) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u945; B_dData_dPair.f_Pair_second = dtb_u_u946 } -> (let dtb_u_u947 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u925)) dtb_u_u946) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u928)) in (let dtb_u_u948 = (if ((B_dData_dList.v_length dtb_u_u947) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u947))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u947) = 0) then (let dtb_u_u950 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u925)) ((v_preloadKeepOf dtb_u_u928) dtb_u_u946)) dtb_u_u945) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u952) -> (Base_dDiag.C_Check_ErrC (dtb_u_u952))
  | Base_dDiag.C_Check_OkC (dtb_u_u953) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u925)) (B_dData_dPair.v_secondOf dtb_u_u953)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u928))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u954) -> (Base_dDiag.C_Check_ErrC (dtb_u_u954))
  | Base_dDiag.C_Check_OkC (dtb_u_u955) -> (let dtb_u_u956 = (B_dData_dPair.v_secondOf dtb_u_u953) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u955)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u925)) dtb_u_u955) dtb_u_u956) dtb_u_u928) dtb_u_u929))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u950) else (let dtb_u_u964 = (((((((v_replProgramFull_u_udirect dtb_u_u914) dtb_u_u915) dtb_u_u916) dtb_u_u925) dtb_u_u926) dtb_u_u927) dtb_u_u936) in (let dtb_u_u966 = (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u968) -> (Base_dDiag.C_Check_ErrC (dtb_u_u968))
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u969; B_dData_dPair.f_Pair_second = dtb_u_u929 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u966)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 469 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u930 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u931 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u939 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u931) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u939 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u940) -> (let dtb_u_u942 = (Base_dDiag.C_Check_ErrC (dtb_u_u940)) in dtb_u_u942)
  | Base_dDiag.C_Check_OkC (dtb_u_u944) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u944) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u945; B_dData_dPair.f_Pair_second = dtb_u_u946 } -> (let dtb_u_u947 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u946) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u948 = (if ((B_dData_dList.v_length dtb_u_u947) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u947))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u947) = 0) then (let dtb_u_u950 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u946)) dtb_u_u945) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u952) -> (Base_dDiag.C_Check_ErrC (dtb_u_u952))
  | Base_dDiag.C_Check_OkC (dtb_u_u953) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u953)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u954) -> (Base_dDiag.C_Check_ErrC (dtb_u_u954))
  | Base_dDiag.C_Check_OkC (dtb_u_u955) -> (let dtb_u_u956 = (B_dData_dPair.v_secondOf dtb_u_u953) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u955)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u955) dtb_u_u956) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u950) else (let dtb_u_u964 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u966 = (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u968) -> (Base_dDiag.C_Check_ErrC (dtb_u_u968))
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u969; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u966)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 458 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u970 : string) (dtb_u_u971 : string) (dtb_u_u972 : string) (dtb_u_u973 : string) (dtb_u_u974 : string) (dtb_u_u981 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u984 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u989 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u992 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u970) dtb_u_u971) dtb_u_u972) dtb_u_u973) dtb_u_u974) dtb_u_u981) dtb_u_u982) dtb_u_u983) dtb_u_u984) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u989) in (let dtb_u_u994 = (match dtb_u_u992 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u996) -> (Base_dDiag.C_Check_ErrC (dtb_u_u996))
  | Base_dDiag.C_Check_OkC (dtb_u_u997) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u997)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u994))))))

# 458 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u992 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u994 = (match dtb_u_u992 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u996) -> (Base_dDiag.C_Check_ErrC (dtb_u_u996))
  | Base_dDiag.C_Check_OkC (dtb_u_u997) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u997)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u994)))

# 506 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u998 : string) (dtb_u_u999 : string) (dtb_u_u1000 : string) (dtb_u_u1001 : string) (dtb_u_u1002 : string) (dtb_u_u1009 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1010 : string) (dtb_u_u1011 : string) (dtb_u_u1012 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1013 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1018 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1021 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u998) dtb_u_u999) dtb_u_u1000) dtb_u_u1001) dtb_u_u1002) dtb_u_u1009) dtb_u_u1010) dtb_u_u1011) dtb_u_u1012) dtb_u_u1013) dtb_u_u1018) in (let dtb_u_u1023 = (match dtb_u_u1021 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1025) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1025))
  | Base_dDiag.C_Check_OkC (dtb_u_u1026) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1026))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1026))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1028; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1026) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1023))))))

# 506 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1021 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1023 = (match dtb_u_u1021 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1025) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1025))
  | Base_dDiag.C_Check_OkC (dtb_u_u1026) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1026))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1026))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1028; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1026) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1023)))

# 519 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1029 : string) (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1040 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1043 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1044 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1049 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1052 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1029) dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1040) dtb_u_u1041) dtb_u_u1042) dtb_u_u1043) dtb_u_u1044) dtb_u_u1049) in (let dtb_u_u1054 = (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1056))
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1057))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1057))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1058))
  | Base_dDiag.C_Check_OkC (dtb_u_u1059) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1059; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1057) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1054))))))

# 519 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1052 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1054 = (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1056))
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1057))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1057))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1058))
  | Base_dDiag.C_Check_OkC (dtb_u_u1059) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1059; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1057) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1054)))

# 532 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1060 : string) (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : string) (dtb_u_u1064 : string) (dtb_u_u1071 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1074 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1079 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1082 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1071) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1079) in (let dtb_u_u1084 = (match dtb_u_u1082 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1086) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1086))
  | Base_dDiag.C_Check_OkC (dtb_u_u1087) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1087)) (B_dData_dPair.v_secondOf dtb_u_u1087))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1084))))))

# 532 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1082 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1084 = (match dtb_u_u1082 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1086) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1086))
  | Base_dDiag.C_Check_OkC (dtb_u_u1087) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1087)) (B_dData_dPair.v_secondOf dtb_u_u1087))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1084)))

# 542 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1088 : string) (dtb_u_u1089 : string) (dtb_u_u1090 : string) (dtb_u_u1091 : string) (dtb_u_u1092 : string) (dtb_u_u1099 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1100 : string) (dtb_u_u1101 : string) (dtb_u_u1102 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1107 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1110 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1088) dtb_u_u1089) dtb_u_u1090) dtb_u_u1091) dtb_u_u1092) dtb_u_u1099) dtb_u_u1100) dtb_u_u1101) dtb_u_u1102) dtb_u_u1107) in (let dtb_u_u1112 = (match dtb_u_u1110 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1114))
  | Base_dDiag.C_Check_OkC (dtb_u_u1115) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1115)) (B_dData_dPair.v_secondOf dtb_u_u1115))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1112))))))

# 542 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1110 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1112 = (match dtb_u_u1110 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1114))
  | Base_dDiag.C_Check_OkC (dtb_u_u1115) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1115)) (B_dData_dPair.v_secondOf dtb_u_u1115))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1112)))

# 1381 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1161 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1125 : string) (dtb_u_u1126 : string) (dtb_u_u1133 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1134 : string) (dtb_u_u1135 : string) (dtb_u_u1136 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1137 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1138 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1139 : bool) (dtb_u_u1140 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1141 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1133) in (let dtb_u_u1142 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1136)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1137))) in (let dtb_u_u1143 = ((B_dData_dList.v_append dtb_u_u1136) dtb_u_u1137) in (Obj.repr ((fun (dtb_u_u1148 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1151 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1122) dtb_u_u1133) dtb_u_u1134) dtb_u_u1135) dtb_u_u1142) dtb_u_u1148) in (let dtb_u_u1153 = (match dtb_u_u1151 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1155) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1155))
  | Base_dDiag.C_Check_OkC (dtb_u_u1156) -> (match ((v_filterProjectToImports dtb_u_u1141) dtb_u_u1156) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1157; B_dData_dPair.f_Pair_second = dtb_u_u1158 } -> (let dtb_u_u1159 = (((v_missingDepModules dtb_u_u1141) dtb_u_u1158) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1143)) in (let dtb_u_u1160 = (if ((B_dData_dList.v_length dtb_u_u1159) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1159))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1159) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1138 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1133)) ((v_preloadKeepOf dtb_u_u1143) dtb_u_u1158)) dtb_u_u1157) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1161) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1161))
  | Base_dDiag.C_Check_OkC (dtb_u_u1162) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1133) dtb_u_u1162) (((v_materializedDeps dtb_u_u1141) (B_dData_dPair.v_secondOf dtb_u_u1162)) dtb_u_u1136)) (((v_materializedOwn dtb_u_u1141) (B_dData_dPair.v_secondOf dtb_u_u1162)) dtb_u_u1137)) dtb_u_u1138) dtb_u_u1139) dtb_u_u1140) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1163) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1163))
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1164 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1153)))))))))

# 1161 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1141 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1142 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1143 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1151 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1142) _u_ueffTok) in (let dtb_u_u1153 = (match dtb_u_u1151 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1155) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1155))
  | Base_dDiag.C_Check_OkC (dtb_u_u1156) -> (match ((v_filterProjectToImports dtb_u_u1141) dtb_u_u1156) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1157; B_dData_dPair.f_Pair_second = dtb_u_u1158 } -> (let dtb_u_u1159 = (((v_missingDepModules dtb_u_u1141) dtb_u_u1158) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1143)) in (let dtb_u_u1160 = (if ((B_dData_dList.v_length dtb_u_u1159) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1159))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1159) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1143) dtb_u_u1158)) dtb_u_u1157) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1161) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1161))
  | Base_dDiag.C_Check_OkC (dtb_u_u1162) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1162) (((v_materializedDeps dtb_u_u1141) (B_dData_dPair.v_secondOf dtb_u_u1162)) depIfaces)) (((v_materializedOwn dtb_u_u1141) (B_dData_dPair.v_secondOf dtb_u_u1162)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1163) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1163))
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1164 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1153))))))

# 1150 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1150 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1157 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1157 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1192 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1200 : string) (dtb_u_u1201 : string) (dtb_u_u1202 : string) (dtb_u_u1207 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1208 : string) (dtb_u_u1209 : string) (dtb_u_u1210 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1211 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1212 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1213 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1207) in (let dtb_u_u1214 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1210)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1211))) in (let dtb_u_u1215 = ((B_dData_dList.v_append dtb_u_u1210) dtb_u_u1211) in (Obj.repr ((fun (dtb_u_u1220 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1223 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1200) dtb_u_u1207) dtb_u_u1208) dtb_u_u1209) dtb_u_u1214) dtb_u_u1220) in (let dtb_u_u1225 = (match dtb_u_u1223 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1227) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1227))
  | Base_dDiag.C_Check_OkC (dtb_u_u1228) -> (match ((v_filterProjectToImports dtb_u_u1213) dtb_u_u1228) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1229; B_dData_dPair.f_Pair_second = dtb_u_u1230 } -> (let dtb_u_u1231 = (((v_missingDepModules dtb_u_u1213) dtb_u_u1230) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1215)) in (let dtb_u_u1232 = (if ((B_dData_dList.v_length dtb_u_u1231) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1231) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1212 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1207)) ((v_preloadKeepOf dtb_u_u1215) dtb_u_u1230)) dtb_u_u1229) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1233))
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1207) dtb_u_u1234) (((v_materializedDeps dtb_u_u1213) (B_dData_dPair.v_secondOf dtb_u_u1234)) dtb_u_u1210)) (((v_materializedOwn dtb_u_u1213) (B_dData_dPair.v_secondOf dtb_u_u1234)) dtb_u_u1211)) dtb_u_u1212) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1235) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1235))
  | Base_dDiag.C_Check_OkC (dtb_u_u1236) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1236 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1225)))))))))

# 1192 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1213 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1214 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1215 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1223 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1214) _u_ueffTok) in (let dtb_u_u1225 = (match dtb_u_u1223 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1227) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1227))
  | Base_dDiag.C_Check_OkC (dtb_u_u1228) -> (match ((v_filterProjectToImports dtb_u_u1213) dtb_u_u1228) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1229; B_dData_dPair.f_Pair_second = dtb_u_u1230 } -> (let dtb_u_u1231 = (((v_missingDepModules dtb_u_u1213) dtb_u_u1230) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1215)) in (let dtb_u_u1232 = (if ((B_dData_dList.v_length dtb_u_u1231) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1231) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1215) dtb_u_u1230)) dtb_u_u1229) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1233))
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1234) (((v_materializedDeps dtb_u_u1213) (B_dData_dPair.v_secondOf dtb_u_u1234)) depIfaces)) (((v_materializedOwn dtb_u_u1213) (B_dData_dPair.v_secondOf dtb_u_u1234)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1235) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1235))
  | Base_dDiag.C_Check_OkC (dtb_u_u1236) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1236 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1225))))))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1237 : string) (dtb_u_u1238 : string) (dtb_u_u1239 : string) (dtb_u_u1240 : string) (dtb_u_u1241 : string) (dtb_u_u1248 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1249 : string) (dtb_u_u1250 : string) (dtb_u_u1251 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1252 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1260 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1237) dtb_u_u1238) dtb_u_u1239) dtb_u_u1240) dtb_u_u1241) dtb_u_u1248) dtb_u_u1249) dtb_u_u1250) dtb_u_u1251) B_dData_dList.C_List_Nil) dtb_u_u1252) true) dtb_u_u1257) in (let dtb_u_u1262 = (match dtb_u_u1260 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1264) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1264))
  | Base_dDiag.C_Check_OkC (dtb_u_u1265) -> (match (B_dData_dPair.v_secondOf dtb_u_u1265) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1266; B_dData_dPair.f_Pair_second = dtb_u_u1267 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1267) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1268) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1268).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1265); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1270; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1267) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1265); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1267) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1262))))))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1260 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1262 = (match dtb_u_u1260 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1264) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1264))
  | Base_dDiag.C_Check_OkC (dtb_u_u1265) -> (match (B_dData_dPair.v_secondOf dtb_u_u1265) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1266; B_dData_dPair.f_Pair_second = dtb_u_u1267 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1267) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1268) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1268).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1265); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1270; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1267) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1265); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1267) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1262)))

# 1313 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1271 : string) (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1285 : string) (dtb_u_u1286 : bool) (dtb_u_u1287 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1288 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1293 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1296 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1271) dtb_u_u1273) dtb_u_u1274) dtb_u_u1284) (C_CheckTarget_TargetEntry (dtb_u_u1285))) dtb_u_u1287) dtb_u_u1288) dtb_u_u1293) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiag.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1302 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1284) in (let dtb_u_u1303 = (B_dData_dPair.v_secondOf dtb_u_u1301) in (let dtb_u_u1304 = (((v_materializedOwn dtb_u_u1302) dtb_u_u1303) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1288)) in (let dtb_u_u1305 = (((v_materializedDeps dtb_u_u1302) dtb_u_u1303) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1287)) in (match ((((v_dtIncrementalChecked dtb_u_u1284) dtb_u_u1301) dtb_u_u1305) dtb_u_u1304) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (let dtb_u_u1308 = (Base_dDiag.C_Check_ErrC (dtb_u_u1306)) in dtb_u_u1308)
  | Base_dDiag.C_Check_OkC (dtb_u_u1310) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1284) dtb_u_u1285) dtb_u_u1303) ((B_dData_dList.v_append dtb_u_u1287) dtb_u_u1288)) dtb_u_u1310) dtb_u_u1286) B_dData_dList.C_List_Nil)) dtb_u_u1293)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1313 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1296 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiag.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1302 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1303 = (B_dData_dPair.v_secondOf dtb_u_u1301) in (let dtb_u_u1304 = (((v_materializedOwn dtb_u_u1302) dtb_u_u1303) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1305 = (((v_materializedDeps dtb_u_u1302) dtb_u_u1303) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1301) dtb_u_u1305) dtb_u_u1304) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (let dtb_u_u1308 = (Base_dDiag.C_Check_ErrC (dtb_u_u1306)) in dtb_u_u1308)
  | Base_dDiag.C_Check_OkC (dtb_u_u1310) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1303) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1310) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1388 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1392 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__368) -> (Base_dDiag.C_Check_ErrC (dtb__368))
  | Base_dDiag.C_Check_OkC (dtb__369) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__370) -> (Base_dDiag.C_Check_ErrC (dtb__370))
  | Base_dDiag.C_Check_OkC (dtb__371) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__371 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1318 : string) (dtb_u_u1319 : string) (dtb_u_u1320 : string) (dtb_u_u1325 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1326 : string) -> (Obj.repr ((fun (dtb_u_u1331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1334 = ((((((v_dtLoadParts_u_udirect dtb_u_u1318) dtb_u_u1319) dtb_u_u1320) dtb_u_u1325) (C_CheckTarget_TargetEntry (dtb_u_u1326))) dtb_u_u1331) in (let dtb_u_u1336 = (match dtb_u_u1334 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1338) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1338))
  | Base_dDiag.C_Check_OkC (dtb_u_u1339) -> (let dtb_u_u1340 = (B_dData_dPair.v_secondOf dtb_u_u1339) in (let dtb_u_u1341 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1340)) (B_dData_dPair.v_firstOf dtb_u_u1340)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1341)) (fun (dtb_u_u1342 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1326) dtb_u_u1342)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1336))))))

# 1405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1334 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1336 = (match dtb_u_u1334 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1338) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1338))
  | Base_dDiag.C_Check_OkC (dtb_u_u1339) -> (let dtb_u_u1340 = (B_dData_dPair.v_secondOf dtb_u_u1339) in (let dtb_u_u1341 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1340)) (B_dData_dPair.v_firstOf dtb_u_u1340)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1341)) (fun (dtb_u_u1342 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1342)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1336)))

# 1425 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1350 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1351 : string) (dtb_u_u1352 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1353 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1352 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1354) -> (let dtb_u_u1355 = (v_maybeIfaces dtb_u_u1353) in (Obj.repr ((fun (dtb_u_u1360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1363 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1350) (C_CheckTarget_TargetEntry (dtb_u_u1351))) dtb_u_u1354) dtb_u_u1355) dtb_u_u1360) in (let dtb_u_u1365 = (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1367) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1367))
  | Base_dDiag.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1369 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1350) in (let dtb_u_u1370 = (((v_materializedDeps dtb_u_u1369) (B_dData_dPair.v_secondOf dtb_u_u1368)) dtb_u_u1354) in (let dtb_u_u1371 = (((v_materializedOwn dtb_u_u1369) (B_dData_dPair.v_secondOf dtb_u_u1368)) dtb_u_u1355) in (let dtb_u_u1372 = (((((((v_dtIncrementalCheckedCore dtb_u_u1350) dtb_u_u1368) dtb_u_u1370) dtb_u_u1371) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1372 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> (match dtb_u_u1373 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1374; B_dData_dPair.f_Pair_second = dtb_u_u1375 } -> (match dtb_u_u1375 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1376; B_dData_dPair.f_Pair_second = dtb_u_u1377 } -> (match dtb_u_u1376 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1378) -> ((v_testEntryOutcome dtb_u_u1351) (dtb_u_u1378).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1379) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1379))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1365))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1350) dtb_u_u1351)
  | _ -> failwith "DT: impossible branch"
))

# 1425 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1354) -> (let dtb_u_u1355 = (v_maybeIfaces mc3) in (let dtb_u_u1363 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1354) dtb_u_u1355) _u_ueffTok) in (let dtb_u_u1365 = (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1367) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1367))
  | Base_dDiag.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1369 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1370 = (((v_materializedDeps dtb_u_u1369) (B_dData_dPair.v_secondOf dtb_u_u1368)) dtb_u_u1354) in (let dtb_u_u1371 = (((v_materializedOwn dtb_u_u1369) (B_dData_dPair.v_secondOf dtb_u_u1368)) dtb_u_u1355) in (let dtb_u_u1372 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1368) dtb_u_u1370) dtb_u_u1371) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1372 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> (match dtb_u_u1373 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1374; B_dData_dPair.f_Pair_second = dtb_u_u1375 } -> (match dtb_u_u1375 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1376; B_dData_dPair.f_Pair_second = dtb_u_u1377 } -> (match dtb_u_u1376 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1378) -> ((v_testEntryOutcome mc1) (dtb_u_u1378).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1379) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1379))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1365)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1446 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1380 : string) (dtb_u_u1381 : string) (dtb_u_u1382 : string) (dtb_u_u1387 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1388 : t_CheckTarget) (dtb_u_u1389 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1390 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1389) in (Obj.repr ((fun (dtb_u_u1395 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1398 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1395) in (let dtb_u_u1404 = Obj.obj ((match dtb_u_u1388 with
  | C_CheckTarget_TargetEntry (dtb_u_u1406) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1380) dtb_u_u1387) dtb_u_u1406) dtb_u_u1390)
  | C_CheckTarget_TargetModules (dtb_u_u1407) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1380) dtb_u_u1387) dtb_u_u1407) dtb_u_u1390)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1408 = (dtb_u_u1404 dtb_u_u1395) in (match dtb_u_u1408 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiag.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiag.C_Check_OkC (dtb_u_u1413) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1387)) dtb_u_u1413) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1414; B_dData_dPair.f_Pair_second = dtb_u_u1415 } -> (let dtb_u_u1423 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1395) in (let dtb_u_u1425 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1387)) ((v_preloadKeepOf dtb_u_u1389) dtb_u_u1415)) dtb_u_u1414) in dtb_u_u1425))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1446 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1390 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1398 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1404 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1406) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1406) dtb_u_u1390)
  | C_CheckTarget_TargetModules (dtb_u_u1407) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1407) dtb_u_u1390)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1408 = (dtb_u_u1404 _u_ueffTok) in (match dtb_u_u1408 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiag.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiag.C_Check_OkC (dtb_u_u1413) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1413) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1414; B_dData_dPair.f_Pair_second = dtb_u_u1415 } -> (let dtb_u_u1423 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1425 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1415)) dtb_u_u1414) in dtb_u_u1425))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1497 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1429 : string) (dtb_u_u1430 : string) (dtb_u_u1436 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1437 : string) (dtb_u_u1438 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1439 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1440 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1441 : bool) (dtb_u_u1442 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1443 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1436) in (let dtb_u_u1444 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1438)) in (let dtb_u_u1445 = ((B_dData_dList.v_filter (fun (dtb_u_u1471 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1471) = dtb_u_u1443))) dtb_u_u1444) in (let dtb_u_u1446 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1445)) (B_dData_dPair.v_firstOf dtb_u_u1438)) in (let dtb_u_u1447 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1440) in (let dtb_u_u1448 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1440) in (let dtb_u_u1449 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1439) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1449)) (B_dData_dPair.v_secondOf dtb_u_u1449)) dtb_u_u1447) dtb_u_u1448) dtb_u_u1446) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1450) -> (let dtb_u_u1452 = (Base_dDiag.C_Check_ErrC (dtb_u_u1450)) in (Obj.repr ((fun (dtb_u_u1453 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1452))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1454) -> (let dtb_u_u1455 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1439)) (Elab_dTypes.v_dtProgDatas dtb_u_u1454)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1439)) (Elab_dTypes.v_dtProgDefs dtb_u_u1454)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1454).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1454).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1454) } in (let dtb_u_u1456 = ((v_unitOwnersOfModules dtb_u_u1444) dtb_u_u1440) in (let dtb_u_u1457 = { f_CheckedPackage_checkedProgram = dtb_u_u1454; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1438); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1438); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1439); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1454) } in (Obj.repr ((fun (dtb_u_u1462 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1465 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1427) dtb_u_u1428) dtb_u_u1429) dtb_u_u1430) dtb_u_u1436) dtb_u_u1456) (B_dData_dPair.v_firstOf dtb_u_u1438)) dtb_u_u1455) dtb_u_u1441) dtb_u_u1442) dtb_u_u1462) in (let dtb_u_u1467 = (match dtb_u_u1465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1469) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1469))
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1470; B_dData_dPair.f_Pair_second = dtb_u_u1457 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1467))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1497 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1443 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1444 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1445 = ((B_dData_dList.v_filter (fun (dtb_u_u1471 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1471) = dtb_u_u1443))) dtb_u_u1444) in (let dtb_u_u1446 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1445)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1447 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1448 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1449 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1449)) (B_dData_dPair.v_secondOf dtb_u_u1449)) dtb_u_u1447) dtb_u_u1448) dtb_u_u1446) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1450) -> (let dtb_u_u1452 = (Base_dDiag.C_Check_ErrC (dtb_u_u1450)) in dtb_u_u1452)
  | Base_dDiag.C_Check_OkC (dtb_u_u1454) -> (let dtb_u_u1455 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1454)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1454)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1454); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1454).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1454).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1454) } in (let dtb_u_u1456 = ((v_unitOwnersOfModules dtb_u_u1444) ifaces) in (let dtb_u_u1457 = { f_CheckedPackage_checkedProgram = dtb_u_u1454; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1454) } in (let dtb_u_u1465 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1456) (B_dData_dPair.v_firstOf parts)) dtb_u_u1455) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1467 = (match dtb_u_u1465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1469) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1469))
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1470; B_dData_dPair.f_Pair_second = dtb_u_u1457 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1467)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1481 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1472 : string) (dtb_u_u1473 : string) (dtb_u_u1474 : string) (dtb_u_u1475 : string) (dtb_u_u1481 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1482 : string) (dtb_u_u1483 : bool) (dtb_u_u1484 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1492 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1489) in (let dtb_u_u1500 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1472) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) (C_CheckTarget_TargetEntry (dtb_u_u1482))) dtb_u_u1484) dtb_u_u1489) in (let dtb_u_u1506 = Obj.obj ((match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1508) -> (Obj.magic (let dtb_u_u1510 = (Base_dDiag.C_Check_ErrC (dtb_u_u1508)) in (Obj.repr ((fun (dtb_u_u1511 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1510)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1512) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1481)) (B_dData_dPair.v_secondOf dtb_u_u1512)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1484))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1513) -> (Obj.magic (let dtb_u_u1515 = (Base_dDiag.C_Check_ErrC (dtb_u_u1513)) in (Obj.repr ((fun (dtb_u_u1516 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1515)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) dtb_u_u1482) (B_dData_dPair.v_secondOf dtb_u_u1512)) dtb_u_u1517) dtb_u_u1484) dtb_u_u1483) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1518 = (dtb_u_u1506 dtb_u_u1489) in (let dtb_u_u1526 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1489) in (let dtb_u_u1528 = dtb_u_u1518 in dtb_u_u1528))))))))))

# 1481 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1492 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1500 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1506 = Obj.obj ((match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1508) -> (Obj.magic (let dtb_u_u1510 = (Base_dDiag.C_Check_ErrC (dtb_u_u1508)) in (Obj.repr ((fun (dtb_u_u1511 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1510)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1512) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1512)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1513) -> (Obj.magic (let dtb_u_u1515 = (Base_dDiag.C_Check_ErrC (dtb_u_u1513)) in (Obj.repr ((fun (dtb_u_u1516 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1515)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1512)) dtb_u_u1517) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1518 = (dtb_u_u1506 _u_ueffTok) in (let dtb_u_u1526 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1528 = dtb_u_u1518 in dtb_u_u1528)))))))

# 1541 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1530 : string) (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1539 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1540 : string) (dtb_u_u1541 : bool) -> (Obj.repr ((fun (dtb_u_u1546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1549 = ((((((v_dtLoadParts_u_udirect dtb_u_u1530) dtb_u_u1532) dtb_u_u1533) dtb_u_u1539) (C_CheckTarget_TargetEntry (dtb_u_u1540))) dtb_u_u1546) in (match dtb_u_u1549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in dtb_u_u1552)
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (let dtb_u_u1555 = (B_dData_dPair.v_secondOf dtb_u_u1554) in (let dtb_u_u1556 = (B_dData_dPair.v_firstOf dtb_u_u1554) in (let dtb_u_u1557 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1555)) in (let dtb_u_u1558 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1557)) (B_dData_dPair.v_firstOf dtb_u_u1555)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1558) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiag.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiag.C_Check_OkC (dtb_u_u1563) -> (let dtb_u_u1571 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1539) ((v_unitOwnersOfModules dtb_u_u1557) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1555)) dtb_u_u1563) dtb_u_u1541) B_dData_dList.C_List_Nil) dtb_u_u1546) in (let dtb_u_u1573 = (match dtb_u_u1571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1575))
  | Base_dDiag.C_Check_OkC (dtb_u_u1576) -> (let dtb_u_u1577 = ((B_dData_dList.v_append dtb_u_u1556) (Elab_dTypes.v_dtProgWarnings dtb_u_u1563)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1576; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1563; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1555); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1555); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1577 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1573))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1541 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1549 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in dtb_u_u1552)
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (let dtb_u_u1555 = (B_dData_dPair.v_secondOf dtb_u_u1554) in (let dtb_u_u1556 = (B_dData_dPair.v_firstOf dtb_u_u1554) in (let dtb_u_u1557 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1555)) in (let dtb_u_u1558 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1557)) (B_dData_dPair.v_firstOf dtb_u_u1555)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1558) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiag.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiag.C_Check_OkC (dtb_u_u1563) -> (let dtb_u_u1571 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1557) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1555)) dtb_u_u1563) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1573 = (match dtb_u_u1571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1575))
  | Base_dDiag.C_Check_OkC (dtb_u_u1576) -> (let dtb_u_u1577 = ((B_dData_dList.v_append dtb_u_u1556) (Elab_dTypes.v_dtProgWarnings dtb_u_u1563)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1576; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1563; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1555); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1555); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1577 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1573))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1571 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1255 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1583 : string) (dtb_u_u1584 : string) (dtb_u_u1585 : string) (dtb_u_u1590 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1591 : t_CheckTarget) (dtb_u_u1592 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1593 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1598 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1601 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1583) dtb_u_u1584) dtb_u_u1585) dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1593) dtb_u_u1598) in (let dtb_u_u1603 = (match dtb_u_u1601 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1605) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1605))
  | Base_dDiag.C_Check_OkC (dtb_u_u1606) -> (match ((((v_dtIncrementalChecked dtb_u_u1590) dtb_u_u1606) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1590)) (B_dData_dPair.v_secondOf dtb_u_u1606)) dtb_u_u1592)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1590)) (B_dData_dPair.v_secondOf dtb_u_u1606)) dtb_u_u1593)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1607))
  | Base_dDiag.C_Check_OkC (dtb_u_u1608) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1590) { B_dData_dPair.f_Pair_first = (dtb_u_u1608).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1608 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1603))))))

# 1255 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1601 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1603 = (match dtb_u_u1601 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1605) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1605))
  | Base_dDiag.C_Check_OkC (dtb_u_u1606) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1606) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1606)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1606)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1607))
  | Base_dDiag.C_Check_OkC (dtb_u_u1608) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dPair.f_Pair_first = (dtb_u_u1608).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1608 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1603)))

# 1582 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1589 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1612 : string) (dtb_u_u1613 : string) (dtb_u_u1614 : string) (dtb_u_u1619 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1620 : string) -> (Obj.repr ((fun (dtb_u_u1625 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1628 = ((((((v_dtLoad_u_udirect dtb_u_u1612) dtb_u_u1613) dtb_u_u1614) dtb_u_u1619) dtb_u_u1620) dtb_u_u1625) in (let dtb_u_u1630 = (match dtb_u_u1628 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1632) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1632))
  | Base_dDiag.C_Check_OkC (dtb_u_u1633) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1633))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1630))))))

# 1589 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1628 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1630 = (match dtb_u_u1628 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1632) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1632))
  | Base_dDiag.C_Check_OkC (dtb_u_u1633) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1633))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1630)))

# 1600 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1634 : string) (dtb_u_u1635 : string) (dtb_u_u1636 : string) (dtb_u_u1641 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1642 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1647 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1650 = ((((((v_dtLoadParts_u_udirect dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1641) (C_CheckTarget_TargetModules (dtb_u_u1642))) dtb_u_u1647) in (let dtb_u_u1652 = (match dtb_u_u1650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1654) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1654))
  | Base_dDiag.C_Check_OkC (dtb_u_u1655) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1655)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1652))))))

# 1600 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1650 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1652 = (match dtb_u_u1650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1654) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1654))
  | Base_dDiag.C_Check_OkC (dtb_u_u1655) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1655)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1652)))

# 1613 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 144 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__442) -> (Base_dDiag.C_Check_ErrC (dtb__442))
  | Base_dDiag.C_Check_OkC (dtb__443) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__443)) (Elab_dTypes.v_dtProgDefs dtb__443)) (Elab_dTypes.v_dtProgGlobals dtb__443)) with
  | Base_dDiag.C_Check_ErrC (dtb__444) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__444)))
  | Base_dDiag.C_Check_OkC (dtb__445) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__443)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__443)) (Elab_dTypes.v_dtProgDatas dtb__443)) (Elab_dTypes.v_dtProgDefs dtb__443)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1674 : string) (dtb_u_u1675 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1681 = Obj.obj (dtb_u_u1675) in (let dtb_u_u1683 = (dtb_u_u1681 dtb_u_u1680) in (let dtb_u_u1685 = (match dtb_u_u1683 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1687) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1687))
  | Base_dDiag.C_Check_OkC (dtb_u_u1688) -> (let dtb_u_u1689 = (B_dData_dPair.v_secondOf dtb_u_u1688) in (let dtb_u_u1690 = (B_dData_dPair.v_firstOf dtb_u_u1688) in (let dtb_u_u1691 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1689)) (B_dData_dPair.v_firstOf dtb_u_u1689)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1692 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1693 : int) -> dtb_u_u1691))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1694) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1694))
  | Base_dDiag.C_Check_OkC (dtb_u_u1695) -> (let dtb_u_u1696 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1697 = ((B_dData_dList.v_append dtb_u_u1690) (Elab_dTypes.v_dtProgWarnings dtb_u_u1695)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1698 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1695)) (Elab_dTypes.v_dtProgDefs dtb_u_u1695)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1695)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1699) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1699)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1700) -> (let dtb_u_u1701 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1697; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1695; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1689); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1689); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1697 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1685)))))))

# 171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1681 = Obj.obj (loaded) in (let dtb_u_u1683 = (dtb_u_u1681 _u_ueffTok) in (let dtb_u_u1685 = (match dtb_u_u1683 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1687) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1687))
  | Base_dDiag.C_Check_OkC (dtb_u_u1688) -> (let dtb_u_u1689 = (B_dData_dPair.v_secondOf dtb_u_u1688) in (let dtb_u_u1690 = (B_dData_dPair.v_firstOf dtb_u_u1688) in (let dtb_u_u1691 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1689)) (B_dData_dPair.v_firstOf dtb_u_u1689)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1692 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1693 : int) -> dtb_u_u1691))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1694) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1694))
  | Base_dDiag.C_Check_OkC (dtb_u_u1695) -> (let dtb_u_u1696 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1697 = ((B_dData_dList.v_append dtb_u_u1690) (Elab_dTypes.v_dtProgWarnings dtb_u_u1695)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1698 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1695)) (Elab_dTypes.v_dtProgDefs dtb_u_u1695)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1695)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1699) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1699)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1700) -> (let dtb_u_u1701 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1697; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1695; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1689); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1689); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1697 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1685))))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1702 : string) (dtb_u_u1703 : string) (dtb_u_u1704 : string) (dtb_u_u1709 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1710 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1718 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1709)) (((((v_dtLoadParts dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1709) dtb_u_u1710)) dtb_u_u1715) in (let dtb_u_u1720 = ((v_addUnusedWarns dtb_u_u1709) dtb_u_u1718) in dtb_u_u1720))))))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1718 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1720 = ((v_addUnusedWarns ctx) dtb_u_u1718) in dtb_u_u1720)))

# 248 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1722 : string) (dtb_u_u1723 : string) (dtb_u_u1724 : string) (dtb_u_u1729 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1730 : string) -> (Obj.repr ((fun (dtb_u_u1735 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1738 = ((((((v_dtLoadParts_u_udirect dtb_u_u1722) dtb_u_u1723) dtb_u_u1724) dtb_u_u1729) (C_CheckTarget_TargetEntry (dtb_u_u1730))) dtb_u_u1735) in (let dtb_u_u1740 = (match dtb_u_u1738 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1742) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1742))
  | Base_dDiag.C_Check_OkC (dtb_u_u1743) -> (let dtb_u_u1744 = (B_dData_dPair.v_secondOf dtb_u_u1743) in (let dtb_u_u1745 = (B_dData_dPair.v_secondOf dtb_u_u1744) in (let dtb_u_u1746 = ((v_sealOpaqueDecls dtb_u_u1745) (B_dData_dPair.v_firstOf dtb_u_u1744)) in ((((v_checkDeclsWithWarns dtb_u_u1729) dtb_u_u1745) (B_dData_dPair.v_firstOf dtb_u_u1743)) dtb_u_u1746))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1740))))))

# 248 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1738 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1740 = (match dtb_u_u1738 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1742) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1742))
  | Base_dDiag.C_Check_OkC (dtb_u_u1743) -> (let dtb_u_u1744 = (B_dData_dPair.v_secondOf dtb_u_u1743) in (let dtb_u_u1745 = (B_dData_dPair.v_secondOf dtb_u_u1744) in (let dtb_u_u1746 = ((v_sealOpaqueDecls dtb_u_u1745) (B_dData_dPair.v_firstOf dtb_u_u1744)) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1745) (B_dData_dPair.v_firstOf dtb_u_u1743)) dtb_u_u1746))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1740)))

# 881 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 395 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1766 : string) (dtb_u_u1767 : string) (dtb_u_u1768 : string) (dtb_u_u1773 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1774 : string) (dtb_u_u1775 : string) (dtb_u_u1776 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1777 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1776)))) else 0) in (Obj.repr ((fun (dtb_u_u1782 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1785 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1766) dtb_u_u1773) dtb_u_u1774) dtb_u_u1775) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1776)) dtb_u_u1782) in (match dtb_u_u1785 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1786) -> (let dtb_u_u1788 = (Base_dDiag.C_Check_ErrC (dtb_u_u1786)) in dtb_u_u1788)
  | Base_dDiag.C_Check_OkC (dtb_u_u1790) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1773)) dtb_u_u1790) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1791; B_dData_dPair.f_Pair_second = dtb_u_u1792 } -> (let dtb_u_u1793 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1773)) dtb_u_u1792) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1776)) in (let dtb_u_u1794 = (if ((B_dData_dList.v_length dtb_u_u1793) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1793))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1793) = 0) then (let dtb_u_u1796 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1773)) ((v_preloadKeepOf dtb_u_u1776) dtb_u_u1792)) dtb_u_u1791) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1798) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1798))
  | Base_dDiag.C_Check_OkC (dtb_u_u1799) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1773)) (B_dData_dPair.v_secondOf dtb_u_u1799)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1776))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1800) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1800))
  | Base_dDiag.C_Check_OkC (dtb_u_u1801) -> (match ((((v_dtCheckOursParts dtb_u_u1773) dtb_u_u1799) dtb_u_u1801) dtb_u_u1776) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1802) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1802))
  | Base_dDiag.C_Check_OkC (dtb_u_u1803) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1803)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1796) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1766) dtb_u_u1767) dtb_u_u1768) dtb_u_u1773) dtb_u_u1774) dtb_u_u1775)) dtb_u_u1782))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 395 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1777 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1785 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1785 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1786) -> (let dtb_u_u1788 = (Base_dDiag.C_Check_ErrC (dtb_u_u1786)) in dtb_u_u1788)
  | Base_dDiag.C_Check_OkC (dtb_u_u1790) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1790) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1791; B_dData_dPair.f_Pair_second = dtb_u_u1792 } -> (let dtb_u_u1793 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1792) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1794 = (if ((B_dData_dList.v_length dtb_u_u1793) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1793))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1793) = 0) then (let dtb_u_u1796 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1792)) dtb_u_u1791) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1798) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1798))
  | Base_dDiag.C_Check_OkC (dtb_u_u1799) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1799)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1800) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1800))
  | Base_dDiag.C_Check_OkC (dtb_u_u1801) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1799) dtb_u_u1801) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1802) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1802))
  | Base_dDiag.C_Check_OkC (dtb_u_u1803) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1803)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1796) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1244 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1804 : string) (dtb_u_u1805 : string) (dtb_u_u1806 : string) (dtb_u_u1811 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1812 : string) (dtb_u_u1813 : string) -> (Obj.repr ((fun (dtb_u_u1818 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1821 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1804) dtb_u_u1811) dtb_u_u1812) dtb_u_u1813) dtb_u_u1818) in (match dtb_u_u1821 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1822) -> (let dtb_u_u1824 = (Base_dDiag.C_Check_ErrC (dtb_u_u1822)) in dtb_u_u1824)
  | Base_dDiag.C_Check_OkC (dtb_u_u1826) -> (let dtb_u_u1834 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1818) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1811)) (let dtb_u_u1836 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1811)) dtb_u_u1826) in (Obj.repr ((fun (dtb_u_u1837 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1836)))))) dtb_u_u1818))
  | _ -> failwith "DT: impossible branch"
))))))

# 1244 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1821 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1821 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1822) -> (let dtb_u_u1824 = (Base_dDiag.C_Check_ErrC (dtb_u_u1822)) in dtb_u_u1824)
  | Base_dDiag.C_Check_OkC (dtb_u_u1826) -> (let dtb_u_u1834 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1836 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1826) in (Obj.repr ((fun (dtb_u_u1837 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1836)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 286 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1838 : string) (dtb_u_u1839 : string) (dtb_u_u1840 : string) (dtb_u_u1845 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1846 : string) -> (Obj.repr ((fun (dtb_u_u1851 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1854 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1838) dtb_u_u1846) dtb_u_u1851) in (let dtb_u_u1862 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1838) dtb_u_u1839) dtb_u_u1840) dtb_u_u1845) dtb_u_u1846) dtb_u_u1854) dtb_u_u1851) in (let dtb_u_u1864 = (match dtb_u_u1862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1866) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1866))
  | Base_dDiag.C_Check_OkC (dtb_u_u1867) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1867)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1864)))))))

# 286 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1854 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1862 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1854) _u_ueffTok) in (let dtb_u_u1864 = (match dtb_u_u1862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1866) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1866))
  | Base_dDiag.C_Check_OkC (dtb_u_u1867) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1867)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1864))))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1870 : string) (dtb_u_u1875 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1876 : t_CheckTarget) (dtb_u_u1877 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1885 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1868) dtb_u_u1869) dtb_u_u1870) dtb_u_u1875) dtb_u_u1876) dtb_u_u1877) dtb_u_u1882) in (let dtb_u_u1887 = (match dtb_u_u1885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1889) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1889))
  | Base_dDiag.C_Check_OkC (dtb_u_u1890) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1875)) (B_dData_dPair.v_secondOf dtb_u_u1890)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1877))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1891) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1891))
  | Base_dDiag.C_Check_OkC (dtb_u_u1892) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1875) dtb_u_u1890) dtb_u_u1892) dtb_u_u1877)) (fun (dtb_u_u1893 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1875) dtb_u_u1893)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1887))))))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1885 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1887 = (match dtb_u_u1885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1889) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1889))
  | Base_dDiag.C_Check_OkC (dtb_u_u1890) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1890)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1891) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1891))
  | Base_dDiag.C_Check_OkC (dtb_u_u1892) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1890) dtb_u_u1892) ifaces)) (fun (dtb_u_u1893 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1893)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1887)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__490; f_CheckedPackage_checkedModules = dtb__491; f_CheckedPackage_checkedEntryDecls = dtb__492; f_CheckedPackage_checkedInherited = dtb__493; f_CheckedPackage_checkedWarnings = dtb__494 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__495; f_CheckedPackage_checkedModules = dtb__496; f_CheckedPackage_checkedEntryDecls = dtb__497; f_CheckedPackage_checkedInherited = dtb__498; f_CheckedPackage_checkedWarnings = dtb__499 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__500; f_CheckedPackage_checkedModules = dtb__501; f_CheckedPackage_checkedEntryDecls = dtb__502; f_CheckedPackage_checkedInherited = dtb__503; f_CheckedPackage_checkedWarnings = dtb__504 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__505; f_CheckedPackage_checkedModules = dtb__506; f_CheckedPackage_checkedEntryDecls = dtb__507; f_CheckedPackage_checkedInherited = dtb__508; f_CheckedPackage_checkedWarnings = dtb__509 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__510; f_CheckedPackage_checkedModules = dtb__511; f_CheckedPackage_checkedEntryDecls = dtb__512; f_CheckedPackage_checkedInherited = dtb__513; f_CheckedPackage_checkedWarnings = dtb__514 } -> dtb__514
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__515; f_GenMeta_genMetaName = dtb__516; f_GenMeta_genMetaKind = dtb__517 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 565 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__518; f_GenMeta_genMetaName = dtb__519; f_GenMeta_genMetaKind = dtb__520 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__521; f_GenMeta_genMetaName = dtb__522; f_GenMeta_genMetaKind = dtb__523 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 961 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__524; f_AuxCache_auxCacheDecls = dtb__525; f_AuxCache_auxCacheStart = dtb__526; f_AuxCache_auxCacheDepCps = dtb__527; f_AuxCache_auxCacheCleanCps = dtb__528 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 962 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__529; f_AuxCache_auxCacheDecls = dtb__530; f_AuxCache_auxCacheStart = dtb__531; f_AuxCache_auxCacheDepCps = dtb__532; f_AuxCache_auxCacheCleanCps = dtb__533 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 963 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__534; f_AuxCache_auxCacheDecls = dtb__535; f_AuxCache_auxCacheStart = dtb__536; f_AuxCache_auxCacheDepCps = dtb__537; f_AuxCache_auxCacheCleanCps = dtb__538 } -> dtb__536
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__539; f_AuxCache_auxCacheDecls = dtb__540; f_AuxCache_auxCacheStart = dtb__541; f_AuxCache_auxCacheDepCps = dtb__542; f_AuxCache_auxCacheCleanCps = dtb__543 } -> dtb__542
  | _ -> failwith "DT: impossible branch"
))

# 965 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__544; f_AuxCache_auxCacheDecls = dtb__545; f_AuxCache_auxCacheStart = dtb__546; f_AuxCache_auxCacheDepCps = dtb__547; f_AuxCache_auxCacheCleanCps = dtb__548 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 998 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__549; f_DtIncrSetup_dsStartGlobals = dtb__550; f_DtIncrSetup_dsTermRecords = dtb__551; f_DtIncrSetup_dsPrepared = dtb__552; f_DtIncrSetup_dsDecls = dtb__553; f_DtIncrSetup_dsWarns = dtb__554; f_DtIncrSetup_dsDepCps = dtb__555; f_DtIncrSetup_dsCleanCps = dtb__556; f_DtIncrSetup_dsNext = dtb__557 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 999 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__558; f_DtIncrSetup_dsStartGlobals = dtb__559; f_DtIncrSetup_dsTermRecords = dtb__560; f_DtIncrSetup_dsPrepared = dtb__561; f_DtIncrSetup_dsDecls = dtb__562; f_DtIncrSetup_dsWarns = dtb__563; f_DtIncrSetup_dsDepCps = dtb__564; f_DtIncrSetup_dsCleanCps = dtb__565; f_DtIncrSetup_dsNext = dtb__566 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 1000 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__567; f_DtIncrSetup_dsStartGlobals = dtb__568; f_DtIncrSetup_dsTermRecords = dtb__569; f_DtIncrSetup_dsPrepared = dtb__570; f_DtIncrSetup_dsDecls = dtb__571; f_DtIncrSetup_dsWarns = dtb__572; f_DtIncrSetup_dsDepCps = dtb__573; f_DtIncrSetup_dsCleanCps = dtb__574; f_DtIncrSetup_dsNext = dtb__575 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__576; f_DtIncrSetup_dsStartGlobals = dtb__577; f_DtIncrSetup_dsTermRecords = dtb__578; f_DtIncrSetup_dsPrepared = dtb__579; f_DtIncrSetup_dsDecls = dtb__580; f_DtIncrSetup_dsWarns = dtb__581; f_DtIncrSetup_dsDepCps = dtb__582; f_DtIncrSetup_dsCleanCps = dtb__583; f_DtIncrSetup_dsNext = dtb__584 } -> dtb__579
  | _ -> failwith "DT: impossible branch"
))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__585; f_DtIncrSetup_dsStartGlobals = dtb__586; f_DtIncrSetup_dsTermRecords = dtb__587; f_DtIncrSetup_dsPrepared = dtb__588; f_DtIncrSetup_dsDecls = dtb__589; f_DtIncrSetup_dsWarns = dtb__590; f_DtIncrSetup_dsDepCps = dtb__591; f_DtIncrSetup_dsCleanCps = dtb__592; f_DtIncrSetup_dsNext = dtb__593 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__594; f_DtIncrSetup_dsStartGlobals = dtb__595; f_DtIncrSetup_dsTermRecords = dtb__596; f_DtIncrSetup_dsPrepared = dtb__597; f_DtIncrSetup_dsDecls = dtb__598; f_DtIncrSetup_dsWarns = dtb__599; f_DtIncrSetup_dsDepCps = dtb__600; f_DtIncrSetup_dsCleanCps = dtb__601; f_DtIncrSetup_dsNext = dtb__602 } -> dtb__599
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__603; f_DtIncrSetup_dsStartGlobals = dtb__604; f_DtIncrSetup_dsTermRecords = dtb__605; f_DtIncrSetup_dsPrepared = dtb__606; f_DtIncrSetup_dsDecls = dtb__607; f_DtIncrSetup_dsWarns = dtb__608; f_DtIncrSetup_dsDepCps = dtb__609; f_DtIncrSetup_dsCleanCps = dtb__610; f_DtIncrSetup_dsNext = dtb__611 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 1005 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__612; f_DtIncrSetup_dsStartGlobals = dtb__613; f_DtIncrSetup_dsTermRecords = dtb__614; f_DtIncrSetup_dsPrepared = dtb__615; f_DtIncrSetup_dsDecls = dtb__616; f_DtIncrSetup_dsWarns = dtb__617; f_DtIncrSetup_dsDepCps = dtb__618; f_DtIncrSetup_dsCleanCps = dtb__619; f_DtIncrSetup_dsNext = dtb__620 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__621; f_DtIncrSetup_dsStartGlobals = dtb__622; f_DtIncrSetup_dsTermRecords = dtb__623; f_DtIncrSetup_dsPrepared = dtb__624; f_DtIncrSetup_dsDecls = dtb__625; f_DtIncrSetup_dsWarns = dtb__626; f_DtIncrSetup_dsDepCps = dtb__627; f_DtIncrSetup_dsCleanCps = dtb__628; f_DtIncrSetup_dsNext = dtb__629 } -> dtb__629
  | _ -> failwith "DT: impossible branch"
))
