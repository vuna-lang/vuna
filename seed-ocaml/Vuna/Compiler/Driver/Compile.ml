open Vuna_runtime
type t_CheckScopes = { f_CheckScopes_csLib : bool; f_CheckScopes_csApp : bool; f_CheckScopes_csTests : bool }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 75 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLib = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = false; f_CheckScopes_csTests = false }

# 79 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesApp = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 83 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesTests = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = false; f_CheckScopes_csTests = true }

# 87 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLibApp = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 91 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAll = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = true }

# 94 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesMerge = (fun (a : t_CheckScopes) (b : t_CheckScopes) -> { f_CheckScopes_csLib = (if (a).f_CheckScopes_csLib then true else (b).f_CheckScopes_csLib); f_CheckScopes_csApp = (if (a).f_CheckScopes_csApp then true else (b).f_CheckScopes_csApp); f_CheckScopes_csTests = (if (a).f_CheckScopes_csTests then true else (b).f_CheckScopes_csTests) })

# 98 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAnyPackage = (fun (s : t_CheckScopes) -> (if (s).f_CheckScopes_csLib then true else (s).f_CheckScopes_csApp))

# 124 "Vuna/Compiler/Driver/Compile.vuna"
let v_isOwnLibMod = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (m : Loader_dClosure.t_ClosureMod) -> (if ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_packageName pkg)) then ((B_dData_dString.v_startsWith ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib/")) (m).Loader_dClosure.f_ClosureMod_cmPath) else false))

# 127 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownLibModuleNames = (fun (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (pkg : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dClosure.v_cmName) ((B_dData_dList.v_filter (v_isOwnLibMod pkg)) raw))
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Driver/Compile.vuna"
let v_combineCheckResults = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List Base_dDiag.t_Check) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__1) -> (match mc1 with
  | Base_dDiag.C_Check_ErrC (dtb__2) -> (Base_dDiag.C_Check_ErrC (dtb__1))
  | Base_dDiag.C_Check_OkC (dtb__3) -> (Base_dDiag.C_Check_ErrC (dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__4) -> (match mc1 with
  | Base_dDiag.C_Check_ErrC (dtb__5) -> (Base_dDiag.C_Check_ErrC (dtb__5))
  | Base_dDiag.C_Check_OkC (dtb__6) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb__4) dtb__6)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropSecondOk = (fun mc0 -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__7) -> (Base_dDiag.C_Check_ErrC (dtb__7))
  | Base_dDiag.C_Check_OkC (dtb__8) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (Base_dDiag.C_Check_OkC (dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u23 : string) (dtb_u_u24 : string) (dtb_u_u28 : int) (dtb_u_u29 : string) -> (if (dtb_u_u28 <= 0) then (let dtb_u_u31 = 0 in (Obj.repr ((fun (dtb_u_u32 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u31)))) else (if (if (if (dtb_u_u29 = "") then true else (dtb_u_u29 = ".")) then true else (dtb_u_u29 = "/")) then (let dtb_u_u34 = 0 in (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u34)))) else (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u23) dtb_u_u24) (dtb_u_u28 - 1)) (Base_dSource.v_parentOfPath dtb_u_u29)) dtb_u_u40) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u23) dtb_u_u29)) dtb_u_u40))))))))))
# 205 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u31 = 0 in dtb_u_u31) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u34 = 0 in dtb_u_u34) else (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 202 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 202 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 244 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 257 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__15)
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u77) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u77)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u78 : string) (dtb_u_u81 : string) (dtb_u_u82 : string) -> (Obj.repr ((fun (dtb_u_u87 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u90 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u78) dtb_u_u81) dtb_u_u87) in (if dtb_u_u90 then (let dtb_u_u98 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u78) dtb_u_u81) dtb_u_u87) in (if (dtb_u_u98 = dtb_u_u82) then (let dtb_u_u100 = 0 in dtb_u_u100) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u78) dtb_u_u81) dtb_u_u82)) dtb_u_u87))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u78) dtb_u_u81) dtb_u_u82)) dtb_u_u87)))))))

# 325 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u90 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u90 then (let dtb_u_u98 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u98 = content) then (let dtb_u_u100 = 0 in dtb_u_u100) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 365 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u102 : string) (dtb_u_u103 : string) (dtb_u_u107 : string) (dtb_u_u108 : string) -> (let dtb_u_u109 = (dtb_u_u107 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u102) dtb_u_u109) dtb_u_u114) in (let dtb_u_u123 = Obj.obj ((if dtb_u_u117 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u102) dtb_u_u109) else (let dtb_u_u126 = false in (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u126)))))) in (let dtb_u_u128 = (dtb_u_u123 dtb_u_u114) in (if (if dtb_u_u117 then dtb_u_u128 else false) then (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u102) dtb_u_u109) dtb_u_u114) in (let dtb_u_u137 = ((B_dData_dList.v_filter (fun (dtb_u_u167 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u167))) dtb_u_u136) in (let dtb_u_u145 = ((((v_ensureDirPath_u_udirect dtb_u_u102) dtb_u_u103) (dtb_u_u108 ^ "/ffi")) dtb_u_u114) in (let dtb_u_u162 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u153 : string) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u102) (String.concat "" [dtb_u_u109; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u158) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u102) (String.concat "" [dtb_u_u108; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u161)) dtb_u_u158))))))) dtb_u_u137) dtb_u_u114) in (let dtb_u_u164 = ((B_dData_dList.v_map (fun (dtb_u_u166 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u166))))) dtb_u_u137) in dtb_u_u164))))) else (let dtb_u_u169 = B_dData_dList.C_List_Nil in dtb_u_u169))))))))))

# 365 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u109 = (ctxDir ^ "/ffi") in (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u109) _u_ueffTok) in (let dtb_u_u123 = Obj.obj ((if dtb_u_u117 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u109) else (let dtb_u_u126 = false in (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u126)))))) in (let dtb_u_u128 = (dtb_u_u123 _u_ueffTok) in (if (if dtb_u_u117 then dtb_u_u128 else false) then (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u109) _u_ueffTok) in (let dtb_u_u137 = ((B_dData_dList.v_filter (fun (dtb_u_u167 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u167))) dtb_u_u136) in (let dtb_u_u145 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u162 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u153 : string) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u109; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u158) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u161)) dtb_u_u158))))))) dtb_u_u137) _u_ueffTok) in (let dtb_u_u164 = ((B_dData_dList.v_map (fun (dtb_u_u166 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u166))))) dtb_u_u137) in dtb_u_u164))))) else (let dtb_u_u169 = B_dData_dList.C_List_Nil in dtb_u_u169)))))))

