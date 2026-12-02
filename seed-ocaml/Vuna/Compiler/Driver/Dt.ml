open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 87 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntry (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__2) -> "check-lib"
  | C_CheckTarget_TargetEntry (dtb__3) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Driver/Dt.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 105 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dPair.v_firstOf parts)) (B_dData_dPair.v_secondOf parts)))

# 109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : string) -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u9) dtb_u_u16) dtb_u_u17) dtb_u_u23) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u34)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28)))))))

# 109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u34)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28))))

# 134 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u36 : string) (dtb_u_u37 : string) (dtb_u_u38 : string) (dtb_u_u43 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u44 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u49) in (let dtb_u_u58 = Obj.obj ((match dtb_u_u44 with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject dtb_u_u36) dtb_u_u43) dtb_u_u60)
  | C_CheckTarget_TargetModules (dtb_u_u61) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u36) dtb_u_u43) dtb_u_u61)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u62 = (dtb_u_u58 dtb_u_u49) in (match dtb_u_u62 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u63) -> (let dtb_u_u65 = (Base_dDiag.C_Check_ErrC (dtb_u_u63)) in dtb_u_u65)
  | Base_dDiag.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u75 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u49) in (let dtb_u_u77 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u43)) dtb_u_u67) in dtb_u_u77))
  | _ -> failwith "DT: impossible branch"
))))))))

# 134 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u58 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u60)
  | C_CheckTarget_TargetModules (dtb_u_u61) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u61)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u62 = (dtb_u_u58 _u_ueffTok) in (match dtb_u_u62 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u63) -> (let dtb_u_u65 = (Base_dDiag.C_Check_ErrC (dtb_u_u63)) in dtb_u_u65)
  | Base_dDiag.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u75 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u77 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u67) in dtb_u_u77))
  | _ -> failwith "DT: impossible branch"
)))))

# 242 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 245 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | Frontend_dAst.C_Decl_DSig (dtb__22, dtb__23, dtb__24, dtb__25) -> (if (dtb__22 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__24)) else ((v_opaqueSigType mc0) dtb__21))
  | _ -> ((v_opaqueSigType mc0) dtb__21)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> dtb__26
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 222 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | Frontend_dAst.C_Decl_DFun (dtb__29, dtb__30, dtb__31, dtb__32) -> (if ((B_dData_dList.v_memName dtb__29) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__27, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28))) dtb__29), ((v_sealAbstractAfter dtb__28) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__27, ((v_sealAbstractAfter dtb__28) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__27, ((v_sealAbstractAfter dtb__28) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 208 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 281 "Vuna/Compiler/Driver/Dt.vuna"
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

# 274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u121 : string) (dtb_u_u122 : string) (dtb_u_u123 : string) (dtb_u_u128 : string) -> (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u121) dtb_u_u128) dtb_u_u133) in (let dtb_u_u138 = ((v_dtSourceHasModuleHeader dtb_u_u128) dtb_u_u136) in dtb_u_u138))))))

# 274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u138 = ((v_dtSourceHasModuleHeader path) dtb_u_u136) in dtb_u_u138)))

# 303 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u140 : string) (dtb_u_u141 : string) (dtb_u_u142 : string) (dtb_u_u147 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u148 : string) -> (Obj.repr ((fun (dtb_u_u153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u156 = ((((((v_dtLoadParts_u_udirect dtb_u_u140) dtb_u_u141) dtb_u_u142) dtb_u_u147) (C_CheckTarget_TargetEntry (dtb_u_u148))) dtb_u_u153) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u160))
  | Base_dDiag.C_Check_OkC (dtb_u_u161) -> (let dtb_u_u162 = (B_dData_dPair.v_secondOf dtb_u_u161) in (let dtb_u_u163 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u162)) (B_dData_dPair.v_firstOf dtb_u_u162)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u163)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158))))))

# 303 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u156 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u160))
  | Base_dDiag.C_Check_OkC (dtb_u_u161) -> (let dtb_u_u162 = (B_dData_dPair.v_secondOf dtb_u_u161) in (let dtb_u_u163 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u162)) (B_dData_dPair.v_firstOf dtb_u_u162)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u163)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158)))

# 371 "Vuna/Compiler/Driver/Dt.vuna"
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

# 371 "Vuna/Compiler/Driver/Dt.vuna"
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

# 392 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__57) <> mc0) then (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__57)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__57), (((v_missingDepModules mc0) dtb__58) mc2))) else (((v_missingDepModules mc0) dtb__58) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Driver/Dt.vuna"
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

# 644 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__65, ((v_buildPi dtb__66) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 623 "Vuna/Compiler/Driver/Dt.vuna"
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

# 658 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((Elab_dTypes.v_dtDefName dtb__79) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__79)) else ((v_findDtDef mc0) dtb__80))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u229 : string) (dtb_u_u230 : string) (dtb_u_u231 : string) (dtb_u_u236 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u237 : string) -> (Obj.repr ((fun (dtb_u_u242 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u245 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u229) dtb_u_u236) "<repl>") dtb_u_u237) dtb_u_u242) in (let dtb_u_u247 = (match dtb_u_u245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u249) -> (Base_dDiag.C_Check_ErrC (dtb_u_u249))
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u236)) dtb_u_u250) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u251) -> (Base_dDiag.C_Check_ErrC (dtb_u_u251))
  | Base_dDiag.C_Check_OkC (dtb_u_u252) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u252))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u247))))))

# 663 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u245 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u247 = (match dtb_u_u245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u249) -> (Base_dDiag.C_Check_ErrC (dtb_u_u249))
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u250) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u251) -> (Base_dDiag.C_Check_ErrC (dtb_u_u251))
  | Base_dDiag.C_Check_OkC (dtb_u_u252) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u252))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u247)))

# 677 "Vuna/Compiler/Driver/Dt.vuna"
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

# 677 "Vuna/Compiler/Driver/Dt.vuna"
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

# 721 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (let cand = (if (dtb__95 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__95)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__96) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 730 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__97).f_GenMeta_genMetaId) (dtb__97).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__98) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (Core_dTerm.C_Term_TPi ((dtb__99).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__99).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__100) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__102)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 747 "Vuna/Compiler/Driver/Dt.vuna"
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
# 763 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (v_metaIdsOf dtb__129)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 767 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__132)) (v_metaIdsOfArgs dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 771 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__134; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__135; Core_dTerm.f_CaseAlt_caseAltBody = dtb__136 } -> (v_metaIdsOf dtb__136)
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (if ((Elab_dMeta.v_memMetaId dtb__137) dtb__138) then (v_dedupInts dtb__138) else (B_dData_dList.C_List__x58__x58_ (dtb__137, (v_dedupInts dtb__138))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 811 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__139) -> (mc0 = dtb__139)
  | Core_dTerm.C_Term_TApp (dtb__140, dtb__141, dtb__142) -> ((v_headIsMeta mc0) dtb__140)
  | _ -> false
))

# 816 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__143, dtb__144, dtb__145) -> (1 + (v_spineLen dtb__143))
  | _ -> 0
))

# 808 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 820 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 779 "Vuna/Compiler/Driver/Dt.vuna"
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
# 796 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> ((v_maxMetaArity mc0) dtb__171)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 800 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__172 with
  | { B_dData_dPair.f_Pair_first = dtb__174; B_dData_dPair.f_Pair_second = dtb__175 } -> ((v_imax ((v_maxMetaArity mc0) dtb__174)) ((v_maxMetaArityArgs mc0) dtb__173))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 804 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__176))) ((v_maxMetaArityAlts mc0) dtb__177))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__178) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__178; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__179) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 823 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (1 + (v_listLen dtb__181))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 615 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__182 with
  | Frontend_dAst.C_Decl_DFun (dtb__184, dtb__185, dtb__186, dtb__187) -> (if (dtb__184 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__185))) else ((v_findArity mc0) dtb__183))
  | _ -> ((v_findArity mc0) dtb__183)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 607 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (match ((v_findArity dtb__188) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__188; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__189) mc1)) (fun (more : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__188; B_dData_dPair.f_Pair_second = dtb__190 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 648 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match ((v_findDtDef dtb__191) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__191))
  | B_dData_dMaybe.C_Maybe_Just (dtb__193) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__193))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__192) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__191; B_dData_dPair.f_Pair_second = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Driver/Dt.vuna"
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

# 574 "Vuna/Compiler/Driver/Dt.vuna"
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

# 828 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u500 : string) (dtb_u_u501 : string) (dtb_u_u502 : string) (dtb_u_u507 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u508 : string) (dtb_u_u509 : string) -> (Obj.repr ((fun (dtb_u_u514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u517 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u500) dtb_u_u507) dtb_u_u508) dtb_u_u509) dtb_u_u514) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u507)) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u524)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519))))))

# 828 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u517 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u524)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519)))