# 338 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u171 : string) (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u178 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u179 : string) (dtb_u_u180 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u188 = ((((v_ensureDirPath_u_udirect dtb_u_u171) dtb_u_u173) dtb_u_u179) dtb_u_u185) in (let dtb_u_u196 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u173) dtb_u_u178) dtb_u_u185) in (let dtb_u_u204 = ((((v_writeFileIfChanged_u_udirect dtb_u_u171) (String.concat "" [dtb_u_u179; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u196 ^ "\n")) dtb_u_u185) in (let dtb_u_u205 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u213 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u171) dtb_u_u179) dtb_u_u180) dtb_u_u185) in (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiag.C_Check_ErrC (dtb_u_u214)) in dtb_u_u216)
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (let dtb_u_u219 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u220 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u228 = (((((v_copyFfiFiles_u_udirect dtb_u_u171) dtb_u_u173) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u178)) dtb_u_u179) dtb_u_u185) in (let dtb_u_u236 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u171) (dtb_u_u179 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u180) dtb_u_u228)) dtb_u_u185) in (let dtb_u_u237 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (dtb_u_u218)) in dtb_u_u239))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 338 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u188 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u196 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u204 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u196 ^ "\n")) _u_ueffTok) in (let dtb_u_u205 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u213 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiag.C_Check_ErrC (dtb_u_u214)) in dtb_u_u216)
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (let dtb_u_u219 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u220 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u228 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u236 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u228)) _u_ueffTok) in (let dtb_u_u237 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (dtb_u_u218)) in dtb_u_u239))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u241 : string) (dtb_u_u244 : string) (dtb_u_u245 : string) (dtb_u_u246 : string) -> (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u241) dtb_u_u244) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u245, B_dData_dList.C_List_Nil))))))) dtb_u_u251) in (let dtb_u_u256 = (if (dtb_u_u254 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u246; ": sh build.sh "; dtb_u_u245; " failed in "; dtb_u_u244; " (exit "; (string_of_int dtb_u_u254); ")"]))) in dtb_u_u256))))))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u254 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u256 = (if (dtb_u_u254 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u254); ")"]))) in dtb_u_u256)))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 425 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__48)
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dTuple.f_Tuple2_t2_u1 = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 439 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> dtb__49
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 460 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 463 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 475 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> dtb__50
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 482 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 489 "Vuna/Compiler/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-state", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 516 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) (mods0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let hasPrelude = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let preludeByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendPrelude preludeByPkg) hasPrelude)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u286 : string) (dtb_u_u287 : string) (dtb_u_u288 : string) (dtb_u_u289 : string) (dtb_u_u295 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u296 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u301 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u304 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u301) in (let dtb_u_u312 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u287) dtb_u_u301) in (let dtb_u_u320 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u286) dtb_u_u295) dtb_u_u296) dtb_u_u301) in (let dtb_u_u328 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u287) dtb_u_u301) in (let dtb_u_u329 = ((v_ifaceModsWithRaw dtb_u_u296) dtb_u_u320) in (let dtb_u_u335 = Obj.obj ((let dtb_u_u338 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u329)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u328 - dtb_u_u312) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u339 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u338))))) in (let dtb_u_u340 = (dtb_u_u335 dtb_u_u301) in (let dtb_u_u348 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u301) in (let dtb_u_u349 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u329) in (let dtb_u_u350 = (Driver_dGraph.v_graphStats dtb_u_u349) in (let dtb_u_u351 = (match (Driver_dGraph.v_graphLayers dtb_u_u349) with
  | Base_dDiag.C_Check_OkC (dtb_u_u356) -> (string_of_int (B_dData_dList.v_length dtb_u_u356))
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u352 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u351])) else 0) in (let dtb_u_u354 = dtb_u_u329 in dtb_u_u354)))))))))))))))))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u304 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u312 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u320 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u328 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u329 = ((v_ifaceModsWithRaw pkgs) dtb_u_u320) in (let dtb_u_u335 = Obj.obj ((let dtb_u_u338 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u329)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u328 - dtb_u_u312) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u339 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u338))))) in (let dtb_u_u340 = (dtb_u_u335 _u_ueffTok) in (let dtb_u_u348 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u349 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u329) in (let dtb_u_u350 = (Driver_dGraph.v_graphStats dtb_u_u349) in (let dtb_u_u351 = (match (Driver_dGraph.v_graphLayers dtb_u_u349) with
  | Base_dDiag.C_Check_OkC (dtb_u_u356) -> (string_of_int (B_dData_dList.v_length dtb_u_u356))
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u352 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u350).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u351])) else 0) in (let dtb_u_u354 = dtb_u_u329 in dtb_u_u354))))))))))))))

# 558 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = name))

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots))

# 598 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 601 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 628 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 631 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 638 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 641 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 644 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 647 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (if ((B_dData_dList.v_memName (dtb__65).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__66) mc1) else ((v_distinctPkgs dtb__66) (B_dData_dList.C_List__x58__x58_ ((dtb__65).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u381 : string) (dtb_u_u382 : string) (dtb_u_u386 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u387 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u387 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u388, dtb_u_u389) -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u397 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u381) dtb_u_u382) dtb_u_u386) dtb_u_u388) dtb_u_u394) in (let dtb_u_u405 = (((((v_probePairs_u_udirect dtb_u_u381) dtb_u_u382) dtb_u_u386) dtb_u_u389) dtb_u_u394) in (match dtb_u_u397 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u413 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u394) in (let dtb_u_u415 = dtb_u_u405 in dtb_u_u415))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u417) -> (let dtb_u_u425 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u394) in (let dtb_u_u427 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u417 }, dtb_u_u405)) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u430 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u431 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u430))))
  | _ -> failwith "DT: impossible branch"
))
# 653 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u388, dtb_u_u389) -> (let dtb_u_u397 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u388) _u_ueffTok) in (let dtb_u_u405 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u389) _u_ueffTok) in (match dtb_u_u397 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u413 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u415 = dtb_u_u405 in dtb_u_u415))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u417) -> (let dtb_u_u425 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u427 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u417 }, dtb_u_u405)) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u430 = B_dData_dList.C_List_Nil in dtb_u_u430)
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__78) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__78)) else ((v_findDepPackage mc0) dtb__79))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((B_dData_dList.v_memName dtb__80) dtb__81) then true else (v_duplicateNamesOf dtb__81))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 750 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__82) = mc0) then (dtb__82).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__83))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 851 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u446 : string) -> (Obj.repr ((fun (dtb_u_u453 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u456 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u446) "VUNA_ELAB_FULL") dtb_u_u453) in (let dtb_u_u458 = (dtb_u_u456 = "1") in dtb_u_u458))))))

# 851 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u456 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u458 = (dtb_u_u456 = "1") in dtb_u_u458)))

# 859 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u460 : string) -> (Obj.repr ((fun (dtb_u_u467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u470 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u460) "VUNA_IFACE_AUDIT") dtb_u_u467) in (let dtb_u_u472 = (dtb_u_u470 = "1") in dtb_u_u472))))))

# 859 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u470 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u472 = (dtb_u_u470 = "1") in dtb_u_u472)))

# 869 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__88) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__88))
  | Base_dDiag.C_Check_OkC (dtb__89) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 875 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__90) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__90))
  | Base_dDiag.C_Check_OkC (dtb__91) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__91)))
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__93) B_dData_dList.C_List_Nil) then dtb__92 else (String.concat "" [dtb__92; "\n"; (v_joinLines dtb__93)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 885 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 906 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u489 : string) (dtb_u_u494 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u495 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u494).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u487) dtb_u_u488) dtb_u_u489) dtb_u_u494) dtb_u_u500) in (let dtb_u_u511 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u487) dtb_u_u488) dtb_u_u500) in (let dtb_u_u513 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u495); "|"; dtb_u_u511; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u503))])) in dtb_u_u513))))))))

# 906 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u495 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u503 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u511 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u513 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u495); "|"; dtb_u_u511; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u503))])) in dtb_u_u513)))))

# 408 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u517 : string) (dtb_u_u522 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u527 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u530 = (((((v_packageEnvHash_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u517) dtb_u_u522) dtb_u_u527) in (let dtb_u_u531 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u522); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u522); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u522)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u530); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u522) } in (let dtb_u_u551 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u539 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u544 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u547 = (((((v_packageEnvHash_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u517) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u539)) dtb_u_u544) in (let dtb_u_u549 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u539); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u539); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u539)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u547); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u539) } in dtb_u_u549))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u522)) dtb_u_u527) in (let dtb_u_u553 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u531, dtb_u_u551)) in dtb_u_u553))))))))

# 408 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u530 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u531 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u530); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u551 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u539 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u544 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u547 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u539)) dtb_u_u544) in (let dtb_u_u549 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u539); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u539); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u539)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u547); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u539) } in dtb_u_u549))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u553 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u531, dtb_u_u551)) in dtb_u_u553)))))

# 508 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u555 : string) (dtb_u_u556 : string) (dtb_u_u557 : string) (dtb_u_u558 : string) (dtb_u_u564 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u569 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u572 = (((((v_pkgTableEff_u_udirect dtb_u_u555) dtb_u_u557) dtb_u_u558) dtb_u_u564) dtb_u_u569) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u555) dtb_u_u556) dtb_u_u557) dtb_u_u558) dtb_u_u564) dtb_u_u572)) dtb_u_u569))))))

# 508 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u572 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u572)) _u_ueffTok)))

# 551 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u573 : string) (dtb_u_u574 : string) (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u582 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u587 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u590 = (((((v_pkgTableEff_u_udirect dtb_u_u573) dtb_u_u575) dtb_u_u576) dtb_u_u582) dtb_u_u587) in ((Obj.magic (((Driver_dCompile_dScan.v_closureModsEff dtb_u_u573) dtb_u_u582) dtb_u_u590)) dtb_u_u587))))))

# 551 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u590 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((Driver_dCompile_dScan.v_closureModsEff nFs) ctx) dtb_u_u590)) _u_ueffTok)))

# 565 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u593 : string) (dtb_u_u594 : string) (dtb_u_u600 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u601 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u606 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u609 = (((((v_pkgTableEff_u_udirect dtb_u_u591) dtb_u_u593) dtb_u_u594) dtb_u_u601) dtb_u_u606) in (let dtb_u_u611 = ((v_ifaceModsWithRaw dtb_u_u609) ((v_closureModsOfRoots dtb_u_u600) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u601))) in dtb_u_u611))))))

# 565 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u609 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u611 = ((v_ifaceModsWithRaw dtb_u_u609) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) in dtb_u_u611)))

# 573 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u613 : string) (dtb_u_u614 : string) (dtb_u_u615 : string) (dtb_u_u616 : string) (dtb_u_u622 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u623 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u623).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u625 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u626 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u625))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u627) -> ((((((v_contextIfaceModsEff dtb_u_u613) dtb_u_u614) dtb_u_u615) dtb_u_u616) dtb_u_u622) dtb_u_u623)
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u625 = B_dData_dList.C_List_Nil in dtb_u_u625)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u627) -> ((Obj.magic ((((((v_contextIfaceModsEff nFs) nClock) nEnv) nProcess) raw) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u628 : string) (dtb_u_u629 : string) (dtb_u_u630 : string) (dtb_u_u631 : string) (dtb_u_u637 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u642 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u645 = ((((((v_ifaceModsEff_u_udirect dtb_u_u628) dtb_u_u629) dtb_u_u630) dtb_u_u631) dtb_u_u637) dtb_u_u642) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff dtb_u_u628) dtb_u_u630) dtb_u_u637) dtb_u_u645)) dtb_u_u642))))))

# 592 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u645 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff nFs) nEnv) ctx) dtb_u_u645)) _u_ueffTok)))

# 895 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u646 : string) (dtb_u_u647 : string) (dtb_u_u648 : string) (dtb_u_u649 : string) (dtb_u_u655 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u660 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u663 = ((((((v_ifaceModsEff_u_udirect dtb_u_u646) dtb_u_u647) dtb_u_u648) dtb_u_u649) dtb_u_u655) dtb_u_u660) in (let dtb_u_u665 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u655) dtb_u_u663)) in dtb_u_u665))))))

# 895 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u663 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u665 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u663)) in dtb_u_u665)))

# 932 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u674 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u675 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u683 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u667) dtb_u_u668) dtb_u_u674) dtb_u_u675) dtb_u_u680) in (if dtb_u_u683 then (let dtb_u_u691 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u667) dtb_u_u668) dtb_u_u674) dtb_u_u675) dtb_u_u680) in (let dtb_u_u693 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u675; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u691 } in dtb_u_u693)) else (let dtb_u_u696 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u675; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u696)))))))

# 932 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u683 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u683 then (let dtb_u_u691 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u693 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u691 } in dtb_u_u693)) else (let dtb_u_u696 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u696))))

# 963 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__119) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__120)
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (B_dData_dList.C_List__x58__x58_ (dtb__121, (v_readStates dtb__120)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 981 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (if ((B_dData_dString.v_startsWith (dtb__122 ^ ".")) mc1) then true else ((v_fromDirty dtb__123) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 976 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> (if ((v_fromDirty mc0) (dtb__124).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__125))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 973 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 988 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 997 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 950 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u721 : string) (dtb_u_u722 : string) (dtb_u_u723 : string) (dtb_u_u728 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u729 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u737 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u721) dtb_u_u722) dtb_u_u723) dtb_u_u728)) ((v_selfModsOf dtb_u_u728) dtb_u_u729)) dtb_u_u734) in (let dtb_u_u738 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u728) dtb_u_u729)) in (let dtb_u_u739 = (v_readStates dtb_u_u737) in (let dtb_u_u740 = ((B_dData_dList.v_filter (fun (dtb_u_u745 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u745) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u739))))) dtb_u_u738) in (let dtb_u_u741 = ((v_collectClean dtb_u_u740) dtb_u_u739) in (let dtb_u_u743 = (if ((B_dData_dList.v_length dtb_u_u741) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u741))) in dtb_u_u743))))))))))

# 950 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u737 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u738 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u739 = (v_readStates dtb_u_u737) in (let dtb_u_u740 = ((B_dData_dList.v_filter (fun (dtb_u_u745 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u745) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u739))))) dtb_u_u738) in (let dtb_u_u741 = ((v_collectClean dtb_u_u740) dtb_u_u739) in (let dtb_u_u743 = (if ((B_dData_dList.v_length dtb_u_u741) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u741))) in dtb_u_u743)))))))

# 297 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u755 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u756 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u761 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u764 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u746) dtb_u_u748) dtb_u_u749) dtb_u_u755) (dtb_u_u756).f_SplitInputs_siClosure) dtb_u_u761) in (let dtb_u_u766 = (match dtb_u_u764 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u768) -> dtb_u_u768
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u766))))))

# 297 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u764 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u766 = (match dtb_u_u764 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u768) -> dtb_u_u768
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u766)))

# 943 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u769 : string) (dtb_u_u770 : string) (dtb_u_u771 : string) (dtb_u_u772 : string) (dtb_u_u778 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u783 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u786 = ((((((v_ifaceModsEff_u_udirect dtb_u_u769) dtb_u_u770) dtb_u_u771) dtb_u_u772) dtb_u_u778) dtb_u_u783) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u769) dtb_u_u771) dtb_u_u772) dtb_u_u778) dtb_u_u786)) dtb_u_u783))))))

# 943 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u786 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u786)) _u_ueffTok)))

# 1009 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u787 : string) (dtb_u_u788 : string) (dtb_u_u789 : string) (dtb_u_u790 : string) (dtb_u_u796 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u801 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u804 = ((((((v_ifaceModsEff_u_udirect dtb_u_u787) dtb_u_u788) dtb_u_u789) dtb_u_u790) dtb_u_u796) dtb_u_u801) in (let dtb_u_u812 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u787) dtb_u_u789) dtb_u_u790) dtb_u_u796)) ((v_selfModsOf dtb_u_u796) dtb_u_u804)) dtb_u_u801) in (let dtb_u_u813 = ((v_selfModsOf dtb_u_u796) dtb_u_u804) in (let dtb_u_u814 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u813) in (let dtb_u_u815 = (v_readStates dtb_u_u812) in (let dtb_u_u816 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u815) in (let dtb_u_u817 = ((B_dData_dList.v_filter (fun (dtb_u_u831 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u831) dtb_u_u816)))) dtb_u_u814) in (let dtb_u_u818 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u815) + 1)) B_dData_dList.C_List_Nil) dtb_u_u815) in (let dtb_u_u819 = ((B_dData_dList.v_filter (fun (dtb_u_u830 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u830) dtb_u_u817)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u830) dtb_u_u818)) else false))) dtb_u_u814) in (let dtb_u_u820 = ((B_dData_dList.v_filter (fun (dtb_u_u829 : string) -> ((B_dData_dList.v_memName dtb_u_u829) dtb_u_u818))) dtb_u_u814) in (let dtb_u_u821 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u796) in (let dtb_u_u822 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u826 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u826)); " hit"]))) dtb_u_u819)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u827 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u827)); " stale:no-iface"]))) dtb_u_u817)) ((B_dData_dList.v_map (fun (dtb_u_u828 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u828)); " stale:reexport-dirty"]))) dtb_u_u820))) in (let dtb_u_u824 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u822) in dtb_u_u824)))))))))))))))))

# 1009 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u804 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u812 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u804)) _u_ueffTok) in (let dtb_u_u813 = ((v_selfModsOf ctx) dtb_u_u804) in (let dtb_u_u814 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u813) in (let dtb_u_u815 = (v_readStates dtb_u_u812) in (let dtb_u_u816 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u815) in (let dtb_u_u817 = ((B_dData_dList.v_filter (fun (dtb_u_u831 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u831) dtb_u_u816)))) dtb_u_u814) in (let dtb_u_u818 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u815) + 1)) B_dData_dList.C_List_Nil) dtb_u_u815) in (let dtb_u_u819 = ((B_dData_dList.v_filter (fun (dtb_u_u830 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u830) dtb_u_u817)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u830) dtb_u_u818)) else false))) dtb_u_u814) in (let dtb_u_u820 = ((B_dData_dList.v_filter (fun (dtb_u_u829 : string) -> ((B_dData_dList.v_memName dtb_u_u829) dtb_u_u818))) dtb_u_u814) in (let dtb_u_u821 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u822 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u826 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u826)); " hit"]))) dtb_u_u819)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u827 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u827)); " stale:no-iface"]))) dtb_u_u817)) ((B_dData_dList.v_map (fun (dtb_u_u828 : string) -> (String.concat "" ["explain "; dtb_u_u821; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u828)); " stale:reexport-dirty"]))) dtb_u_u820))) in (let dtb_u_u824 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u822) in dtb_u_u824))))))))))))))