# 842 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u525 : string) (dtb_u_u526 : string) (dtb_u_u527 : string) (dtb_u_u532 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u533 : string) (dtb_u_u534 : string) -> (Obj.repr ((fun (dtb_u_u539 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u542 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u525) dtb_u_u532) dtb_u_u533) dtb_u_u534) dtb_u_u539) in (let dtb_u_u544 = (match dtb_u_u542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u546) -> (Base_dDiag.C_Check_ErrC (dtb_u_u546))
  | Base_dDiag.C_Check_OkC (dtb_u_u547) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u532)) dtb_u_u547) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u548) -> (Base_dDiag.C_Check_ErrC (dtb_u_u548))
  | Base_dDiag.C_Check_OkC (dtb_u_u549) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u549)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u544))))))

# 842 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u542 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u544 = (match dtb_u_u542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u546) -> (Base_dDiag.C_Check_ErrC (dtb_u_u546))
  | Base_dDiag.C_Check_OkC (dtb_u_u547) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u547) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u548) -> (Base_dDiag.C_Check_ErrC (dtb_u_u548))
  | Base_dDiag.C_Check_OkC (dtb_u_u549) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u549)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u544)))

# 856 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 860 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> (match dtb__228 with
  | Frontend_dAst.C_Decl_DFun (dtb__230, dtb__231, dtb__232, dtb__233) -> (if (dtb__230 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb__229); B_dData_dPair.f_Pair_second = dtb__232 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 327 "Vuna/Compiler/Driver/Dt.vuna"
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

# 327 "Vuna/Compiler/Driver/Dt.vuna"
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

# 346 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u587 : string) (dtb_u_u588 : string) (dtb_u_u589 : string) (dtb_u_u594 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u595 : string) (dtb_u_u596 : string) -> (Obj.repr ((fun (dtb_u_u601 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u604 = (((((((v_replProgramFull_u_udirect dtb_u_u587) dtb_u_u588) dtb_u_u589) dtb_u_u594) dtb_u_u595) dtb_u_u596) dtb_u_u601) in (let dtb_u_u606 = (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u608) -> (Base_dDiag.C_Check_ErrC (dtb_u_u608))
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u609)) (B_dData_dPair.v_secondOf dtb_u_u609))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606))))))

# 346 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u604 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u606 = (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u608) -> (Base_dDiag.C_Check_ErrC (dtb_u_u608))
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u609)) (B_dData_dPair.v_secondOf dtb_u_u609))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606)))

# 359 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u610 : string) (dtb_u_u611 : string) (dtb_u_u612 : string) (dtb_u_u617 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u618 : string) (dtb_u_u619 : string) -> (Obj.repr ((fun (dtb_u_u624 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u627 = (((((((v_replProgramFull_u_udirect dtb_u_u610) dtb_u_u611) dtb_u_u612) dtb_u_u617) dtb_u_u618) dtb_u_u619) dtb_u_u624) in (let dtb_u_u629 = (match dtb_u_u627 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u631) -> (Base_dDiag.C_Check_ErrC (dtb_u_u631))
  | Base_dDiag.C_Check_OkC (dtb_u_u632) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u632)) (B_dData_dPair.v_secondOf dtb_u_u632))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u629))))))

# 359 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u627 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u629 = (match dtb_u_u627 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u631) -> (Base_dDiag.C_Check_ErrC (dtb_u_u631))
  | Base_dDiag.C_Check_OkC (dtb_u_u632) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u632)) (B_dData_dPair.v_secondOf dtb_u_u632))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u629)))

# 880 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 877 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 951 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__252; B_dData_dPair.f_Pair_second = dtb__253 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__253)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__252) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 973 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleIface) -> (String.concat "" [(Driver_dIface.v_miNameOf m); ":"; (Driver_dIface.v_miIfaceHashOf m)]))

# 976 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 981 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> (if ((dtb__254).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__254)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (Base_dDiag.C_Check_OkC ((dtb__255).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1014 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dPair.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (Base_dDiag.C_Check_OkC ((dtb__259).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (dtb__258).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_miCachedOf) cleanIfaces)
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

# 1081 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__260))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1087 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1145 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Lowering_dEnv.v_mkLwEnv allDatas) defs) globals) "")) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerUnitOf env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) unitDatas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Lowering_dEnv.v_lwEnvShared env)) unitIr)))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))))))

# 1100 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1126 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDatas = (Elab_dTypes.v_dtProgDatas prog) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) newDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache }))))))))

# 1065 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf resolved))) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 985 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (Base_dDiag.C_Check_OkC (dtb__261))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1278 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1283 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (if ((Driver_dIface.v_miNameOf dtb__262) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__262)) else ((v_findModuleIface mc0) dtb__263))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1288 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_miCachedOf dtb__264))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1294 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u798 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u799 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u800 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u798) dtb_u_u799) extraDefLocs)) _u_ueffTok)))))

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u801 : string) (dtb_u_u802 : string) (dtb_u_u803 : string) (dtb_u_u804 : string) (dtb_u_u810 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u811 : string) (dtb_u_u812 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u813 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u814 : t_CheckedPackage) (dtb_u_u815 : bool) (dtb_u_u816 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u817 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u812)) in (let dtb_u_u818 = ((v_unitOwnersOfModules dtb_u_u817) dtb_u_u813) in (Obj.repr ((fun (dtb_u_u823 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u826 = (((((((((((v_splitGenerate_u_udirect dtb_u_u801) dtb_u_u802) dtb_u_u803) dtb_u_u804) dtb_u_u810) dtb_u_u818) (B_dData_dPair.v_firstOf dtb_u_u812)) (dtb_u_u814).f_CheckedPackage_checkedProgram) dtb_u_u815) dtb_u_u816) dtb_u_u823) in (let dtb_u_u828 = (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u830) -> (Base_dDiag.C_Check_ErrC (dtb_u_u830))
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u831; B_dData_dPair.f_Pair_second = dtb_u_u814 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u828))))))))

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u817 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u818 = ((v_unitOwnersOfModules dtb_u_u817) ifaces) in (let dtb_u_u826 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u818) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u828 = (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u830) -> (Base_dDiag.C_Check_ErrC (dtb_u_u830))
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u831; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u828)))))

# 1344 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1353 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__269)) + (v_importsEdgeCount dtb__270))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1357 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__271) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__272) else (match ((Loader_dModules.v_findModule mc1) dtb__271) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__271, mc2))) dtb__272)
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__271, mc2))) ((B_dData_dList.v_append dtb__272) (v_importsOfModuleNames dtb__273)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1369 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__274; Loader_dModules.f_Project_projectEntryImports = dtb__275; Loader_dModules.f_Project_projectImplicitImports = dtb__276; Loader_dModules.f_Project_projectModules = dtb__277; Loader_dModules.f_Project_projectEntryPkg = dtb__278; Loader_dModules.f_Project_projectEntryFixities = dtb__279; Loader_dModules.f_Project_projectEntryName = dtb__280; Loader_dModules.f_Project_projectEntryModule = dtb__281; Loader_dModules.f_Project_projectEntryFacts = dtb__282 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__275) dtb__276)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__277)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__277) starts)) dtb__277) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__277) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__274; Loader_dModules.f_Project_projectEntryImports = dtb__275; Loader_dModules.f_Project_projectImplicitImports = dtb__276; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__278; Loader_dModules.f_Project_projectEntryFixities = dtb__279; Loader_dModules.f_Project_projectEntryName = dtb__280; Loader_dModules.f_Project_projectEntryModule = dtb__281; Loader_dModules.f_Project_projectEntryFacts = dtb__282 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1379 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 928 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u866 : string) (dtb_u_u867 : string) (dtb_u_u868 : string) (dtb_u_u873 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u874 : t_CheckTarget) (dtb_u_u875 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u876 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u877 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u875)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u876))) in (let dtb_u_u878 = ((B_dData_dList.v_append dtb_u_u875) dtb_u_u876) in (Obj.repr ((fun (dtb_u_u883 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u886 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u883) in (let dtb_u_u892 = Obj.obj ((match dtb_u_u874 with
  | C_CheckTarget_TargetEntry (dtb_u_u894) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u866) dtb_u_u873) dtb_u_u894) dtb_u_u877)
  | C_CheckTarget_TargetModules (dtb_u_u895) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u866) dtb_u_u873) dtb_u_u895) dtb_u_u877)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u896 = (dtb_u_u892 dtb_u_u883) in (match dtb_u_u896 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u897) -> (let dtb_u_u899 = (Base_dDiag.C_Check_ErrC (dtb_u_u897)) in dtb_u_u899)
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u873)) dtb_u_u901) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u902; B_dData_dPair.f_Pair_second = dtb_u_u903 } -> (let dtb_u_u911 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u883) in (let dtb_u_u913 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u873)) ((v_preloadKeepOf dtb_u_u878) dtb_u_u903)) dtb_u_u902) in dtb_u_u913))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 928 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u877 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u878 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u886 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u892 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u894) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u894) dtb_u_u877)
  | C_CheckTarget_TargetModules (dtb_u_u895) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u895) dtb_u_u877)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u896 = (dtb_u_u892 _u_ueffTok) in (match dtb_u_u896 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u897) -> (let dtb_u_u899 = (Base_dDiag.C_Check_ErrC (dtb_u_u897)) in dtb_u_u899)
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u901) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u902; B_dData_dPair.f_Pair_second = dtb_u_u903 } -> (let dtb_u_u911 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u913 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u878) dtb_u_u903)) dtb_u_u902) in dtb_u_u913))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1383 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) depNames))) ifaces)))

# 474 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u921 : string) (dtb_u_u922 : string) (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : string) (dtb_u_u932 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u933 : string) (dtb_u_u934 : string) (dtb_u_u935 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u936 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u937 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u935)))) else 0) in (let dtb_u_u938 = (String.concat "" [dtb_u_u933; "\n"; v_replExprName; " = "; dtb_u_u934; "\n"]) in (Obj.repr ((fun (dtb_u_u943 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u946 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u921) dtb_u_u932) "<repl>") dtb_u_u938) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u935)) dtb_u_u943) in (match dtb_u_u946 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u947) -> (let dtb_u_u949 = (Base_dDiag.C_Check_ErrC (dtb_u_u947)) in dtb_u_u949)
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u932)) dtb_u_u951) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u952; B_dData_dPair.f_Pair_second = dtb_u_u953 } -> (let dtb_u_u954 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u932)) dtb_u_u953) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u935)) in (let dtb_u_u955 = (if ((B_dData_dList.v_length dtb_u_u954) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u954))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u954) = 0) then (let dtb_u_u957 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u932)) ((v_preloadKeepOf dtb_u_u935) dtb_u_u953)) dtb_u_u952) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u959) -> (Base_dDiag.C_Check_ErrC (dtb_u_u959))
  | Base_dDiag.C_Check_OkC (dtb_u_u960) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u932)) (B_dData_dPair.v_secondOf dtb_u_u960)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u935))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u961) -> (Base_dDiag.C_Check_ErrC (dtb_u_u961))
  | Base_dDiag.C_Check_OkC (dtb_u_u962) -> (let dtb_u_u963 = (B_dData_dPair.v_secondOf dtb_u_u960) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u962)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u932)) dtb_u_u962) dtb_u_u963) dtb_u_u935) dtb_u_u936))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u957) else (let dtb_u_u971 = (((((((v_replProgramFull_u_udirect dtb_u_u921) dtb_u_u922) dtb_u_u923) dtb_u_u932) dtb_u_u933) dtb_u_u934) dtb_u_u943) in (let dtb_u_u973 = (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u975) -> (Base_dDiag.C_Check_ErrC (dtb_u_u975))
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u976; B_dData_dPair.f_Pair_second = dtb_u_u936 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u973)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 474 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u937 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u938 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u946 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u938) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u946 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u947) -> (let dtb_u_u949 = (Base_dDiag.C_Check_ErrC (dtb_u_u947)) in dtb_u_u949)
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u951) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u952; B_dData_dPair.f_Pair_second = dtb_u_u953 } -> (let dtb_u_u954 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u953) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u955 = (if ((B_dData_dList.v_length dtb_u_u954) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u954))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u954) = 0) then (let dtb_u_u957 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u953)) dtb_u_u952) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u959) -> (Base_dDiag.C_Check_ErrC (dtb_u_u959))
  | Base_dDiag.C_Check_OkC (dtb_u_u960) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u960)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u961) -> (Base_dDiag.C_Check_ErrC (dtb_u_u961))
  | Base_dDiag.C_Check_OkC (dtb_u_u962) -> (let dtb_u_u963 = (B_dData_dPair.v_secondOf dtb_u_u960) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u962)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u962) dtb_u_u963) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u957) else (let dtb_u_u971 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u973 = (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u975) -> (Base_dDiag.C_Check_ErrC (dtb_u_u975))
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u976; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u973)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u979 : string) (dtb_u_u980 : string) (dtb_u_u981 : string) (dtb_u_u988 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u989 : string) (dtb_u_u990 : string) (dtb_u_u991 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u996 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u999 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u977) dtb_u_u978) dtb_u_u979) dtb_u_u980) dtb_u_u981) dtb_u_u988) dtb_u_u989) dtb_u_u990) dtb_u_u991) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u996) in (let dtb_u_u1001 = (match dtb_u_u999 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1003))
  | Base_dDiag.C_Check_OkC (dtb_u_u1004) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1004)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001))))))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u999 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1001 = (match dtb_u_u999 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1003))
  | Base_dDiag.C_Check_OkC (dtb_u_u1004) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1004)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001)))

# 511 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1007 : string) (dtb_u_u1008 : string) (dtb_u_u1009 : string) (dtb_u_u1016 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1017 : string) (dtb_u_u1018 : string) (dtb_u_u1019 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1020 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1025 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1028 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1005) dtb_u_u1006) dtb_u_u1007) dtb_u_u1008) dtb_u_u1009) dtb_u_u1016) dtb_u_u1017) dtb_u_u1018) dtb_u_u1019) dtb_u_u1020) dtb_u_u1025) in (let dtb_u_u1030 = (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1033))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1033))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1034) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1034))
  | Base_dDiag.C_Check_OkC (dtb_u_u1035) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1035; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1033) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1030))))))

# 511 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1028 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1030 = (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1033))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1033))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1034) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1034))
  | Base_dDiag.C_Check_OkC (dtb_u_u1035) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1035; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1033) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1030)))

# 524 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1036 : string) (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1039 : string) (dtb_u_u1040 : string) (dtb_u_u1047 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1048 : string) (dtb_u_u1049 : string) (dtb_u_u1050 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1051 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1056 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1059 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1036) dtb_u_u1037) dtb_u_u1038) dtb_u_u1039) dtb_u_u1040) dtb_u_u1047) dtb_u_u1048) dtb_u_u1049) dtb_u_u1050) dtb_u_u1051) dtb_u_u1056) in (let dtb_u_u1061 = (match dtb_u_u1059 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1064))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1064))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1065) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1065))
  | Base_dDiag.C_Check_OkC (dtb_u_u1066) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1066; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1064) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1061))))))

# 524 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1059 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1061 = (match dtb_u_u1059 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1064))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1064))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1065) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1065))
  | Base_dDiag.C_Check_OkC (dtb_u_u1066) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1066; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1064) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1061)))

# 537 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1071 : string) (dtb_u_u1078 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1079 : string) (dtb_u_u1080 : string) (dtb_u_u1081 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1086 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1089 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1067) dtb_u_u1068) dtb_u_u1069) dtb_u_u1070) dtb_u_u1071) dtb_u_u1078) dtb_u_u1079) dtb_u_u1080) dtb_u_u1081) dtb_u_u1086) in (let dtb_u_u1091 = (match dtb_u_u1089 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1094)) (B_dData_dPair.v_secondOf dtb_u_u1094))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1091))))))

# 537 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1089 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1091 = (match dtb_u_u1089 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1094)) (B_dData_dPair.v_secondOf dtb_u_u1094))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1091)))

# 547 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1097 : string) (dtb_u_u1098 : string) (dtb_u_u1099 : string) (dtb_u_u1106 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1107 : string) (dtb_u_u1108 : string) (dtb_u_u1109 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1117 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1095) dtb_u_u1096) dtb_u_u1097) dtb_u_u1098) dtb_u_u1099) dtb_u_u1106) dtb_u_u1107) dtb_u_u1108) dtb_u_u1109) dtb_u_u1114) in (let dtb_u_u1119 = (match dtb_u_u1117 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiag.C_Check_OkC (dtb_u_u1122) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1122)) (B_dData_dPair.v_secondOf dtb_u_u1122))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1119))))))

# 547 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1117 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1119 = (match dtb_u_u1117 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiag.C_Check_OkC (dtb_u_u1122) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1122)) (B_dData_dPair.v_secondOf dtb_u_u1122))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1119)))

# 1389 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ourNames))) ifaces)))

# 1169 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1129 : string) (dtb_u_u1130 : string) (dtb_u_u1131 : string) (dtb_u_u1132 : string) (dtb_u_u1133 : string) (dtb_u_u1140 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1144 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1145 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1146 : bool) (dtb_u_u1147 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1148 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1140) in (let dtb_u_u1149 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1143)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1144))) in (let dtb_u_u1150 = ((B_dData_dList.v_append dtb_u_u1143) dtb_u_u1144) in (Obj.repr ((fun (dtb_u_u1155 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1158 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1129) dtb_u_u1140) dtb_u_u1141) dtb_u_u1142) dtb_u_u1149) dtb_u_u1155) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> (match ((v_filterProjectToImports dtb_u_u1148) dtb_u_u1163) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1164; B_dData_dPair.f_Pair_second = dtb_u_u1165 } -> (let dtb_u_u1166 = (((v_missingDepModules dtb_u_u1148) dtb_u_u1165) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1150)) in (let dtb_u_u1167 = (if ((B_dData_dList.v_length dtb_u_u1166) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1166))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1166) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1145 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1140)) ((v_preloadKeepOf dtb_u_u1150) dtb_u_u1165)) dtb_u_u1164) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1168) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1168))
  | Base_dDiag.C_Check_OkC (dtb_u_u1169) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1140) dtb_u_u1169) (((v_materializedDeps dtb_u_u1148) (B_dData_dPair.v_secondOf dtb_u_u1169)) dtb_u_u1143)) (((v_materializedOwn dtb_u_u1148) (B_dData_dPair.v_secondOf dtb_u_u1169)) dtb_u_u1144)) dtb_u_u1145) dtb_u_u1146) dtb_u_u1147) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1170) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1170))
  | Base_dDiag.C_Check_OkC (dtb_u_u1171) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1171 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160)))))))))