# 1027 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1027 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1031 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1031 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1056 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u851 : string) (dtb_u_u852 : string) (dtb_u_u856 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u861 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u864 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u852) (dtb_u_u856).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u861) in (let dtb_u_u870 = Obj.obj ((((fun dtb_u_u874 dtb_u_u875 -> (Obj.repr ((fun (dtb_u_u876 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u877 = Obj.obj (dtb_u_u875) in (dtb_u_u874 (dtb_u_u877 dtb_u_u876))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u851) dtb_u_u864))) in (let dtb_u_u878 = (dtb_u_u870 dtb_u_u861) in (let dtb_u_u884 = Obj.obj ((((fun dtb_u_u888 dtb_u_u889 -> (Obj.repr ((fun (dtb_u_u890 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u891 = Obj.obj (dtb_u_u889) in (dtb_u_u888 (dtb_u_u891 dtb_u_u890))))))) (fun (dtb_u_u892 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u892))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u851) dtb_u_u864))) in (let dtb_u_u893 = (dtb_u_u884 dtb_u_u861) in (let dtb_u_u895 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u856).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u864; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u856).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u878; Driver_dIface.f_SourceInfo_siSize = dtb_u_u893 } } in dtb_u_u895))))))))))

# 1056 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u864 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u870 = Obj.obj ((((fun dtb_u_u874 dtb_u_u875 -> (Obj.repr ((fun (dtb_u_u876 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u877 = Obj.obj (dtb_u_u875) in (dtb_u_u874 (dtb_u_u877 dtb_u_u876))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u864))) in (let dtb_u_u878 = (dtb_u_u870 _u_ueffTok) in (let dtb_u_u884 = Obj.obj ((((fun dtb_u_u888 dtb_u_u889 -> (Obj.repr ((fun (dtb_u_u890 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u891 = Obj.obj (dtb_u_u889) in (dtb_u_u888 (dtb_u_u891 dtb_u_u890))))))) (fun (dtb_u_u892 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u892))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u864))) in (let dtb_u_u893 = (dtb_u_u884 _u_ueffTok) in (let dtb_u_u895 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u864; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u878; Driver_dIface.f_SourceInfo_siSize = dtb_u_u893 } } in dtb_u_u895)))))))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1071 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> true
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u906 : string) (dtb_u_u907 : string) (dtb_u_u908 : string) (dtb_u_u909 : string) (dtb_u_u915 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u916 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u916) = "") then (let dtb_u_u918 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u919 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u918)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u916)) then (let dtb_u_u921 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u922 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u921)))) else (Obj.repr ((fun (dtb_u_u927 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u930 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u906) dtb_u_u907) dtb_u_u908) dtb_u_u909) dtb_u_u915) dtb_u_u916) dtb_u_u927) in (let dtb_u_u932 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u930)) in dtb_u_u932))))))))

# 580 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u918 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u918) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u921 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u921) else (let dtb_u_u930 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u932 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u930)) in dtb_u_u932)))))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 741 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__148)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 705 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u941 : string) (dtb_u_u942 : string) (dtb_u_u946 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u947 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u948 : string) -> (Obj.repr ((fun (dtb_u_u953 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u956 = (((((v_probePairs_u_udirect dtb_u_u941) dtb_u_u942) dtb_u_u946) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u948)) dtb_u_u947)) dtb_u_u953) in (let dtb_u_u957 = ((B_dData_dList.v_map (fun (dtb_u_u962 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u962))))) dtb_u_u956) in (let dtb_u_u958 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u946) dtb_u_u948) dtb_u_u947)) in (let dtb_u_u960 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u958) dtb_u_u957) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u956))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u960))))))))

# 705 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u956 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u957 = ((B_dData_dList.v_map (fun (dtb_u_u962 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u962))))) dtb_u_u956) in (let dtb_u_u958 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u960 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u958) dtb_u_u957) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u956))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u960)))))

# 1087 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__151) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__152)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u967 : string) -> (Obj.repr ((fun (dtb_u_u974 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u977 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u967) "VUNA_IFACE_WRITE") dtb_u_u974) in (let dtb_u_u979 = (dtb_u_u977 <> "0") in dtb_u_u979))))))

# 1098 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u977 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u979 = (dtb_u_u977 <> "0") in dtb_u_u979)))

# 1197 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((B_dData_dList.v_memName (dtb__155).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__156) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__155).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__156) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__157) in (let h2 = (Driver_dIface.v_hashOfIface dtb__157) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__157); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__158) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1234 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u992 : string) -> (Obj.repr ((fun (dtb_u_u999 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1002 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u992) "VUNA_IFACE_SELFTEST") dtb_u_u999) in (let dtb_u_u1004 = (dtb_u_u1002 = "1") in dtb_u_u1004))))))

# 1234 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1002 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1004 = (dtb_u_u1002 = "1") in dtb_u_u1004)))

# 1037 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1006 : string) (dtb_u_u1009 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1014 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1017 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1006) dtb_u_u1014) in (let dtb_u_u1019 = (if dtb_u_u1017 then ((Driver_dIface.v_hashOfIface dtb_u_u1009) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1009)) else true) in dtb_u_u1019))))))

# 1037 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1017 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1019 = (if dtb_u_u1017 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1019)))

# 1208 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1021 : string) (dtb_u_u1024 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1029 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1032 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1021) dtb_u_u1029) in (let dtb_u_u1034 = (if dtb_u_u1032 then (v_ifaceSelfCheckGo dtb_u_u1024) else true) in dtb_u_u1034))))))

# 1208 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1032 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1034 = (if dtb_u_u1032 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1034)))

# 1111 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1036 : string) (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1039 : string) (dtb_u_u1045 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1046 : Driver_dDt.t_CheckedPackage) (dtb_u_u1047 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1048 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1045) = "") then (let dtb_u_u1050 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1051 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1050)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1045)) then (let dtb_u_u1053 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1054 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1053)))) else (Obj.repr ((fun (dtb_u_u1059 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1062 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1036) dtb_u_u1038) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1045)) dtb_u_u1059) in (let dtb_u_u1063 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1071 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1037) dtb_u_u1059) in (let dtb_u_u1077 = Obj.obj ((match dtb_u_u1047 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1079) -> (let dtb_u_u1081 = dtb_u_u1079 in (Obj.repr ((fun (dtb_u_u1082 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1081))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1036) dtb_u_u1037) dtb_u_u1038) dtb_u_u1039) dtb_u_u1045)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1083 = (dtb_u_u1077 dtb_u_u1059) in (let dtb_u_u1091 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1037) dtb_u_u1059) in (let dtb_u_u1099 = (((((v_ownSourceInfos_u_udirect dtb_u_u1036) dtb_u_u1038) dtb_u_u1045) dtb_u_u1083) dtb_u_u1059) in (let dtb_u_u1107 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1037) dtb_u_u1059) in (let dtb_u_u1108 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1045) dtb_u_u1083)) in (let dtb_u_u1109 = ((v_selfModsOf dtb_u_u1045) dtb_u_u1083) in (let dtb_u_u1110 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1048) in (let dtb_u_u1111 = ((v_exportedOwnOf dtb_u_u1045) dtb_u_u1109) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1045)) dtb_u_u1099) dtb_u_u1108) (dtb_u_u1046).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1048) (dtb_u_u1046).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1046).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1046).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1045)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1112) -> (let dtb_u_u1113 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1112))) else 0) in (let dtb_u_u1115 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1115))
  | Base_dDiag.C_Check_OkC (dtb_u_u1117) -> (let dtb_u_u1125 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1037) dtb_u_u1059) in (let dtb_u_u1126 = ((v_missingNamesOf dtb_u_u1111) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1117)) in (let dtb_u_u1127 = ((B_dData_dList.v_filter (fun (dtb_u_u1172 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1172)) dtb_u_u1110)))) dtb_u_u1117) in (if ((B_dData_dList.v_length dtb_u_u1126) > 0) then (let dtb_u_u1128 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1109)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1111)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1117)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1126)])) else 0) in (let dtb_u_u1130 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1130)) else (let dtb_u_u1139 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1038) dtb_u_u1127) dtb_u_u1059) in (if (B_dData_dBool.v_not dtb_u_u1139) then (let dtb_u_u1140 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1127)))) else 0) in (let dtb_u_u1142 = (Base_dDiag.C_Check_OkC (dtb_u_u1117)) in dtb_u_u1142)) else (let dtb_u_u1151 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1059) in (let dtb_u_u1159 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1036) dtb_u_u1038) dtb_u_u1045) dtb_u_u1109) dtb_u_u1127) dtb_u_u1059) in (let dtb_u_u1167 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1037) dtb_u_u1059) in (let dtb_u_u1168 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1159); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1117)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1109)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1091 - dtb_u_u1071) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1107 - dtb_u_u1091) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1125 - dtb_u_u1107) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1167 - dtb_u_u1125) / 1000)); "ms"])) else 0) in (let dtb_u_u1170 = (Base_dDiag.C_Check_OkC (dtb_u_u1117)) in dtb_u_u1170)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1111 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1050 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1050) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1053 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1053) else (let dtb_u_u1062 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1063 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1071 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1077 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1079) -> (let dtb_u_u1081 = dtb_u_u1079 in (Obj.repr ((fun (dtb_u_u1082 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1081))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1083 = (dtb_u_u1077 _u_ueffTok) in (let dtb_u_u1091 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1099 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1083) _u_ueffTok) in (let dtb_u_u1107 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1108 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1083)) in (let dtb_u_u1109 = ((v_selfModsOf ctx) dtb_u_u1083) in (let dtb_u_u1110 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1111 = ((v_exportedOwnOf ctx) dtb_u_u1109) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1099) dtb_u_u1108) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1112) -> (let dtb_u_u1113 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1112))) else 0) in (let dtb_u_u1115 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1115))
  | Base_dDiag.C_Check_OkC (dtb_u_u1117) -> (let dtb_u_u1125 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1126 = ((v_missingNamesOf dtb_u_u1111) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1117)) in (let dtb_u_u1127 = ((B_dData_dList.v_filter (fun (dtb_u_u1172 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1172)) dtb_u_u1110)))) dtb_u_u1117) in (if ((B_dData_dList.v_length dtb_u_u1126) > 0) then (let dtb_u_u1128 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1109)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1111)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1117)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1126)])) else 0) in (let dtb_u_u1130 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1130)) else (let dtb_u_u1139 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1127) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1139) then (let dtb_u_u1140 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1127)))) else 0) in (let dtb_u_u1142 = (Base_dDiag.C_Check_OkC (dtb_u_u1117)) in dtb_u_u1142)) else (let dtb_u_u1151 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1159 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1109) dtb_u_u1127) _u_ueffTok) in (let dtb_u_u1167 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1168 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1159); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1117)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1109)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1091 - dtb_u_u1071) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1107 - dtb_u_u1091) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1125 - dtb_u_u1107) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1167 - dtb_u_u1125) / 1000)); "ms"])) else 0) in (let dtb_u_u1170 = (Base_dDiag.C_Check_OkC (dtb_u_u1117)) in dtb_u_u1170)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1105 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1173 : string) (dtb_u_u1174 : string) (dtb_u_u1175 : string) (dtb_u_u1176 : string) (dtb_u_u1182 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1183 : Driver_dDt.t_CheckedPackage) (dtb_u_u1184 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1185 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1190 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1193 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1175) dtb_u_u1190) in (if (B_dData_dBool.v_not dtb_u_u1193) then (let dtb_u_u1195 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1195) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1173) dtb_u_u1174) dtb_u_u1175) dtb_u_u1176) dtb_u_u1182) dtb_u_u1183) dtb_u_u1184) dtb_u_u1185)) dtb_u_u1190)))))))