# 1169 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1148 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1149 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1150 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1158 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1149) _u_ueffTok) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> (match ((v_filterProjectToImports dtb_u_u1148) dtb_u_u1163) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1164; B_dData_dPair.f_Pair_second = dtb_u_u1165 } -> (let dtb_u_u1166 = (((v_missingDepModules dtb_u_u1148) dtb_u_u1165) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1150)) in (let dtb_u_u1167 = (if ((B_dData_dList.v_length dtb_u_u1166) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1166))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1166) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1150) dtb_u_u1165)) dtb_u_u1164) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1168) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1168))
  | Base_dDiag.C_Check_OkC (dtb_u_u1169) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1169) (((v_materializedDeps dtb_u_u1148) (B_dData_dPair.v_secondOf dtb_u_u1169)) depIfaces)) (((v_materializedOwn dtb_u_u1148) (B_dData_dPair.v_secondOf dtb_u_u1169)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1170) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1170))
  | Base_dDiag.C_Check_OkC (dtb_u_u1171) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1171 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160))))))

# 1158 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1158 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1200 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1207 : string) (dtb_u_u1208 : string) (dtb_u_u1209 : string) (dtb_u_u1214 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1215 : string) (dtb_u_u1216 : string) (dtb_u_u1217 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1218 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1219 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1220 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1214) in (let dtb_u_u1221 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1217)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1218))) in (let dtb_u_u1222 = ((B_dData_dList.v_append dtb_u_u1217) dtb_u_u1218) in (Obj.repr ((fun (dtb_u_u1227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1230 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1207) dtb_u_u1214) dtb_u_u1215) dtb_u_u1216) dtb_u_u1221) dtb_u_u1227) in (let dtb_u_u1232 = (match dtb_u_u1230 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1234))
  | Base_dDiag.C_Check_OkC (dtb_u_u1235) -> (match ((v_filterProjectToImports dtb_u_u1220) dtb_u_u1235) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1236; B_dData_dPair.f_Pair_second = dtb_u_u1237 } -> (let dtb_u_u1238 = (((v_missingDepModules dtb_u_u1220) dtb_u_u1237) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1222)) in (let dtb_u_u1239 = (if ((B_dData_dList.v_length dtb_u_u1238) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1238) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1219 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1214)) ((v_preloadKeepOf dtb_u_u1222) dtb_u_u1237)) dtb_u_u1236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1240))
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1214) dtb_u_u1241) (((v_materializedDeps dtb_u_u1220) (B_dData_dPair.v_secondOf dtb_u_u1241)) dtb_u_u1217)) (((v_materializedOwn dtb_u_u1220) (B_dData_dPair.v_secondOf dtb_u_u1241)) dtb_u_u1218)) dtb_u_u1219) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1242) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1242))
  | Base_dDiag.C_Check_OkC (dtb_u_u1243) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1243 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1232)))))))))

# 1200 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1220 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1221 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1222 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1230 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1221) _u_ueffTok) in (let dtb_u_u1232 = (match dtb_u_u1230 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1234))
  | Base_dDiag.C_Check_OkC (dtb_u_u1235) -> (match ((v_filterProjectToImports dtb_u_u1220) dtb_u_u1235) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1236; B_dData_dPair.f_Pair_second = dtb_u_u1237 } -> (let dtb_u_u1238 = (((v_missingDepModules dtb_u_u1220) dtb_u_u1237) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1222)) in (let dtb_u_u1239 = (if ((B_dData_dList.v_length dtb_u_u1238) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1238) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1222) dtb_u_u1237)) dtb_u_u1236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1240))
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1241) (((v_materializedDeps dtb_u_u1220) (B_dData_dPair.v_secondOf dtb_u_u1241)) depIfaces)) (((v_materializedOwn dtb_u_u1220) (B_dData_dPair.v_secondOf dtb_u_u1241)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1242) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1242))
  | Base_dDiag.C_Check_OkC (dtb_u_u1243) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1243 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1232))))))

# 1232 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1244 : string) (dtb_u_u1245 : string) (dtb_u_u1246 : string) (dtb_u_u1247 : string) (dtb_u_u1248 : string) (dtb_u_u1255 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1256 : string) (dtb_u_u1257 : string) (dtb_u_u1258 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1259 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1264 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1267 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1244) dtb_u_u1245) dtb_u_u1246) dtb_u_u1247) dtb_u_u1248) dtb_u_u1255) dtb_u_u1256) dtb_u_u1257) dtb_u_u1258) B_dData_dList.C_List_Nil) dtb_u_u1259) true) dtb_u_u1264) in (let dtb_u_u1269 = (match dtb_u_u1267 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1271))
  | Base_dDiag.C_Check_OkC (dtb_u_u1272) -> (match (B_dData_dPair.v_secondOf dtb_u_u1272) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1273; B_dData_dPair.f_Pair_second = dtb_u_u1274 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1274) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1275) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1275).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1276) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1276))
  | Base_dDiag.C_Check_OkC (dtb_u_u1277) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1272); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1277; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1274) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1272); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1274) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1269))))))

# 1232 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1267 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1269 = (match dtb_u_u1267 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1271))
  | Base_dDiag.C_Check_OkC (dtb_u_u1272) -> (match (B_dData_dPair.v_secondOf dtb_u_u1272) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1273; B_dData_dPair.f_Pair_second = dtb_u_u1274 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1274) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1275) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1275).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1276) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1276))
  | Base_dDiag.C_Check_OkC (dtb_u_u1277) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1272); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1277; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1274) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1272); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1274) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1269)))

# 1321 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : string) (dtb_u_u1291 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1292 : string) (dtb_u_u1293 : bool) (dtb_u_u1294 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1295 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1303 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1278) dtb_u_u1280) dtb_u_u1281) dtb_u_u1291) (C_CheckTarget_TargetEntry (dtb_u_u1292))) dtb_u_u1294) dtb_u_u1295) dtb_u_u1300) in (match dtb_u_u1303 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1304) -> (let dtb_u_u1306 = (Base_dDiag.C_Check_ErrC (dtb_u_u1304)) in dtb_u_u1306)
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (let dtb_u_u1309 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1291) in (let dtb_u_u1310 = (B_dData_dPair.v_secondOf dtb_u_u1308) in (let dtb_u_u1311 = (((v_materializedOwn dtb_u_u1309) dtb_u_u1310) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1295)) in (let dtb_u_u1312 = (((v_materializedDeps dtb_u_u1309) dtb_u_u1310) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1294)) in (match ((((v_dtIncrementalChecked dtb_u_u1291) dtb_u_u1308) dtb_u_u1312) dtb_u_u1311) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> (let dtb_u_u1315 = (Base_dDiag.C_Check_ErrC (dtb_u_u1313)) in dtb_u_u1315)
  | Base_dDiag.C_Check_OkC (dtb_u_u1317) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1278) dtb_u_u1279) dtb_u_u1280) dtb_u_u1281) dtb_u_u1291) dtb_u_u1292) dtb_u_u1310) ((B_dData_dList.v_append dtb_u_u1294) dtb_u_u1295)) dtb_u_u1317) dtb_u_u1293) B_dData_dList.C_List_Nil)) dtb_u_u1300)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1321 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1303 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1303 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1304) -> (let dtb_u_u1306 = (Base_dDiag.C_Check_ErrC (dtb_u_u1304)) in dtb_u_u1306)
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (let dtb_u_u1309 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1310 = (B_dData_dPair.v_secondOf dtb_u_u1308) in (let dtb_u_u1311 = (((v_materializedOwn dtb_u_u1309) dtb_u_u1310) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1312 = (((v_materializedDeps dtb_u_u1309) dtb_u_u1310) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1308) dtb_u_u1312) dtb_u_u1311) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> (let dtb_u_u1315 = (Base_dDiag.C_Check_ErrC (dtb_u_u1313)) in dtb_u_u1315)
  | Base_dDiag.C_Check_OkC (dtb_u_u1317) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1310) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1317) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1396 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1400 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__368) -> (Base_dDiag.C_Check_ErrC (dtb__368))
  | Base_dDiag.C_Check_OkC (dtb__369) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__370) -> (Base_dDiag.C_Check_ErrC (dtb__370))
  | Base_dDiag.C_Check_OkC (dtb__371) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__371 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__369).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1413 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1325 : string) (dtb_u_u1326 : string) (dtb_u_u1327 : string) (dtb_u_u1332 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1333 : string) -> (Obj.repr ((fun (dtb_u_u1338 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1341 = ((((((v_dtLoadParts_u_udirect dtb_u_u1325) dtb_u_u1326) dtb_u_u1327) dtb_u_u1332) (C_CheckTarget_TargetEntry (dtb_u_u1333))) dtb_u_u1338) in (let dtb_u_u1343 = (match dtb_u_u1341 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1345))
  | Base_dDiag.C_Check_OkC (dtb_u_u1346) -> (let dtb_u_u1347 = (B_dData_dPair.v_secondOf dtb_u_u1346) in (let dtb_u_u1348 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1347)) (B_dData_dPair.v_firstOf dtb_u_u1347)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1348)) (fun (dtb_u_u1349 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1333) dtb_u_u1349)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1343))))))