# 1105 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1193 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1193) then (let dtb_u_u1195 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1195) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1197 : string) (dtb_u_u1198 : string) (dtb_u_u1199 : string) (dtb_u_u1200 : string) (dtb_u_u1206 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1207 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1208 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1209 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (dtb_u_u1210 : string) -> (match dtb_u_u1209 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1211) -> (match dtb_u_u1211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1213 } -> (Obj.repr ((fun (dtb_u_u1218 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1221 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1197) dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1206) dtb_u_u1213) dtb_u_u1207) dtb_u_u1208) dtb_u_u1218) in (match dtb_u_u1221 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1222) -> (let dtb_u_u1224 = (Base_dDiag.C_Check_ErrC (dtb_u_u1222)) in dtb_u_u1224)
  | Base_dDiag.C_Check_OkC (dtb_u_u1226) -> (let dtb_u_u1234 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1197) dtb_u_u1199) dtb_u_u1200) dtb_u_u1206) dtb_u_u1210) (Driver_dSplit.v_canonicalTopo dtb_u_u1212)) dtb_u_u1218) in (let dtb_u_u1236 = (match dtb_u_u1234 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1238) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1238))
  | Base_dDiag.C_Check_OkC (dtb_u_u1239) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1239; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1213).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1236))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (let dtb_u_u1242 = (Base_dDiag.C_Check_ErrC (dtb_u_u1240)) in (Obj.repr ((fun (dtb_u_u1243 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1242))))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1211) -> (match dtb_u_u1211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1213 } -> (let dtb_u_u1221 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1213) mc1) mc2) _u_ueffTok) in (match dtb_u_u1221 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1222) -> (let dtb_u_u1224 = (Base_dDiag.C_Check_ErrC (dtb_u_u1222)) in dtb_u_u1224)
  | Base_dDiag.C_Check_OkC (dtb_u_u1226) -> (let dtb_u_u1234 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1212)) _u_ueffTok) in (let dtb_u_u1236 = (match dtb_u_u1234 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1238) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1238))
  | Base_dDiag.C_Check_OkC (dtb_u_u1239) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1239; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1213).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1236))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (let dtb_u_u1242 = (Base_dDiag.C_Check_ErrC (dtb_u_u1240)) in dtb_u_u1242)
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1244 : string) (dtb_u_u1245 : string) (dtb_u_u1246 : string) (dtb_u_u1247 : string) (dtb_u_u1248 : string) (dtb_u_u1255 : t_SplitInputs) (dtb_u_u1256 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1257 : string) (dtb_u_u1258 : bool) (dtb_u_u1259 : string) -> (Obj.repr ((fun (dtb_u_u1264 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1267 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1244) dtb_u_u1246) dtb_u_u1247) dtb_u_u1248) dtb_u_u1256) dtb_u_u1255) dtb_u_u1264) in (let dtb_u_u1275 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1244) dtb_u_u1245) dtb_u_u1246) dtb_u_u1247) dtb_u_u1248) dtb_u_u1256) (dtb_u_u1255).f_SplitInputs_siDepIfaces) dtb_u_u1257) dtb_u_u1258) dtb_u_u1264) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1244) dtb_u_u1246) dtb_u_u1247) dtb_u_u1248) dtb_u_u1256) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1255).f_SplitInputs_siClosure))) dtb_u_u1267) dtb_u_u1275) dtb_u_u1259)) dtb_u_u1264)))))))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1267 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1275 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1267) dtb_u_u1275) outDir)) _u_ueffTok))))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 309 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1292 : string) (dtb_u_u1293 : string) (dtb_u_u1294 : string) (dtb_u_u1295 : string) (dtb_u_u1296 : string) (dtb_u_u1303 : t_SplitInputs) (dtb_u_u1304 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1305 : string) (dtb_u_u1306 : bool) (dtb_u_u1307 : string) -> (Obj.repr ((fun (dtb_u_u1312 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1315 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1292) dtb_u_u1293) dtb_u_u1294) dtb_u_u1295) dtb_u_u1296) dtb_u_u1304) (dtb_u_u1303).f_SplitInputs_siDepIfaces) dtb_u_u1305) dtb_u_u1306) dtb_u_u1312) in (let dtb_u_u1323 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1292) dtb_u_u1293) dtb_u_u1295) dtb_u_u1296) dtb_u_u1304) dtb_u_u1305) dtb_u_u1306) dtb_u_u1312) in (let dtb_u_u1324 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1305)) else 0) in (let dtb_u_u1330 = Obj.obj ((let dtb_u_u1333 = ((((v_auditCompare "compile") dtb_u_u1305) (v_splitSignatureOf dtb_u_u1315)) (v_splitSignatureOf dtb_u_u1323)) in (Obj.repr ((fun (dtb_u_u1334 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1333))))) in (let dtb_u_u1335 = (dtb_u_u1330 dtb_u_u1312) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (let dtb_u_u1338 = (Base_dDiag.C_Check_ErrC (dtb_u_u1336)) in dtb_u_u1338)
  | Base_dDiag.C_Check_OkC (dtb_u_u1340) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1292) dtb_u_u1294) dtb_u_u1295) dtb_u_u1296) dtb_u_u1304) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1303).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1315) dtb_u_u1307)) dtb_u_u1312)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 309 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1315 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1323 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1324 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1330 = Obj.obj ((let dtb_u_u1333 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1315)) (v_splitSignatureOf dtb_u_u1323)) in (Obj.repr ((fun (dtb_u_u1334 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1333))))) in (let dtb_u_u1335 = (dtb_u_u1330 _u_ueffTok) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (let dtb_u_u1338 = (Base_dDiag.C_Check_ErrC (dtb_u_u1336)) in dtb_u_u1338)
  | Base_dDiag.C_Check_OkC (dtb_u_u1340) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1315) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1341 : string) (dtb_u_u1342 : string) (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1352 : t_SplitInputs) (dtb_u_u1353 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1354 : string) (dtb_u_u1355 : bool) (dtb_u_u1356 : string) -> (Obj.repr ((fun (dtb_u_u1361 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1364 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1344) dtb_u_u1361) in (if dtb_u_u1364 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1341) dtb_u_u1342) dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1352) dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1356)) dtb_u_u1361) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1341) dtb_u_u1342) dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1352) dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1356)) dtb_u_u1361)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1364 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1364 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1246 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1365 : string) (dtb_u_u1366 : string) (dtb_u_u1367 : string) (dtb_u_u1368 : string) (dtb_u_u1374 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1375 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1376 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1377 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1382 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1383 = Obj.obj (dtb_u_u1377) in (let dtb_u_u1385 = (dtb_u_u1383 dtb_u_u1382) in (match dtb_u_u1385 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1386) -> (let dtb_u_u1388 = (Base_dDiag.C_Check_ErrC (dtb_u_u1386)) in dtb_u_u1388)
  | Base_dDiag.C_Check_OkC (dtb_u_u1390) -> (let dtb_u_u1398 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) dtb_u_u1368) dtb_u_u1374) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1390)) dtb_u_u1375) dtb_u_u1376) dtb_u_u1382) in (match dtb_u_u1398 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (let dtb_u_u1401 = (Base_dDiag.C_Check_ErrC (dtb_u_u1399)) in dtb_u_u1401)
  | Base_dDiag.C_Check_OkC (dtb_u_u1403) -> (let dtb_u_u1405 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1390); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1403 })) in dtb_u_u1405)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1246 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1383 = Obj.obj (checked) in (let dtb_u_u1385 = (dtb_u_u1383 _u_ueffTok) in (match dtb_u_u1385 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1386) -> (let dtb_u_u1388 = (Base_dDiag.C_Check_ErrC (dtb_u_u1386)) in dtb_u_u1388)
  | Base_dDiag.C_Check_OkC (dtb_u_u1390) -> (let dtb_u_u1398 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1390)) pre) clean) _u_ueffTok) in (match dtb_u_u1398 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (let dtb_u_u1401 = (Base_dDiag.C_Check_ErrC (dtb_u_u1399)) in dtb_u_u1401)
  | Base_dDiag.C_Check_OkC (dtb_u_u1403) -> (let dtb_u_u1405 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1390); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1403 })) in dtb_u_u1405)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1240 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1240 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 820 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1419 : string) (dtb_u_u1420 : string) (dtb_u_u1421 : string) (dtb_u_u1422 : string) (dtb_u_u1428 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1429 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1430 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1431 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1436 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1439 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1419) dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1428) dtb_u_u1429) dtb_u_u1436) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1419) dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1429) dtb_u_u1439) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1419) dtb_u_u1421) dtb_u_u1422) dtb_u_u1429) dtb_u_u1430))) dtb_u_u1436)))))))

# 820 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1431 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1439 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1439) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1260 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1440 : string) (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1447 : bool) (dtb_u_u1448 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1449 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1447 then (let dtb_u_u1451 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1452 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1451)))) else (Obj.repr ((fun (dtb_u_u1457 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1460 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1440) dtb_u_u1441) dtb_u_u1442) dtb_u_u1448) dtb_u_u1449) dtb_u_u1457) in (let dtb_u_u1462 = (match dtb_u_u1460 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1464) -> dtb_u_u1464
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1462)))))))

# 1260 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1451 = B_dData_dList.C_List_Nil in dtb_u_u1451) else (let dtb_u_u1460 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1462 = (match dtb_u_u1460 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1464) -> dtb_u_u1464
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1462))))

# 146 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1465 : string) (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1468 : string) (dtb_u_u1474 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1475 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1476 : int) (dtb_u_u1477 : bool) (dtb_u_u1478 : t_CheckScopes) (dtb_u_u1479 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1484 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1487 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1465) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1479)) dtb_u_u1484) in (if dtb_u_u1487 then (let dtb_u_u1493 = Obj.obj ((if (dtb_u_u1478).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) dtb_u_u1468) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1474) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1479)))) else (let dtb_u_u1496 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1497 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1496)))))) in (let dtb_u_u1498 = (dtb_u_u1493 dtb_u_u1484) in (if (B_dData_dBool.v_not (dtb_u_u1478).f_CheckScopes_csLib) then (let dtb_u_u1500 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1500) else (let dtb_u_u1502 = ((v_ownLibModuleNames dtb_u_u1475) dtb_u_u1479) in (let dtb_u_u1503 = (let dtb_u_u1531 = dtb_u_u1498 in (match dtb_u_u1531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1532) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1533) -> (match dtb_u_u1533 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1534; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1535 } -> dtb_u_u1535
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1502) = 0) then (let dtb_u_u1505 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1505) else (let dtb_u_u1514 = ((v_elabFullRequested_u_udirect dtb_u_u1467) dtb_u_u1484) in (let dtb_u_u1515 = (if (dtb_u_u1478).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1502) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1503)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1514) then dtb_u_u1515 else false) then (let dtb_u_u1516 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1502)))) else 0) in (let dtb_u_u1518 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1518)) else (let dtb_u_u1527 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) dtb_u_u1468) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1474) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1502))) dtb_u_u1484) in (let dtb_u_u1529 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1498)) (v_dropSecondOk dtb_u_u1527)) in dtb_u_u1529))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1479) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1478).f_CheckScopes_csLib then (let dtb_u_u1537 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1479) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1479)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1479)) in dtb_u_u1537) else (let dtb_u_u1540 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1540))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1542) -> (if (B_dData_dBool.v_not (dtb_u_u1478).f_CheckScopes_csLib) then (let dtb_u_u1544 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1544) else (let dtb_u_u1553 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) dtb_u_u1468) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1474) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1542))) dtb_u_u1484) in (let dtb_u_u1555 = (v_dropSecondOk dtb_u_u1553) in dtb_u_u1555)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 612 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1557 : string) (dtb_u_u1558 : string) (dtb_u_u1559 : string) (dtb_u_u1560 : string) (dtb_u_u1566 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1567 : int) (dtb_u_u1568 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1569 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1568).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1571 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1572 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1571))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1573) -> (Obj.repr ((fun (dtb_u_u1578 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1581 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1557) dtb_u_u1558) dtb_u_u1559) dtb_u_u1560) dtb_u_u1566) dtb_u_u1567) dtb_u_u1568) dtb_u_u1569) dtb_u_u1578) in (match dtb_u_u1581 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1582 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1584 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1584))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586) -> (let dtb_u_u1588 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1586))) in dtb_u_u1588)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 676 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1592 : string) (dtb_u_u1593 : string) (dtb_u_u1599 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1600 : int) (dtb_u_u1601 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1602 : string) -> (if (dtb_u_u1600 <= 0) then (let dtb_u_u1604 = false in (Obj.repr ((fun (dtb_u_u1605 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1604)))) else (match ((v_findDepPackage dtb_u_u1602) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1601)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1607 = false in (Obj.repr ((fun (dtb_u_u1608 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1607))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1609) -> (let dtb_u_u1610 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1602)) else 0) in (Obj.repr ((fun (dtb_u_u1615 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1618 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1615) in (let dtb_u_u1626 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1593) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1609))) dtb_u_u1599) (dtb_u_u1600 - 1)) false) v_checkScopesLib) dtb_u_u1609) dtb_u_u1615) in (let dtb_u_u1628 = (match dtb_u_u1626 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1630) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1631) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1628)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 694 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1632 : string) (dtb_u_u1633 : string) (dtb_u_u1634 : string) (dtb_u_u1635 : string) (dtb_u_u1641 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1642 : int) (dtb_u_u1643 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1644 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1645 : string) -> (Obj.repr ((fun (dtb_u_u1650 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1653 = ((((((v_probeRequired_u_udirect dtb_u_u1632) dtb_u_u1634) dtb_u_u1643) dtb_u_u1644) dtb_u_u1645) dtb_u_u1650) in (match dtb_u_u1653 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1654) -> (let dtb_u_u1656 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1654)) in dtb_u_u1656)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1665 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1632) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1641) dtb_u_u1642) dtb_u_u1643) dtb_u_u1645) dtb_u_u1650) in (if dtb_u_u1665 then ((Obj.magic (((((v_probeRequired dtb_u_u1632) dtb_u_u1634) dtb_u_u1643) dtb_u_u1644) dtb_u_u1645)) dtb_u_u1650) else (let dtb_u_u1667 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1667)))
  | _ -> failwith "DT: impossible branch"
))))))
# 714 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1669 : string) (dtb_u_u1670 : string) (dtb_u_u1671 : string) (dtb_u_u1672 : string) (dtb_u_u1678 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1679 : int) (dtb_u_u1680 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1681 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1682 : string B_dData_dList.t_List) (dtb_u_u1683 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u1682 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1684, dtb_u_u1685) -> (Obj.repr ((fun (dtb_u_u1690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1693 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1669) dtb_u_u1670) dtb_u_u1671) dtb_u_u1672) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1681) dtb_u_u1684) dtb_u_u1690) in (match dtb_u_u1693 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1695 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1695)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1697) -> ((Obj.magic ((((((((((v_goPkgsAt dtb_u_u1669) dtb_u_u1670) dtb_u_u1671) dtb_u_u1672) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1681) dtb_u_u1685) ((B_dData_dList.v_append dtb_u_u1683) dtb_u_u1697))) dtb_u_u1690)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1683) then (let dtb_u_u1698 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1700 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1701 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1700))))) else (let dtb_u_u1703 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1683)) in (Obj.repr ((fun (dtb_u_u1704 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1703)))))
  | _ -> failwith "DT: impossible branch"
))
# 755 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 768 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1718 : string) (dtb_u_u1719 : string) (dtb_u_u1720 : string) (dtb_u_u1721 : string) (dtb_u_u1727 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1728 : int) (dtb_u_u1729 : bool) (dtb_u_u1730 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1731 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1736 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1739 = ((v_elabFullRequested_u_udirect dtb_u_u1720) dtb_u_u1736) in (if dtb_u_u1739 then ((Obj.magic (((((((v_fullCheckTarget dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1727) dtb_u_u1730) dtb_u_u1731)) dtb_u_u1736) else (let dtb_u_u1747 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1727) dtb_u_u1730) dtb_u_u1736) in (let dtb_u_u1755 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1720) dtb_u_u1736) in (if dtb_u_u1755 then ((Obj.magic ((((((((((v_auditCheckAt dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1727) dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1747) dtb_u_u1731)) dtb_u_u1736) else (let dtb_u_u1763 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1727) dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1747) dtb_u_u1731) dtb_u_u1736) in (let dtb_u_u1771 = (((((((v_cleanForWrite_u_udirect dtb_u_u1718) dtb_u_u1720) dtb_u_u1721) dtb_u_u1729) dtb_u_u1730) dtb_u_u1747) dtb_u_u1736) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1730) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1747))) dtb_u_u1771) (let dtb_u_u1773 = dtb_u_u1763 in (Obj.repr ((fun (dtb_u_u1774 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1773)))))) dtb_u_u1736))))))))))))
# 788 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1775 : string) (dtb_u_u1776 : string) (dtb_u_u1777 : string) (dtb_u_u1778 : string) (dtb_u_u1784 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1785 : int) (dtb_u_u1786 : bool) (dtb_u_u1787 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1788 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1789 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1794 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1797 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1775) dtb_u_u1776) dtb_u_u1777) dtb_u_u1778) dtb_u_u1784) dtb_u_u1785) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) in (match dtb_u_u1797 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1798 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1775) dtb_u_u1777) dtb_u_u1778) dtb_u_u1787) dtb_u_u1789)) dtb_u_u1794))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1799) -> (let dtb_u_u1807 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1775) dtb_u_u1777) dtb_u_u1778) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) in (match dtb_u_u1807 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1808) -> (let dtb_u_u1809 = (if dtb_u_u1786 then B_dData_dList.C_List_Nil else dtb_u_u1808) in (let dtb_u_u1810 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1787)))) else 0) in (let dtb_u_u1811 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1809)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1775) dtb_u_u1777) dtb_u_u1778) dtb_u_u1787) dtb_u_u1789) dtb_u_u1799) dtb_u_u1809)) dtb_u_u1794))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1812 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1787)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1775) dtb_u_u1777) dtb_u_u1778) dtb_u_u1787) dtb_u_u1789) dtb_u_u1799)) dtb_u_u1794))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 830 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1813 : string) (dtb_u_u1814 : string) (dtb_u_u1815 : string) (dtb_u_u1816 : string) (dtb_u_u1822 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1823 : int) (dtb_u_u1824 : bool) (dtb_u_u1825 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1826 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1827 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1828 = (Driver_dDt.v_targetSubject dtb_u_u1827) in (let dtb_u_u1829 = (Driver_dDt.v_targetSubjectKind dtb_u_u1827) in (let dtb_u_u1830 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1829; " entry="; dtb_u_u1828])) else 0) in (Obj.repr ((fun (dtb_u_u1835 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1838 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1813) dtb_u_u1814) dtb_u_u1815) dtb_u_u1816) dtb_u_u1822) dtb_u_u1823) dtb_u_u1824) dtb_u_u1825) dtb_u_u1826) dtb_u_u1827) dtb_u_u1835) in (let dtb_u_u1846 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1813) dtb_u_u1815) dtb_u_u1816) dtb_u_u1825) dtb_u_u1827) dtb_u_u1835) in (let dtb_u_u1852 = Obj.obj ((let dtb_u_u1855 = ((((v_auditCompare dtb_u_u1829) dtb_u_u1828) (v_checkSignatureOf dtb_u_u1838)) (v_checkSignatureOf dtb_u_u1846)) in (Obj.repr ((fun (dtb_u_u1856 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1855))))) in (let dtb_u_u1857 = (dtb_u_u1852 dtb_u_u1835) in (match dtb_u_u1857 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1858) -> (let dtb_u_u1860 = (Base_dDiag.C_Check_ErrC (dtb_u_u1858)) in dtb_u_u1860)
  | Base_dDiag.C_Check_OkC (dtb_u_u1862) -> (let dtb_u_u1870 = (((((((v_cleanForWrite_u_udirect dtb_u_u1813) dtb_u_u1815) dtb_u_u1816) dtb_u_u1824) dtb_u_u1825) dtb_u_u1826) dtb_u_u1835) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1813) dtb_u_u1814) dtb_u_u1815) dtb_u_u1816) dtb_u_u1825) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1826))) dtb_u_u1870) (let dtb_u_u1872 = dtb_u_u1838 in (Obj.repr ((fun (dtb_u_u1873 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1872)))))) dtb_u_u1835))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 146 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1487 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1487 then (let dtb_u_u1493 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) else (let dtb_u_u1496 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1497 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1496)))))) in (let dtb_u_u1498 = (dtb_u_u1493 _u_ueffTok) in (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1500 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1500) else (let dtb_u_u1502 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1503 = (let dtb_u_u1531 = dtb_u_u1498 in (match dtb_u_u1531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1532) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1533) -> (match dtb_u_u1533 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1534; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1535 } -> dtb_u_u1535
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1502) = 0) then (let dtb_u_u1505 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1505) else (let dtb_u_u1514 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1515 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1502) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1503)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1514) then dtb_u_u1515 else false) then (let dtb_u_u1516 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1502)))) else 0) in (let dtb_u_u1518 = (v_dropSecondOk dtb_u_u1498) in dtb_u_u1518)) else (let dtb_u_u1527 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1502))) _u_ueffTok) in (let dtb_u_u1529 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1498)) (v_dropSecondOk dtb_u_u1527)) in dtb_u_u1529))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1537 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1537) else (let dtb_u_u1540 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1540))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1542) -> (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1544 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1544) else (let dtb_u_u1553 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1542))) _u_ueffTok) in (let dtb_u_u1555 = (v_dropSecondOk dtb_u_u1553) in dtb_u_u1555)))
  | _ -> failwith "DT: impossible branch"
))))
# 612 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1571 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1571)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1573) -> (let dtb_u_u1581 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1581 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1582 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1584 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1584))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586) -> (let dtb_u_u1588 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1586))) in dtb_u_u1588)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 676 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1604 = false in dtb_u_u1604) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1607 = false in dtb_u_u1607)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1609) -> (let dtb_u_u1610 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1618 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1626 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1609))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1609) _u_ueffTok) in (let dtb_u_u1628 = (match dtb_u_u1626 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1630) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1631) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1628))))
  | _ -> failwith "DT: impossible branch"
)))
# 694 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1653 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1653 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1654) -> (let dtb_u_u1656 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1654)) in dtb_u_u1656)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1665 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1665 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1667 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1667)))
  | _ -> failwith "DT: impossible branch"
)))
# 714 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1684, dtb_u_u1685) -> (let dtb_u_u1693 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1684) _u_ueffTok) in (match dtb_u_u1693 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1695 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1695)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1697) -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1685) ((B_dData_dList.v_append mc5) dtb_u_u1697))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1698 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1700 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1700)) else (let dtb_u_u1703 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1703))
  | _ -> failwith "DT: impossible branch"
))
# 755 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 768 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1739 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1739 then ((Obj.magic (((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) raw) ctx) target)) _u_ueffTok) else (let dtb_u_u1747 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1755 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1755 then ((Obj.magic ((((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1747) target)) _u_ueffTok) else (let dtb_u_u1763 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1747) target) _u_ueffTok) in (let dtb_u_u1771 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1747) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1747))) dtb_u_u1771) (let dtb_u_u1773 = dtb_u_u1763 in (Obj.repr ((fun (dtb_u_u1774 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1773)))))) _u_ueffTok)))))))))
# 788 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1797 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1797 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1798 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1799) -> (let dtb_u_u1807 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1807 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1808) -> (let dtb_u_u1809 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1808) in (let dtb_u_u1810 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1811 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1809)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1799) dtb_u_u1809)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1812 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1799)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 830 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1828 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1829 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1830 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1829; " entry="; dtb_u_u1828])) else 0) in (let dtb_u_u1838 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1846 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1852 = Obj.obj ((let dtb_u_u1855 = ((((v_auditCompare dtb_u_u1829) dtb_u_u1828) (v_checkSignatureOf dtb_u_u1838)) (v_checkSignatureOf dtb_u_u1846)) in (Obj.repr ((fun (dtb_u_u1856 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1855))))) in (let dtb_u_u1857 = (dtb_u_u1852 _u_ueffTok) in (match dtb_u_u1857 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1858) -> (let dtb_u_u1860 = (Base_dDiag.C_Check_ErrC (dtb_u_u1858)) in dtb_u_u1860)
  | Base_dDiag.C_Check_OkC (dtb_u_u1862) -> (let dtb_u_u1870 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1870) (let dtb_u_u1872 = dtb_u_u1838 in (Obj.repr ((fun (dtb_u_u1873 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1872)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1876 : string) (dtb_u_u1877 : string) (dtb_u_u1883 : bool) (dtb_u_u1884 : bool) (dtb_u_u1885 : t_CheckScopes) (dtb_u_u1886 : Frontend_dPackages_dPkg.t_Package) -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage dtb_u_u1885)) then (let dtb_u_u1888 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1889 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1888)))) else (Obj.repr ((fun (dtb_u_u1894 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1897 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1874) dtb_u_u1876) dtb_u_u1886) dtb_u_u1894) in (match dtb_u_u1897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (let dtb_u_u1900 = (Base_dDiag.C_Check_ErrC (dtb_u_u1898)) in dtb_u_u1900)
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> (let dtb_u_u1903 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1883) dtb_u_u1902) in (let dtb_u_u1911 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1874) dtb_u_u1875) dtb_u_u1876) dtb_u_u1877) dtb_u_u1903) dtb_u_u1894) in ((Obj.magic ((((((((((v_checkPackageAt dtb_u_u1874) dtb_u_u1875) dtb_u_u1876) dtb_u_u1877) dtb_u_u1903) dtb_u_u1911) 64) dtb_u_u1884) dtb_u_u1885) dtb_u_u1886)) dtb_u_u1894)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u1888 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1888) else (let dtb_u_u1897 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (let dtb_u_u1900 = (Base_dDiag.C_Check_ErrC (dtb_u_u1898)) in dtb_u_u1900)
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> (let dtb_u_u1903 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1902) in (let dtb_u_u1911 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u1903) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPackageAt nFs) nClock) nEnv) nProcess) dtb_u_u1903) dtb_u_u1911) 64) wantWarnings) scopes) pkg)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 606 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u1912 : string) (dtb_u_u1913 : string) (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1922 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1927 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1930 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1915) dtb_u_u1921) dtb_u_u1927) in ((Obj.magic ((((((((v_depIfacesOfWithAt dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1915) dtb_u_u1930) 64) dtb_u_u1921) dtb_u_u1922)) dtb_u_u1927))))))