# 1413 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1341 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1343 = (match dtb_u_u1341 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1345))
  | Base_dDiag.C_Check_OkC (dtb_u_u1346) -> (let dtb_u_u1347 = (B_dData_dPair.v_secondOf dtb_u_u1346) in (let dtb_u_u1348 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1347)) (B_dData_dPair.v_firstOf dtb_u_u1347)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1348)) (fun (dtb_u_u1349 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1349)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1343)))

# 1433 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1350 : string) (dtb_u_u1351 : string) (dtb_u_u1352 : string) (dtb_u_u1357 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1358 : string) (dtb_u_u1359 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1360 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1359 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1361) -> (let dtb_u_u1362 = (v_maybeIfaces dtb_u_u1360) in (Obj.repr ((fun (dtb_u_u1367 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1370 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1350) dtb_u_u1351) dtb_u_u1352) dtb_u_u1357) (C_CheckTarget_TargetEntry (dtb_u_u1358))) dtb_u_u1361) dtb_u_u1362) dtb_u_u1367) in (let dtb_u_u1372 = (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1374))
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1357) in (let dtb_u_u1377 = (((v_materializedDeps dtb_u_u1376) (B_dData_dPair.v_secondOf dtb_u_u1375)) dtb_u_u1361) in (let dtb_u_u1378 = (((v_materializedOwn dtb_u_u1376) (B_dData_dPair.v_secondOf dtb_u_u1375)) dtb_u_u1362) in (let dtb_u_u1379 = (((((((v_dtIncrementalCheckedCore dtb_u_u1357) dtb_u_u1375) dtb_u_u1377) dtb_u_u1378) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1379 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1380) -> (match dtb_u_u1380 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1381; B_dData_dPair.f_Pair_second = dtb_u_u1382 } -> (match dtb_u_u1382 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1383; B_dData_dPair.f_Pair_second = dtb_u_u1384 } -> (match dtb_u_u1383 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1385) -> ((v_testEntryOutcome dtb_u_u1358) (dtb_u_u1385).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1386) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1386))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1372))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1350) dtb_u_u1351) dtb_u_u1352) dtb_u_u1357) dtb_u_u1358)
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1361) -> (let dtb_u_u1362 = (v_maybeIfaces mc3) in (let dtb_u_u1370 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1361) dtb_u_u1362) _u_ueffTok) in (let dtb_u_u1372 = (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1374))
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1377 = (((v_materializedDeps dtb_u_u1376) (B_dData_dPair.v_secondOf dtb_u_u1375)) dtb_u_u1361) in (let dtb_u_u1378 = (((v_materializedOwn dtb_u_u1376) (B_dData_dPair.v_secondOf dtb_u_u1375)) dtb_u_u1362) in (let dtb_u_u1379 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1375) dtb_u_u1377) dtb_u_u1378) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1379 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1380) -> (match dtb_u_u1380 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1381; B_dData_dPair.f_Pair_second = dtb_u_u1382 } -> (match dtb_u_u1382 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1383; B_dData_dPair.f_Pair_second = dtb_u_u1384 } -> (match dtb_u_u1383 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1385) -> ((v_testEntryOutcome mc1) (dtb_u_u1385).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1386) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1386))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1372)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1454 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1387 : string) (dtb_u_u1388 : string) (dtb_u_u1389 : string) (dtb_u_u1394 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1395 : t_CheckTarget) (dtb_u_u1396 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1397 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1396) in (Obj.repr ((fun (dtb_u_u1402 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1405 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1402) in (let dtb_u_u1411 = Obj.obj ((match dtb_u_u1395 with
  | C_CheckTarget_TargetEntry (dtb_u_u1413) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1387) dtb_u_u1394) dtb_u_u1413) dtb_u_u1397)
  | C_CheckTarget_TargetModules (dtb_u_u1414) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1387) dtb_u_u1394) dtb_u_u1414) dtb_u_u1397)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1415 = (dtb_u_u1411 dtb_u_u1402) in (match dtb_u_u1415 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1416) -> (let dtb_u_u1418 = (Base_dDiag.C_Check_ErrC (dtb_u_u1416)) in dtb_u_u1418)
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1394)) dtb_u_u1420) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1421; B_dData_dPair.f_Pair_second = dtb_u_u1422 } -> (let dtb_u_u1430 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1402) in (let dtb_u_u1432 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1394)) ((v_preloadKeepOf dtb_u_u1396) dtb_u_u1422)) dtb_u_u1421) in dtb_u_u1432))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1454 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1397 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1405 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1411 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1413) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1413) dtb_u_u1397)
  | C_CheckTarget_TargetModules (dtb_u_u1414) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1414) dtb_u_u1397)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1415 = (dtb_u_u1411 _u_ueffTok) in (match dtb_u_u1415 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1416) -> (let dtb_u_u1418 = (Base_dDiag.C_Check_ErrC (dtb_u_u1416)) in dtb_u_u1418)
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1420) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1421; B_dData_dPair.f_Pair_second = dtb_u_u1422 } -> (let dtb_u_u1430 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1432 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1422)) dtb_u_u1421) in dtb_u_u1432))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1505 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1434 : string) (dtb_u_u1435 : string) (dtb_u_u1436 : string) (dtb_u_u1437 : string) (dtb_u_u1443 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1444 : string) (dtb_u_u1445 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1446 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1447 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1448 : bool) (dtb_u_u1449 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1450 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1443) in (let dtb_u_u1451 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1445)) in (let dtb_u_u1452 = ((B_dData_dList.v_filter (fun (dtb_u_u1478 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1478) = dtb_u_u1450))) dtb_u_u1451) in (let dtb_u_u1453 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1452)) (B_dData_dPair.v_firstOf dtb_u_u1445)) in (let dtb_u_u1454 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) dtb_u_u1447) in (let dtb_u_u1455 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) dtb_u_u1447) in (let dtb_u_u1456 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1446) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1456)) (B_dData_dPair.v_secondOf dtb_u_u1456)) dtb_u_u1454) dtb_u_u1455) dtb_u_u1453) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1457) -> (let dtb_u_u1459 = (Base_dDiag.C_Check_ErrC (dtb_u_u1457)) in (Obj.repr ((fun (dtb_u_u1460 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1459))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1462 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1446)) (Elab_dTypes.v_dtProgDatas dtb_u_u1461)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1446)) (Elab_dTypes.v_dtProgDefs dtb_u_u1461)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1461).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1461).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1461) } in (let dtb_u_u1463 = ((v_unitOwnersOfModules dtb_u_u1451) dtb_u_u1447) in (let dtb_u_u1464 = { f_CheckedPackage_checkedProgram = dtb_u_u1461; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1445); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1445); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1446); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1461) } in (Obj.repr ((fun (dtb_u_u1469 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1472 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1434) dtb_u_u1435) dtb_u_u1436) dtb_u_u1437) dtb_u_u1443) dtb_u_u1463) (B_dData_dPair.v_firstOf dtb_u_u1445)) dtb_u_u1462) dtb_u_u1448) dtb_u_u1449) dtb_u_u1469) in (let dtb_u_u1474 = (match dtb_u_u1472 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1476) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1476))
  | Base_dDiag.C_Check_OkC (dtb_u_u1477) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1477; B_dData_dPair.f_Pair_second = dtb_u_u1464 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1474))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1505 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1450 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1451 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1452 = ((B_dData_dList.v_filter (fun (dtb_u_u1478 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1478) = dtb_u_u1450))) dtb_u_u1451) in (let dtb_u_u1453 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1452)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1454 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let dtb_u_u1455 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let dtb_u_u1456 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1456)) (B_dData_dPair.v_secondOf dtb_u_u1456)) dtb_u_u1454) dtb_u_u1455) dtb_u_u1453) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1457) -> (let dtb_u_u1459 = (Base_dDiag.C_Check_ErrC (dtb_u_u1457)) in dtb_u_u1459)
  | Base_dDiag.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1462 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1461)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1461)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1461); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1461).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1461).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1461) } in (let dtb_u_u1463 = ((v_unitOwnersOfModules dtb_u_u1451) ifaces) in (let dtb_u_u1464 = { f_CheckedPackage_checkedProgram = dtb_u_u1461; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1461) } in (let dtb_u_u1472 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1463) (B_dData_dPair.v_firstOf parts)) dtb_u_u1462) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1474 = (match dtb_u_u1472 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1476) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1476))
  | Base_dDiag.C_Check_OkC (dtb_u_u1477) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1477; B_dData_dPair.f_Pair_second = dtb_u_u1464 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1474)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1489 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1479 : string) (dtb_u_u1480 : string) (dtb_u_u1481 : string) (dtb_u_u1482 : string) (dtb_u_u1488 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1489 : string) (dtb_u_u1490 : bool) (dtb_u_u1491 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1496 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1499 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1496) in (let dtb_u_u1507 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1479) dtb_u_u1481) dtb_u_u1482) dtb_u_u1488) (C_CheckTarget_TargetEntry (dtb_u_u1489))) dtb_u_u1491) dtb_u_u1496) in (let dtb_u_u1513 = Obj.obj ((match dtb_u_u1507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1515) -> (Obj.magic (let dtb_u_u1517 = (Base_dDiag.C_Check_ErrC (dtb_u_u1515)) in (Obj.repr ((fun (dtb_u_u1518 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1517)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1519) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1488)) (B_dData_dPair.v_secondOf dtb_u_u1519)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1491))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1520) -> (Obj.magic (let dtb_u_u1522 = (Base_dDiag.C_Check_ErrC (dtb_u_u1520)) in (Obj.repr ((fun (dtb_u_u1523 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1522)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1524) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1479) dtb_u_u1480) dtb_u_u1481) dtb_u_u1482) dtb_u_u1488) dtb_u_u1489) (B_dData_dPair.v_secondOf dtb_u_u1519)) dtb_u_u1524) dtb_u_u1491) dtb_u_u1490) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1525 = (dtb_u_u1513 dtb_u_u1496) in (let dtb_u_u1533 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1496) in (let dtb_u_u1535 = dtb_u_u1525 in dtb_u_u1535))))))))))