# 606 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1930 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) dtb_u_u1930) 64) ctx) mods)) _u_ueffTok)))

# 1278 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1934 : string) (dtb_u_u1940 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1945 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1948 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1934) dtb_u_u1940) dtb_u_u1945) in (let dtb_u_u1956 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1934) dtb_u_u1940) dtb_u_u1948) dtb_u_u1945) in (let dtb_u_u1958 = { f_SplitInputs_siClosure = dtb_u_u1948; f_SplitInputs_siDepIfaces = dtb_u_u1956 } in dtb_u_u1958)))))))

# 1278 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1948 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1956 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1948) _u_ueffTok) in (let dtb_u_u1958 = { f_SplitInputs_siClosure = dtb_u_u1948; f_SplitInputs_siDepIfaces = dtb_u_u1956 } in dtb_u_u1958))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u1960 : string) (dtb_u_u1961 : string) (dtb_u_u1962 : string) (dtb_u_u1963 : string) (dtb_u_u1964 : string) (dtb_u_u1971 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1972 : string) (dtb_u_u1973 : bool) (dtb_u_u1974 : string) -> (Obj.repr ((fun (dtb_u_u1979 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1982 = ((((((v_splitInputsOf_u_udirect dtb_u_u1960) dtb_u_u1962) dtb_u_u1963) dtb_u_u1964) dtb_u_u1971) dtb_u_u1979) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u1960) dtb_u_u1961) dtb_u_u1962) dtb_u_u1963) dtb_u_u1964) dtb_u_u1982) dtb_u_u1971) dtb_u_u1972) dtb_u_u1973) dtb_u_u1974)) dtb_u_u1979))))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1982 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1982) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__307; f_CheckScopes_csApp = dtb__308; f_CheckScopes_csTests = dtb__309 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__310; f_CheckScopes_csApp = dtb__311; f_CheckScopes_csTests = dtb__312 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__313; f_CheckScopes_csApp = dtb__314; f_CheckScopes_csTests = dtb__315 } -> dtb__315
  | _ -> failwith "DT: impossible branch"
))

# 1274 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__316; f_SplitInputs_siDepIfaces = dtb__317 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 1275 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__318; f_SplitInputs_siDepIfaces = dtb__319 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))