# 1489 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1499 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1507 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1513 = Obj.obj ((match dtb_u_u1507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1515) -> (Obj.magic (let dtb_u_u1517 = (Base_dDiag.C_Check_ErrC (dtb_u_u1515)) in (Obj.repr ((fun (dtb_u_u1518 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1517)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1519) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1519)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1520) -> (Obj.magic (let dtb_u_u1522 = (Base_dDiag.C_Check_ErrC (dtb_u_u1520)) in (Obj.repr ((fun (dtb_u_u1523 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1522)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1524) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1519)) dtb_u_u1524) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1525 = (dtb_u_u1513 _u_ueffTok) in (let dtb_u_u1533 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1535 = dtb_u_u1525 in dtb_u_u1535)))))))

# 1549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1537 : string) (dtb_u_u1538 : string) (dtb_u_u1539 : string) (dtb_u_u1540 : string) (dtb_u_u1546 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1547 : string) (dtb_u_u1548 : bool) -> (Obj.repr ((fun (dtb_u_u1553 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1556 = ((((((v_dtLoadParts_u_udirect dtb_u_u1537) dtb_u_u1539) dtb_u_u1540) dtb_u_u1546) (C_CheckTarget_TargetEntry (dtb_u_u1547))) dtb_u_u1553) in (match dtb_u_u1556 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1557) -> (let dtb_u_u1559 = (Base_dDiag.C_Check_ErrC (dtb_u_u1557)) in dtb_u_u1559)
  | Base_dDiag.C_Check_OkC (dtb_u_u1561) -> (let dtb_u_u1562 = (B_dData_dPair.v_secondOf dtb_u_u1561) in (let dtb_u_u1563 = (B_dData_dPair.v_firstOf dtb_u_u1561) in (let dtb_u_u1564 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1562)) in (let dtb_u_u1565 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1564)) (B_dData_dPair.v_firstOf dtb_u_u1562)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1565) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1566) -> (let dtb_u_u1568 = (Base_dDiag.C_Check_ErrC (dtb_u_u1566)) in dtb_u_u1568)
  | Base_dDiag.C_Check_OkC (dtb_u_u1570) -> (let dtb_u_u1578 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1537) dtb_u_u1538) dtb_u_u1539) dtb_u_u1540) dtb_u_u1546) ((v_unitOwnersOfModules dtb_u_u1564) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1562)) dtb_u_u1570) dtb_u_u1548) B_dData_dList.C_List_Nil) dtb_u_u1553) in (let dtb_u_u1580 = (match dtb_u_u1578 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1582) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1582))
  | Base_dDiag.C_Check_OkC (dtb_u_u1583) -> (let dtb_u_u1584 = ((B_dData_dList.v_append dtb_u_u1563) (Elab_dTypes.v_dtProgWarnings dtb_u_u1570)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1583; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1570; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1562); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1562); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1584 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1580))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1556 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1556 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1557) -> (let dtb_u_u1559 = (Base_dDiag.C_Check_ErrC (dtb_u_u1557)) in dtb_u_u1559)
  | Base_dDiag.C_Check_OkC (dtb_u_u1561) -> (let dtb_u_u1562 = (B_dData_dPair.v_secondOf dtb_u_u1561) in (let dtb_u_u1563 = (B_dData_dPair.v_firstOf dtb_u_u1561) in (let dtb_u_u1564 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1562)) in (let dtb_u_u1565 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1564)) (B_dData_dPair.v_firstOf dtb_u_u1562)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1565) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1566) -> (let dtb_u_u1568 = (Base_dDiag.C_Check_ErrC (dtb_u_u1566)) in dtb_u_u1568)
  | Base_dDiag.C_Check_OkC (dtb_u_u1570) -> (let dtb_u_u1578 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1564) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1562)) dtb_u_u1570) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1580 = (match dtb_u_u1578 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1582) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1582))
  | Base_dDiag.C_Check_OkC (dtb_u_u1583) -> (let dtb_u_u1584 = ((B_dData_dList.v_append dtb_u_u1563) (Elab_dTypes.v_dtProgWarnings dtb_u_u1570)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1583; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1570; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1562); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1562); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1584 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1580))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1579 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1592 : string) (dtb_u_u1597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1598 : t_CheckTarget) (dtb_u_u1599 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1600 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1605 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1608 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1597) dtb_u_u1598) dtb_u_u1599) dtb_u_u1600) dtb_u_u1605) in (let dtb_u_u1610 = (match dtb_u_u1608 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1612) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1612))
  | Base_dDiag.C_Check_OkC (dtb_u_u1613) -> (match ((((v_dtIncrementalChecked dtb_u_u1597) dtb_u_u1613) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1597)) (B_dData_dPair.v_secondOf dtb_u_u1613)) dtb_u_u1599)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1597)) (B_dData_dPair.v_secondOf dtb_u_u1613)) dtb_u_u1600)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1614) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1614))
  | Base_dDiag.C_Check_OkC (dtb_u_u1615) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1597) { B_dData_dPair.f_Pair_first = (dtb_u_u1615).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1615 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1610))))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1608 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1610 = (match dtb_u_u1608 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1612) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1612))
  | Base_dDiag.C_Check_OkC (dtb_u_u1613) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1613) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1613)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1613)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1614) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1614))
  | Base_dDiag.C_Check_OkC (dtb_u_u1615) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dPair.f_Pair_first = (dtb_u_u1615).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1615 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1610)))

# 1590 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1597 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1621 : string) (dtb_u_u1626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1627 : string) -> (Obj.repr ((fun (dtb_u_u1632 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1635 = ((((((v_dtLoad_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1626) dtb_u_u1627) dtb_u_u1632) in (let dtb_u_u1637 = (match dtb_u_u1635 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1639) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1639))
  | Base_dDiag.C_Check_OkC (dtb_u_u1640) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1640))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1637))))))

# 1597 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1635 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1637 = (match dtb_u_u1635 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1639) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1639))
  | Base_dDiag.C_Check_OkC (dtb_u_u1640) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1640))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1637)))

# 1608 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1643 : string) (dtb_u_u1648 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1649 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1654 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1657 = ((((((v_dtLoadParts_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1643) dtb_u_u1648) (C_CheckTarget_TargetModules (dtb_u_u1649))) dtb_u_u1654) in (let dtb_u_u1659 = (match dtb_u_u1657 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1661) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1661))
  | Base_dDiag.C_Check_OkC (dtb_u_u1662) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1662)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1659))))))

# 1608 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1657 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1659 = (match dtb_u_u1657 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1661) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1661))
  | Base_dDiag.C_Check_OkC (dtb_u_u1662) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1662)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1659)))

# 1620 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerProgramOf datas) defs) globals)))) (fun (programIr : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Vuna_dIr_dModel.v_irProgSharedOf programIr)) (Vuna_dIr_dModel.v_irProgUnitOf programIr))))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))

# 149 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__442) -> (Base_dDiag.C_Check_ErrC (dtb__442))
  | Base_dDiag.C_Check_OkC (dtb__443) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__443)) (Elab_dTypes.v_dtProgDefs dtb__443)) (Elab_dTypes.v_dtProgGlobals dtb__443)) with
  | Base_dDiag.C_Check_ErrC (dtb__444) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__444)))
  | Base_dDiag.C_Check_OkC (dtb__445) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__443)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__443)) (Elab_dTypes.v_dtProgDatas dtb__443)) (Elab_dTypes.v_dtProgDefs dtb__443)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1685 : string) (dtb_u_u1686 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1691 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1692 = Obj.obj (dtb_u_u1686) in (let dtb_u_u1694 = (dtb_u_u1692 dtb_u_u1691) in (let dtb_u_u1696 = (match dtb_u_u1694 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1698) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1698))
  | Base_dDiag.C_Check_OkC (dtb_u_u1699) -> (let dtb_u_u1700 = (B_dData_dPair.v_secondOf dtb_u_u1699) in (let dtb_u_u1701 = (B_dData_dPair.v_firstOf dtb_u_u1699) in (let dtb_u_u1702 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1700)) (B_dData_dPair.v_firstOf dtb_u_u1700)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1703 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1704 : int) -> dtb_u_u1702))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1705))
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1707 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1708 = ((B_dData_dList.v_append dtb_u_u1701) (Elab_dTypes.v_dtProgWarnings dtb_u_u1706)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1709 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1706)) (Elab_dTypes.v_dtProgDefs dtb_u_u1706)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1706)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1710) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1710)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1711) -> (let dtb_u_u1712 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1708; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1706; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1700); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1700); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1708 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1696)))))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1692 = Obj.obj (loaded) in (let dtb_u_u1694 = (dtb_u_u1692 _u_ueffTok) in (let dtb_u_u1696 = (match dtb_u_u1694 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1698) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1698))
  | Base_dDiag.C_Check_OkC (dtb_u_u1699) -> (let dtb_u_u1700 = (B_dData_dPair.v_secondOf dtb_u_u1699) in (let dtb_u_u1701 = (B_dData_dPair.v_firstOf dtb_u_u1699) in (let dtb_u_u1702 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1700)) (B_dData_dPair.v_firstOf dtb_u_u1700)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1703 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1704 : int) -> dtb_u_u1702))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1705))
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1707 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1708 = ((B_dData_dList.v_append dtb_u_u1701) (Elab_dTypes.v_dtProgWarnings dtb_u_u1706)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1709 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1706)) (Elab_dTypes.v_dtProgDefs dtb_u_u1706)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1706)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1710) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1710)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1711) -> (let dtb_u_u1712 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1708; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1706; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1700); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1700); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1708 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1696))))

# 170 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1713 : string) (dtb_u_u1714 : string) (dtb_u_u1715 : string) (dtb_u_u1720 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1721 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1726 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1729 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1720)) (((((v_dtLoadParts dtb_u_u1713) dtb_u_u1714) dtb_u_u1715) dtb_u_u1720) dtb_u_u1721)) dtb_u_u1726) in (let dtb_u_u1731 = ((v_addUnusedWarns dtb_u_u1720) dtb_u_u1729) in dtb_u_u1731))))))

# 170 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1729 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1731 = ((v_addUnusedWarns ctx) dtb_u_u1729) in dtb_u_u1731)))

# 253 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : string) (dtb_u_u1740 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1741 : string) -> (Obj.repr ((fun (dtb_u_u1746 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1749 = ((((((v_dtLoadParts_u_udirect dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1740) (C_CheckTarget_TargetEntry (dtb_u_u1741))) dtb_u_u1746) in (let dtb_u_u1751 = (match dtb_u_u1749 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1753) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1753))
  | Base_dDiag.C_Check_OkC (dtb_u_u1754) -> (let dtb_u_u1755 = (B_dData_dPair.v_secondOf dtb_u_u1754) in (let dtb_u_u1756 = (B_dData_dPair.v_secondOf dtb_u_u1755) in (let dtb_u_u1757 = ((v_sealOpaqueDecls dtb_u_u1756) (B_dData_dPair.v_firstOf dtb_u_u1755)) in ((((v_checkDeclsWithWarns dtb_u_u1740) dtb_u_u1756) (B_dData_dPair.v_firstOf dtb_u_u1754)) dtb_u_u1757))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1751))))))

# 253 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1749 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1751 = (match dtb_u_u1749 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1753) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1753))
  | Base_dDiag.C_Check_OkC (dtb_u_u1754) -> (let dtb_u_u1755 = (B_dData_dPair.v_secondOf dtb_u_u1754) in (let dtb_u_u1756 = (B_dData_dPair.v_secondOf dtb_u_u1755) in (let dtb_u_u1757 = ((v_sealOpaqueDecls dtb_u_u1756) (B_dData_dPair.v_firstOf dtb_u_u1755)) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1756) (B_dData_dPair.v_firstOf dtb_u_u1754)) dtb_u_u1757))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1751)))

# 886 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 400 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1776 : string) (dtb_u_u1777 : string) (dtb_u_u1778 : string) (dtb_u_u1783 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1784 : string) (dtb_u_u1785 : string) (dtb_u_u1786 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1787 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1786)))) else 0) in (Obj.repr ((fun (dtb_u_u1792 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1795 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1776) dtb_u_u1783) dtb_u_u1784) dtb_u_u1785) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1786)) dtb_u_u1792) in (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (let dtb_u_u1798 = (Base_dDiag.C_Check_ErrC (dtb_u_u1796)) in dtb_u_u1798)
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1783)) dtb_u_u1800) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1801; B_dData_dPair.f_Pair_second = dtb_u_u1802 } -> (let dtb_u_u1803 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1783)) dtb_u_u1802) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1786)) in (let dtb_u_u1804 = (if ((B_dData_dList.v_length dtb_u_u1803) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1803))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1803) = 0) then (let dtb_u_u1806 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1783)) ((v_preloadKeepOf dtb_u_u1786) dtb_u_u1802)) dtb_u_u1801) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1808) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1808))
  | Base_dDiag.C_Check_OkC (dtb_u_u1809) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1783)) (B_dData_dPair.v_secondOf dtb_u_u1809)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1786))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1810) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1810))
  | Base_dDiag.C_Check_OkC (dtb_u_u1811) -> (match ((((v_dtCheckOursParts dtb_u_u1783) dtb_u_u1809) dtb_u_u1811) dtb_u_u1786) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1812) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1812))
  | Base_dDiag.C_Check_OkC (dtb_u_u1813) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1813)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1806) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1776) dtb_u_u1777) dtb_u_u1778) dtb_u_u1783) dtb_u_u1784) dtb_u_u1785)) dtb_u_u1792))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 400 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1787 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1795 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (let dtb_u_u1798 = (Base_dDiag.C_Check_ErrC (dtb_u_u1796)) in dtb_u_u1798)
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1800) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1801; B_dData_dPair.f_Pair_second = dtb_u_u1802 } -> (let dtb_u_u1803 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1802) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u1804 = (if ((B_dData_dList.v_length dtb_u_u1803) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1803))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1803) = 0) then (let dtb_u_u1806 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1802)) dtb_u_u1801) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1808) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1808))
  | Base_dDiag.C_Check_OkC (dtb_u_u1809) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1809)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1810) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1810))
  | Base_dDiag.C_Check_OkC (dtb_u_u1811) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1809) dtb_u_u1811) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1812) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1812))
  | Base_dDiag.C_Check_OkC (dtb_u_u1813) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1813)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1806) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1814 : string) (dtb_u_u1815 : string) (dtb_u_u1816 : string) (dtb_u_u1821 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1822 : string) (dtb_u_u1823 : string) -> (Obj.repr ((fun (dtb_u_u1828 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1831 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1814) dtb_u_u1821) dtb_u_u1822) dtb_u_u1823) dtb_u_u1828) in (match dtb_u_u1831 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> (let dtb_u_u1834 = (Base_dDiag.C_Check_ErrC (dtb_u_u1832)) in dtb_u_u1834)
  | Base_dDiag.C_Check_OkC (dtb_u_u1836) -> (let dtb_u_u1844 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1828) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1821)) (let dtb_u_u1846 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1821)) dtb_u_u1836) in (Obj.repr ((fun (dtb_u_u1847 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1846)))))) dtb_u_u1828))
  | _ -> failwith "DT: impossible branch"
))))))

# 1252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1831 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1831 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> (let dtb_u_u1834 = (Base_dDiag.C_Check_ErrC (dtb_u_u1832)) in dtb_u_u1834)
  | Base_dDiag.C_Check_OkC (dtb_u_u1836) -> (let dtb_u_u1844 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1846 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1836) in (Obj.repr ((fun (dtb_u_u1847 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1846)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1848 : string) (dtb_u_u1849 : string) (dtb_u_u1850 : string) (dtb_u_u1855 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1856 : string) -> (Obj.repr ((fun (dtb_u_u1861 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1864 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1848) dtb_u_u1856) dtb_u_u1861) in (let dtb_u_u1872 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1855) dtb_u_u1856) dtb_u_u1864) dtb_u_u1861) in (let dtb_u_u1874 = (match dtb_u_u1872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1876))
  | Base_dDiag.C_Check_OkC (dtb_u_u1877) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1877)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1874)))))))

# 291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1864 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1872 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1864) _u_ueffTok) in (let dtb_u_u1874 = (match dtb_u_u1872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1876))
  | Base_dDiag.C_Check_OkC (dtb_u_u1877) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1877)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1874))))

# 1473 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1878 : string) (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1885 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1886 : t_CheckTarget) (dtb_u_u1887 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1892 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1895 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1878) dtb_u_u1879) dtb_u_u1880) dtb_u_u1885) dtb_u_u1886) dtb_u_u1887) dtb_u_u1892) in (let dtb_u_u1897 = (match dtb_u_u1895 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1899) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1899))
  | Base_dDiag.C_Check_OkC (dtb_u_u1900) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1885)) (B_dData_dPair.v_secondOf dtb_u_u1900)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1887))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1901))
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1885) dtb_u_u1900) dtb_u_u1902) dtb_u_u1887)) (fun (dtb_u_u1903 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1885) dtb_u_u1903)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1897))))))

# 1473 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1895 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1897 = (match dtb_u_u1895 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1899) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1899))
  | Base_dDiag.C_Check_OkC (dtb_u_u1900) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1900)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1901))
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1900) dtb_u_u1902) ifaces)) (fun (dtb_u_u1903 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1903)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1897)))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__490; f_CheckedPackage_checkedModules = dtb__491; f_CheckedPackage_checkedEntryDecls = dtb__492; f_CheckedPackage_checkedInherited = dtb__493; f_CheckedPackage_checkedWarnings = dtb__494 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__495; f_CheckedPackage_checkedModules = dtb__496; f_CheckedPackage_checkedEntryDecls = dtb__497; f_CheckedPackage_checkedInherited = dtb__498; f_CheckedPackage_checkedWarnings = dtb__499 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__500; f_CheckedPackage_checkedModules = dtb__501; f_CheckedPackage_checkedEntryDecls = dtb__502; f_CheckedPackage_checkedInherited = dtb__503; f_CheckedPackage_checkedWarnings = dtb__504 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__505; f_CheckedPackage_checkedModules = dtb__506; f_CheckedPackage_checkedEntryDecls = dtb__507; f_CheckedPackage_checkedInherited = dtb__508; f_CheckedPackage_checkedWarnings = dtb__509 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__510; f_CheckedPackage_checkedModules = dtb__511; f_CheckedPackage_checkedEntryDecls = dtb__512; f_CheckedPackage_checkedInherited = dtb__513; f_CheckedPackage_checkedWarnings = dtb__514 } -> dtb__514
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__515; f_GenMeta_genMetaName = dtb__516; f_GenMeta_genMetaKind = dtb__517 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__518; f_GenMeta_genMetaName = dtb__519; f_GenMeta_genMetaKind = dtb__520 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__521; f_GenMeta_genMetaName = dtb__522; f_GenMeta_genMetaKind = dtb__523 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 966 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__524; f_AuxCache_auxCacheDecls = dtb__525; f_AuxCache_auxCacheStart = dtb__526; f_AuxCache_auxCacheDepCps = dtb__527; f_AuxCache_auxCacheCleanCps = dtb__528 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 967 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__529; f_AuxCache_auxCacheDecls = dtb__530; f_AuxCache_auxCacheStart = dtb__531; f_AuxCache_auxCacheDepCps = dtb__532; f_AuxCache_auxCacheCleanCps = dtb__533 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__534; f_AuxCache_auxCacheDecls = dtb__535; f_AuxCache_auxCacheStart = dtb__536; f_AuxCache_auxCacheDepCps = dtb__537; f_AuxCache_auxCacheCleanCps = dtb__538 } -> dtb__536
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__539; f_AuxCache_auxCacheDecls = dtb__540; f_AuxCache_auxCacheStart = dtb__541; f_AuxCache_auxCacheDepCps = dtb__542; f_AuxCache_auxCacheCleanCps = dtb__543 } -> dtb__542
  | _ -> failwith "DT: impossible branch"
))

# 970 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__544; f_AuxCache_auxCacheDecls = dtb__545; f_AuxCache_auxCacheStart = dtb__546; f_AuxCache_auxCacheDepCps = dtb__547; f_AuxCache_auxCacheCleanCps = dtb__548 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__549; f_DtIncrSetup_dsStartGlobals = dtb__550; f_DtIncrSetup_dsTermRecords = dtb__551; f_DtIncrSetup_dsPrepared = dtb__552; f_DtIncrSetup_dsDecls = dtb__553; f_DtIncrSetup_dsWarns = dtb__554; f_DtIncrSetup_dsDepCps = dtb__555; f_DtIncrSetup_dsCleanCps = dtb__556; f_DtIncrSetup_dsNext = dtb__557 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__558; f_DtIncrSetup_dsStartGlobals = dtb__559; f_DtIncrSetup_dsTermRecords = dtb__560; f_DtIncrSetup_dsPrepared = dtb__561; f_DtIncrSetup_dsDecls = dtb__562; f_DtIncrSetup_dsWarns = dtb__563; f_DtIncrSetup_dsDepCps = dtb__564; f_DtIncrSetup_dsCleanCps = dtb__565; f_DtIncrSetup_dsNext = dtb__566 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 1005 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__567; f_DtIncrSetup_dsStartGlobals = dtb__568; f_DtIncrSetup_dsTermRecords = dtb__569; f_DtIncrSetup_dsPrepared = dtb__570; f_DtIncrSetup_dsDecls = dtb__571; f_DtIncrSetup_dsWarns = dtb__572; f_DtIncrSetup_dsDepCps = dtb__573; f_DtIncrSetup_dsCleanCps = dtb__574; f_DtIncrSetup_dsNext = dtb__575 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__576; f_DtIncrSetup_dsStartGlobals = dtb__577; f_DtIncrSetup_dsTermRecords = dtb__578; f_DtIncrSetup_dsPrepared = dtb__579; f_DtIncrSetup_dsDecls = dtb__580; f_DtIncrSetup_dsWarns = dtb__581; f_DtIncrSetup_dsDepCps = dtb__582; f_DtIncrSetup_dsCleanCps = dtb__583; f_DtIncrSetup_dsNext = dtb__584 } -> dtb__579
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__585; f_DtIncrSetup_dsStartGlobals = dtb__586; f_DtIncrSetup_dsTermRecords = dtb__587; f_DtIncrSetup_dsPrepared = dtb__588; f_DtIncrSetup_dsDecls = dtb__589; f_DtIncrSetup_dsWarns = dtb__590; f_DtIncrSetup_dsDepCps = dtb__591; f_DtIncrSetup_dsCleanCps = dtb__592; f_DtIncrSetup_dsNext = dtb__593 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__594; f_DtIncrSetup_dsStartGlobals = dtb__595; f_DtIncrSetup_dsTermRecords = dtb__596; f_DtIncrSetup_dsPrepared = dtb__597; f_DtIncrSetup_dsDecls = dtb__598; f_DtIncrSetup_dsWarns = dtb__599; f_DtIncrSetup_dsDepCps = dtb__600; f_DtIncrSetup_dsCleanCps = dtb__601; f_DtIncrSetup_dsNext = dtb__602 } -> dtb__599
  | _ -> failwith "DT: impossible branch"
))

# 1009 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__603; f_DtIncrSetup_dsStartGlobals = dtb__604; f_DtIncrSetup_dsTermRecords = dtb__605; f_DtIncrSetup_dsPrepared = dtb__606; f_DtIncrSetup_dsDecls = dtb__607; f_DtIncrSetup_dsWarns = dtb__608; f_DtIncrSetup_dsDepCps = dtb__609; f_DtIncrSetup_dsCleanCps = dtb__610; f_DtIncrSetup_dsNext = dtb__611 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 1010 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__612; f_DtIncrSetup_dsStartGlobals = dtb__613; f_DtIncrSetup_dsTermRecords = dtb__614; f_DtIncrSetup_dsPrepared = dtb__615; f_DtIncrSetup_dsDecls = dtb__616; f_DtIncrSetup_dsWarns = dtb__617; f_DtIncrSetup_dsDepCps = dtb__618; f_DtIncrSetup_dsCleanCps = dtb__619; f_DtIncrSetup_dsNext = dtb__620 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 1011 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__621; f_DtIncrSetup_dsStartGlobals = dtb__622; f_DtIncrSetup_dsTermRecords = dtb__623; f_DtIncrSetup_dsPrepared = dtb__624; f_DtIncrSetup_dsDecls = dtb__625; f_DtIncrSetup_dsWarns = dtb__626; f_DtIncrSetup_dsDepCps = dtb__627; f_DtIncrSetup_dsCleanCps = dtb__628; f_DtIncrSetup_dsNext = dtb__629 } -> dtb__629
  | _ -> failwith "DT: impossible branch"
))
