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

# 337 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u78 : string) (dtb_u_u81 : string) (dtb_u_u82 : string) -> (Obj.repr ((fun (dtb_u_u87 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u90 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u78) dtb_u_u81) dtb_u_u87) in (if dtb_u_u90 then (let dtb_u_u98 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u78) dtb_u_u81) dtb_u_u87) in (if (dtb_u_u98 = dtb_u_u82) then (let dtb_u_u100 = 0 in dtb_u_u100) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u78) dtb_u_u81) dtb_u_u82)) dtb_u_u87))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u78) dtb_u_u81) dtb_u_u82)) dtb_u_u87)))))))

# 337 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u90 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u90 then (let dtb_u_u98 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u98 = content) then (let dtb_u_u100 = 0 in dtb_u_u100) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 377 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u102 : string) (dtb_u_u103 : string) (dtb_u_u107 : string) (dtb_u_u108 : string) -> (let dtb_u_u109 = (dtb_u_u107 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u102) dtb_u_u109) dtb_u_u114) in (let dtb_u_u123 = Obj.obj ((if dtb_u_u117 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u102) dtb_u_u109) else (let dtb_u_u126 = false in (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u126)))))) in (let dtb_u_u128 = (dtb_u_u123 dtb_u_u114) in (if (if dtb_u_u117 then dtb_u_u128 else false) then (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u102) dtb_u_u109) dtb_u_u114) in (let dtb_u_u137 = ((B_dData_dList.v_filter (fun (dtb_u_u167 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u167))) dtb_u_u136) in (let dtb_u_u145 = ((((v_ensureDirPath_u_udirect dtb_u_u102) dtb_u_u103) (dtb_u_u108 ^ "/ffi")) dtb_u_u114) in (let dtb_u_u162 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u153 : string) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u102) (String.concat "" [dtb_u_u109; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u158) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u102) (String.concat "" [dtb_u_u108; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u161)) dtb_u_u158))))))) dtb_u_u137) dtb_u_u114) in (let dtb_u_u164 = ((B_dData_dList.v_map (fun (dtb_u_u166 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u166))))) dtb_u_u137) in dtb_u_u164))))) else (let dtb_u_u169 = B_dData_dList.C_List_Nil in dtb_u_u169))))))))))

# 377 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u109 = (ctxDir ^ "/ffi") in (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u109) _u_ueffTok) in (let dtb_u_u123 = Obj.obj ((if dtb_u_u117 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u109) else (let dtb_u_u126 = false in (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u126)))))) in (let dtb_u_u128 = (dtb_u_u123 _u_ueffTok) in (if (if dtb_u_u117 then dtb_u_u128 else false) then (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u109) _u_ueffTok) in (let dtb_u_u137 = ((B_dData_dList.v_filter (fun (dtb_u_u167 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u167))) dtb_u_u136) in (let dtb_u_u145 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u162 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u153 : string) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u109; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u158) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u153))])) dtb_u_u161)) dtb_u_u158))))))) dtb_u_u137) _u_ueffTok) in (let dtb_u_u164 = ((B_dData_dList.v_map (fun (dtb_u_u166 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u166))))) dtb_u_u137) in dtb_u_u164))))) else (let dtb_u_u169 = B_dData_dList.C_List_Nil in dtb_u_u169)))))))

# 350 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u171 : string) (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u178 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u179 : string) (dtb_u_u180 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u188 = ((((v_ensureDirPath_u_udirect dtb_u_u171) dtb_u_u173) dtb_u_u179) dtb_u_u185) in (let dtb_u_u196 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u173) dtb_u_u178) dtb_u_u185) in (let dtb_u_u204 = ((((v_writeFileIfChanged_u_udirect dtb_u_u171) (String.concat "" [dtb_u_u179; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u196 ^ "\n")) dtb_u_u185) in (let dtb_u_u205 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u213 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u171) dtb_u_u179) dtb_u_u180) dtb_u_u185) in (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiag.C_Check_ErrC (dtb_u_u214)) in dtb_u_u216)
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (let dtb_u_u219 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u220 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u228 = (((((v_copyFfiFiles_u_udirect dtb_u_u171) dtb_u_u173) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u178)) dtb_u_u179) dtb_u_u185) in (let dtb_u_u236 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u171) (dtb_u_u179 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u180) dtb_u_u228)) dtb_u_u185) in (let dtb_u_u237 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (dtb_u_u218)) in dtb_u_u239))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 350 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u188 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u196 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u204 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u196 ^ "\n")) _u_ueffTok) in (let dtb_u_u205 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u213 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiag.C_Check_ErrC (dtb_u_u214)) in dtb_u_u216)
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (let dtb_u_u219 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u220 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u228 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u236 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u228)) _u_ueffTok) in (let dtb_u_u237 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (dtb_u_u218)) in dtb_u_u239))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u241 : string) (dtb_u_u244 : string) (dtb_u_u245 : string) (dtb_u_u246 : string) -> (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u241) dtb_u_u244) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u245, B_dData_dList.C_List_Nil))))))) dtb_u_u251) in (let dtb_u_u256 = (if (dtb_u_u254 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u246; ": sh build.sh "; dtb_u_u245; " failed in "; dtb_u_u244; " (exit "; (string_of_int dtb_u_u254); ")"]))) in dtb_u_u256))))))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u254 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u256 = (if (dtb_u_u254 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u254); ")"]))) in dtb_u_u256)))

# 417 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 437 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__48)
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dTuple.f_Tuple2_t2_u1 = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> dtb__49
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 475 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 487 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> dtb__50
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 501 "Vuna/Compiler/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-state", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 506 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 528 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) (mods0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let hasPrelude = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let preludeByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendPrelude preludeByPkg) hasPrelude)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

# 540 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff = (fun (dtb_u_u286 : string) (dtb_u_u287 : string) (dtb_u_u288 : string) (dtb_u_u289 : string) (dtb_u_u295 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u296 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u301 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u304 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u301) in (let dtb_u_u312 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u287) dtb_u_u301) in (let dtb_u_u320 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u286) dtb_u_u295) dtb_u_u296) dtb_u_u301) in (let dtb_u_u328 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u287) dtb_u_u301) in (let dtb_u_u336 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u301) in (let dtb_u_u338 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u320; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u328 - dtb_u_u312) } in dtb_u_u338))))))))))

# 540 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u304 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u312 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u320 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u328 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u336 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u338 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u320; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u328 - dtb_u_u312) } in dtb_u_u338)))))))

# 550 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u340 : string) (dtb_u_u341 : string) (dtb_u_u342 : string) (dtb_u_u343 : string) (dtb_u_u349 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u350 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u355 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u358 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u340) dtb_u_u341) dtb_u_u342) dtb_u_u343) dtb_u_u349) dtb_u_u350) dtb_u_u355) in (let dtb_u_u359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u358) in (let dtb_u_u360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u358) in (let dtb_u_u361 = ((v_ifaceModsWithRaw dtb_u_u350) dtb_u_u359) in (let dtb_u_u367 = Obj.obj ((let dtb_u_u370 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u361)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u360 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u371 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u370))))) in (let dtb_u_u372 = (dtb_u_u367 dtb_u_u355) in (let dtb_u_u373 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u361) in (let dtb_u_u374 = (Driver_dGraph.v_graphStats dtb_u_u373) in (let dtb_u_u375 = (match (Driver_dGraph.v_graphLayers dtb_u_u373) with
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> (string_of_int (B_dData_dList.v_length dtb_u_u380))
  | Base_dDiag.C_Check_ErrC (dtb_u_u381) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u376 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u375])) else 0) in (let dtb_u_u378 = dtb_u_u361 in dtb_u_u378)))))))))))))))

# 550 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u358 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) pkgs) _u_ueffTok) in (let dtb_u_u359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u358) in (let dtb_u_u360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u358) in (let dtb_u_u361 = ((v_ifaceModsWithRaw pkgs) dtb_u_u359) in (let dtb_u_u367 = Obj.obj ((let dtb_u_u370 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u361)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u360 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u371 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u370))))) in (let dtb_u_u372 = (dtb_u_u367 _u_ueffTok) in (let dtb_u_u373 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u361) in (let dtb_u_u374 = (Driver_dGraph.v_graphStats dtb_u_u373) in (let dtb_u_u375 = (match (Driver_dGraph.v_graphLayers dtb_u_u373) with
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> (string_of_int (B_dData_dList.v_length dtb_u_u380))
  | Base_dDiag.C_Check_ErrC (dtb_u_u381) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u376 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u374).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u375])) else 0) in (let dtb_u_u378 = dtb_u_u361 in dtb_u_u378))))))))))))

# 580 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = name))

# 583 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots))

# 620 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 623 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 650 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 660 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 663 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 666 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (if ((B_dData_dList.v_memName (dtb__67).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__68) mc1) else ((v_distinctPkgs dtb__68) (B_dData_dList.C_List__x58__x58_ ((dtb__67).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u405 : string) (dtb_u_u406 : string) (dtb_u_u410 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u411 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u411 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u412, dtb_u_u413) -> (Obj.repr ((fun (dtb_u_u418 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u421 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u405) dtb_u_u406) dtb_u_u410) dtb_u_u412) dtb_u_u418) in (let dtb_u_u429 = (((((v_probePairs_u_udirect dtb_u_u405) dtb_u_u406) dtb_u_u410) dtb_u_u413) dtb_u_u418) in (match dtb_u_u421 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u437 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u418) in (let dtb_u_u439 = dtb_u_u429 in dtb_u_u439))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u441) -> (let dtb_u_u449 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u418) in (let dtb_u_u451 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u412; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u441 }, dtb_u_u429)) in dtb_u_u451))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u454 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u455 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u454))))
  | _ -> failwith "DT: impossible branch"
))
# 675 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u412, dtb_u_u413) -> (let dtb_u_u421 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u412) _u_ueffTok) in (let dtb_u_u429 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u413) _u_ueffTok) in (match dtb_u_u421 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u437 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u439 = dtb_u_u429 in dtb_u_u439))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u441) -> (let dtb_u_u449 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u451 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u412; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u441 }, dtb_u_u429)) in dtb_u_u451))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u454 = B_dData_dList.C_List_Nil in dtb_u_u454)
  | _ -> failwith "DT: impossible branch"
))

# 692 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__80) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__80)) else ((v_findDepPackage mc0) dtb__81))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 758 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if ((B_dData_dList.v_memName dtb__82) dtb__83) then true else (v_duplicateNamesOf dtb__83))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 772 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__84) = mc0) then (dtb__84).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__85))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 784 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 873 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u470 : string) -> (Obj.repr ((fun (dtb_u_u477 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u480 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u470) "VUNA_ELAB_FULL") dtb_u_u477) in (let dtb_u_u482 = (dtb_u_u480 = "1") in dtb_u_u482))))))

# 873 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u480 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u482 = (dtb_u_u480 = "1") in dtb_u_u482)))

# 881 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u484 : string) -> (Obj.repr ((fun (dtb_u_u491 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u494 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u484) "VUNA_IFACE_AUDIT") dtb_u_u491) in (let dtb_u_u496 = (dtb_u_u494 = "1") in dtb_u_u496))))))

# 881 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u494 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u496 = (dtb_u_u494 = "1") in dtb_u_u496)))

# 891 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__90) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__90))
  | Base_dDiag.C_Check_OkC (dtb__91) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 897 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__92) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__92))
  | Base_dDiag.C_Check_OkC (dtb__93) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__93)))
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__95) B_dData_dList.C_List_Nil) then dtb__94 else (String.concat "" [dtb__94; "\n"; (v_joinLines dtb__95)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 907 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 928 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u511 : string) (dtb_u_u512 : string) (dtb_u_u513 : string) (dtb_u_u518 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u519 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u518).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u524 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u527 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u511) dtb_u_u512) dtb_u_u513) dtb_u_u518) dtb_u_u524) in (let dtb_u_u535 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u511) dtb_u_u512) dtb_u_u524) in (let dtb_u_u537 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u519); "|"; dtb_u_u535; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u527))])) in dtb_u_u537))))))))

# 928 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u519 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u527 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u535 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u537 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u519); "|"; dtb_u_u535; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u527))])) in dtb_u_u537)))))

# 420 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u539 : string) (dtb_u_u540 : string) (dtb_u_u541 : string) (dtb_u_u546 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u551 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u554 = (((((v_packageEnvHash_u_udirect dtb_u_u539) dtb_u_u540) dtb_u_u541) dtb_u_u546) dtb_u_u551) in (let dtb_u_u555 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u546); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u546); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u546)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u554); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u546) } in (let dtb_u_u575 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u563 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u571 = (((((v_packageEnvHash_u_udirect dtb_u_u539) dtb_u_u540) dtb_u_u541) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u563)) dtb_u_u568) in (let dtb_u_u573 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u563); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u563); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u563)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u571); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u563) } in dtb_u_u573))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u546)) dtb_u_u551) in (let dtb_u_u577 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u555, dtb_u_u575)) in dtb_u_u577))))))))

# 420 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u554 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u555 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u554); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u575 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u563 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u571 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u563)) dtb_u_u568) in (let dtb_u_u573 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u563); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u563); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u563)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u571); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u563) } in dtb_u_u573))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u577 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u555, dtb_u_u575)) in dtb_u_u577)))))

# 520 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u579 : string) (dtb_u_u580 : string) (dtb_u_u581 : string) (dtb_u_u582 : string) (dtb_u_u588 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u596 = (((((v_pkgTableEff_u_udirect dtb_u_u579) dtb_u_u581) dtb_u_u582) dtb_u_u588) dtb_u_u593) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u579) dtb_u_u580) dtb_u_u581) dtb_u_u582) dtb_u_u588) dtb_u_u596)) dtb_u_u593))))))

# 520 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u596 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u596)) _u_ueffTok)))

# 572 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u597 : string) (dtb_u_u598 : string) (dtb_u_u599 : string) (dtb_u_u600 : string) (dtb_u_u606 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u611 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u614 = (((((v_pkgTableEff_u_udirect dtb_u_u597) dtb_u_u599) dtb_u_u600) dtb_u_u606) dtb_u_u611) in (let dtb_u_u622 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u597) dtb_u_u598) dtb_u_u599) dtb_u_u600) dtb_u_u606) dtb_u_u614) dtb_u_u611) in (let dtb_u_u624 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u622) in dtb_u_u624)))))))

# 572 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u614 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u622 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u614) _u_ueffTok) in (let dtb_u_u624 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u622) in dtb_u_u624))))

# 587 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u626 : string) (dtb_u_u627 : string) (dtb_u_u628 : string) (dtb_u_u629 : string) (dtb_u_u635 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u636 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u644 = (((((v_pkgTableEff_u_udirect dtb_u_u626) dtb_u_u628) dtb_u_u629) dtb_u_u636) dtb_u_u641) in (let dtb_u_u646 = ((v_ifaceModsWithRaw dtb_u_u644) ((v_closureModsOfRoots dtb_u_u635) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u636))) in dtb_u_u646))))))

# 587 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u644 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u646 = ((v_ifaceModsWithRaw dtb_u_u644) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) in dtb_u_u646)))

# 595 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u648 : string) (dtb_u_u649 : string) (dtb_u_u650 : string) (dtb_u_u651 : string) (dtb_u_u657 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u658 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u658).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u660 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u661 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u660))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u662) -> ((((((v_contextIfaceModsEff dtb_u_u648) dtb_u_u649) dtb_u_u650) dtb_u_u651) dtb_u_u657) dtb_u_u658)
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u660 = B_dData_dList.C_List_Nil in dtb_u_u660)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u662) -> ((Obj.magic ((((((v_contextIfaceModsEff nFs) nClock) nEnv) nProcess) raw) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u663 : string) (dtb_u_u664 : string) (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u672 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u680 = ((((((v_ifaceModsEff_u_udirect dtb_u_u663) dtb_u_u664) dtb_u_u665) dtb_u_u666) dtb_u_u672) dtb_u_u677) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff dtb_u_u663) dtb_u_u665) dtb_u_u672) dtb_u_u680)) dtb_u_u677))))))

# 614 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u680 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff nFs) nEnv) ctx) dtb_u_u680)) _u_ueffTok)))

# 917 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u681 : string) (dtb_u_u682 : string) (dtb_u_u683 : string) (dtb_u_u684 : string) (dtb_u_u690 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u695 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u698 = ((((((v_ifaceModsEff_u_udirect dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u684) dtb_u_u690) dtb_u_u695) in (let dtb_u_u700 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u690) dtb_u_u698)) in dtb_u_u700))))))

# 917 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u698 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u700 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u698)) in dtb_u_u700)))

# 954 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u702 : string) (dtb_u_u703 : string) (dtb_u_u704 : string) (dtb_u_u709 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u710 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u718 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u702) dtb_u_u703) dtb_u_u709) dtb_u_u710) dtb_u_u715) in (if dtb_u_u718 then (let dtb_u_u726 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u702) dtb_u_u703) dtb_u_u709) dtb_u_u710) dtb_u_u715) in (let dtb_u_u728 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u710; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u726 } in dtb_u_u728)) else (let dtb_u_u731 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u710; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u731)))))))

# 954 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u718 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u718 then (let dtb_u_u726 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u728 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u726 } in dtb_u_u728)) else (let dtb_u_u731 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u731))))

# 985 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__123) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__124)
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> (B_dData_dList.C_List__x58__x58_ (dtb__125, (v_readStates dtb__124)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> (if ((B_dData_dString.v_startsWith (dtb__126 ^ ".")) mc1) then true else ((v_fromDirty dtb__127) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 998 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (if ((v_fromDirty mc0) (dtb__128).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__129))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1010 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1019 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 972 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u756 : string) (dtb_u_u757 : string) (dtb_u_u758 : string) (dtb_u_u763 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u764 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u769 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u772 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u756) dtb_u_u757) dtb_u_u758) dtb_u_u763)) ((v_selfModsOf dtb_u_u763) dtb_u_u764)) dtb_u_u769) in (let dtb_u_u773 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u763) dtb_u_u764)) in (let dtb_u_u774 = (v_readStates dtb_u_u772) in (let dtb_u_u775 = ((B_dData_dList.v_filter (fun (dtb_u_u780 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u780) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u774))))) dtb_u_u773) in (let dtb_u_u776 = ((v_collectClean dtb_u_u775) dtb_u_u774) in (let dtb_u_u778 = (if ((B_dData_dList.v_length dtb_u_u776) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u776))) in dtb_u_u778))))))))))

# 972 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u772 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u773 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u774 = (v_readStates dtb_u_u772) in (let dtb_u_u775 = ((B_dData_dList.v_filter (fun (dtb_u_u780 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u780) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u774))))) dtb_u_u773) in (let dtb_u_u776 = ((v_collectClean dtb_u_u775) dtb_u_u774) in (let dtb_u_u778 = (if ((B_dData_dList.v_length dtb_u_u776) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u776))) in dtb_u_u778)))))))

# 309 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u781 : string) (dtb_u_u782 : string) (dtb_u_u783 : string) (dtb_u_u784 : string) (dtb_u_u790 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u791 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u796 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u799 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u781) dtb_u_u783) dtb_u_u784) dtb_u_u790) (dtb_u_u791).f_SplitInputs_siClosure) dtb_u_u796) in (let dtb_u_u801 = (match dtb_u_u799 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u803) -> dtb_u_u803
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u801))))))

# 309 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u799 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u801 = (match dtb_u_u799 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u803) -> dtb_u_u803
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u801)))

# 965 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u804 : string) (dtb_u_u805 : string) (dtb_u_u806 : string) (dtb_u_u807 : string) (dtb_u_u813 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u818 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u821 = ((((((v_ifaceModsEff_u_udirect dtb_u_u804) dtb_u_u805) dtb_u_u806) dtb_u_u807) dtb_u_u813) dtb_u_u818) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u804) dtb_u_u806) dtb_u_u807) dtb_u_u813) dtb_u_u821)) dtb_u_u818))))))

# 965 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u821 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u821)) _u_ueffTok)))

# 1026 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 1030 "Vuna/Compiler/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> dtb__137
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u826 : string) (dtb_u_u827 : string) (dtb_u_u831 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u832 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u837 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u840 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u826) dtb_u_u827) dtb_u_u831) dtb_u_u832) dtb_u_u837) in (let dtb_u_u842 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u832).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u840) } in dtb_u_u842))))))

# 1035 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u840 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u842 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u840) } in dtb_u_u842)))

# 1047 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u844 : string) (dtb_u_u845 : string) (dtb_u_u846 : string) (dtb_u_u847 : string) (dtb_u_u853 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u858 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u861 = ((((((v_ifaceModsEff_u_udirect dtb_u_u844) dtb_u_u845) dtb_u_u846) dtb_u_u847) dtb_u_u853) dtb_u_u858) in (let dtb_u_u869 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u844) dtb_u_u846) dtb_u_u847) dtb_u_u853)) ((v_selfModsOf dtb_u_u853) dtb_u_u861)) dtb_u_u858) in (let dtb_u_u870 = ((v_selfModsOf dtb_u_u853) dtb_u_u861) in (let dtb_u_u871 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u870) in (let dtb_u_u872 = (v_readStates dtb_u_u869) in (let dtb_u_u873 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u872) in (let dtb_u_u874 = ((B_dData_dList.v_filter (fun (dtb_u_u898 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u898) dtb_u_u873)))) dtb_u_u871) in (let dtb_u_u875 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u872) + 1)) B_dData_dList.C_List_Nil) dtb_u_u872) in (let dtb_u_u876 = ((B_dData_dList.v_filter (fun (dtb_u_u897 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u897) dtb_u_u874)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u897) dtb_u_u875)) else false))) dtb_u_u871) in (let dtb_u_u877 = ((B_dData_dList.v_filter (fun (dtb_u_u896 : string) -> ((B_dData_dList.v_memName dtb_u_u896) dtb_u_u875))) dtb_u_u871) in (let dtb_u_u878 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u853) in (let dtb_u_u879 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u874)) dtb_u_u870) in (let dtb_u_u887 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u844) dtb_u_u846) dtb_u_u853)) dtb_u_u879) dtb_u_u858) in (let dtb_u_u888 = ((B_dData_dList.v_map (fun (dtb_u_u895 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u895))); " stale:"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u895)))]))) dtb_u_u887) in (let dtb_u_u889 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u893 : string) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u893)); " hit"]))) dtb_u_u876)) ((B_dData_dList.v_append dtb_u_u888) ((B_dData_dList.v_map (fun (dtb_u_u894 : string) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u894)); " stale:reexport-dirty"]))) dtb_u_u877))) in (let dtb_u_u891 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u889) in dtb_u_u891))))))))))))))))))))

# 1047 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u861 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u869 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u861)) _u_ueffTok) in (let dtb_u_u870 = ((v_selfModsOf ctx) dtb_u_u861) in (let dtb_u_u871 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u870) in (let dtb_u_u872 = (v_readStates dtb_u_u869) in (let dtb_u_u873 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u872) in (let dtb_u_u874 = ((B_dData_dList.v_filter (fun (dtb_u_u898 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u898) dtb_u_u873)))) dtb_u_u871) in (let dtb_u_u875 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u872) + 1)) B_dData_dList.C_List_Nil) dtb_u_u872) in (let dtb_u_u876 = ((B_dData_dList.v_filter (fun (dtb_u_u897 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u897) dtb_u_u874)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u897) dtb_u_u875)) else false))) dtb_u_u871) in (let dtb_u_u877 = ((B_dData_dList.v_filter (fun (dtb_u_u896 : string) -> ((B_dData_dList.v_memName dtb_u_u896) dtb_u_u875))) dtb_u_u871) in (let dtb_u_u878 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u879 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u874)) dtb_u_u870) in (let dtb_u_u887 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u879) _u_ueffTok) in (let dtb_u_u888 = ((B_dData_dList.v_map (fun (dtb_u_u895 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u895))); " stale:"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u895)))]))) dtb_u_u887) in (let dtb_u_u889 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u893 : string) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u893)); " hit"]))) dtb_u_u876)) ((B_dData_dList.v_append dtb_u_u888) ((B_dData_dList.v_map (fun (dtb_u_u894 : string) -> (String.concat "" ["explain "; dtb_u_u878; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u894)); " stale:reexport-dirty"]))) dtb_u_u877))) in (let dtb_u_u891 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u889) in dtb_u_u891)))))))))))))))))

# 1070 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1070 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1074 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1074 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1099 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u918 : string) (dtb_u_u919 : string) (dtb_u_u923 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u928 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u931 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u919) (dtb_u_u923).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u928) in (let dtb_u_u937 = Obj.obj ((((fun dtb_u_u941 dtb_u_u942 -> (Obj.repr ((fun (dtb_u_u943 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u944 = Obj.obj (dtb_u_u942) in (dtb_u_u941 (dtb_u_u944 dtb_u_u943))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u918) dtb_u_u931))) in (let dtb_u_u945 = (dtb_u_u937 dtb_u_u928) in (let dtb_u_u951 = Obj.obj ((((fun dtb_u_u955 dtb_u_u956 -> (Obj.repr ((fun (dtb_u_u957 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u958 = Obj.obj (dtb_u_u956) in (dtb_u_u955 (dtb_u_u958 dtb_u_u957))))))) (fun (dtb_u_u959 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u959))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u918) dtb_u_u931))) in (let dtb_u_u960 = (dtb_u_u951 dtb_u_u928) in (let dtb_u_u962 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u923).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u931; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u923).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u945; Driver_dIface.f_SourceInfo_siSize = dtb_u_u960 } } in dtb_u_u962))))))))))

# 1099 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u931 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u937 = Obj.obj ((((fun dtb_u_u941 dtb_u_u942 -> (Obj.repr ((fun (dtb_u_u943 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u944 = Obj.obj (dtb_u_u942) in (dtb_u_u941 (dtb_u_u944 dtb_u_u943))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u931))) in (let dtb_u_u945 = (dtb_u_u937 _u_ueffTok) in (let dtb_u_u951 = Obj.obj ((((fun dtb_u_u955 dtb_u_u956 -> (Obj.repr ((fun (dtb_u_u957 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u958 = Obj.obj (dtb_u_u956) in (dtb_u_u955 (dtb_u_u958 dtb_u_u957))))))) (fun (dtb_u_u959 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u959))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u931))) in (let dtb_u_u960 = (dtb_u_u951 _u_ueffTok) in (let dtb_u_u962 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u931; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u945; Driver_dIface.f_SourceInfo_siSize = dtb_u_u960 } } in dtb_u_u962)))))))

# 1096 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1096 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> true
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u973 : string) (dtb_u_u974 : string) (dtb_u_u975 : string) (dtb_u_u976 : string) (dtb_u_u982 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u983 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u983) = "") then (let dtb_u_u985 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u986 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u985)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u983)) then (let dtb_u_u988 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u989 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u988)))) else (Obj.repr ((fun (dtb_u_u994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u997 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u973) dtb_u_u974) dtb_u_u975) dtb_u_u976) dtb_u_u982) dtb_u_u983) dtb_u_u994) in (let dtb_u_u999 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u997)) in dtb_u_u999))))))))

# 602 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u985 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u985) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u988 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u988) else (let dtb_u_u997 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u999 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u997)) in dtb_u_u999)))))

# 1121 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 763 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__157)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 727 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1008 : string) (dtb_u_u1009 : string) (dtb_u_u1013 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1014 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1015 : string) -> (Obj.repr ((fun (dtb_u_u1020 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1023 = (((((v_probePairs_u_udirect dtb_u_u1008) dtb_u_u1009) dtb_u_u1013) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1015)) dtb_u_u1014)) dtb_u_u1020) in (let dtb_u_u1024 = ((B_dData_dList.v_map (fun (dtb_u_u1029 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1029))))) dtb_u_u1023) in (let dtb_u_u1025 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1013) dtb_u_u1015) dtb_u_u1014)) in (let dtb_u_u1027 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1025) dtb_u_u1024) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1023))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1027))))))))

# 727 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1023 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1024 = ((B_dData_dList.v_map (fun (dtb_u_u1029 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1029))))) dtb_u_u1023) in (let dtb_u_u1025 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1027 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1025) dtb_u_u1024) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1023))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1027)))))

# 1130 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__160) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__160) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__161)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1141 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1034 : string) -> (Obj.repr ((fun (dtb_u_u1041 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1044 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1034) "VUNA_IFACE_WRITE") dtb_u_u1041) in (let dtb_u_u1046 = (dtb_u_u1044 <> "0") in dtb_u_u1046))))))

# 1141 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1044 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1046 = (dtb_u_u1044 <> "0") in dtb_u_u1046)))

# 1240 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((B_dData_dList.v_memName (dtb__164).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__165) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__164).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__165) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1257 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__166) in (let h2 = (Driver_dIface.v_hashOfIface dtb__166) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__166); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__167) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1277 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1059 : string) -> (Obj.repr ((fun (dtb_u_u1066 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1069 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1059) "VUNA_IFACE_SELFTEST") dtb_u_u1066) in (let dtb_u_u1071 = (dtb_u_u1069 = "1") in dtb_u_u1071))))))

# 1277 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1069 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1071 = (dtb_u_u1069 = "1") in dtb_u_u1071)))

# 1080 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1073 : string) (dtb_u_u1076 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1081 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1084 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1073) dtb_u_u1081) in (let dtb_u_u1086 = (if dtb_u_u1084 then ((Driver_dIface.v_hashOfIface dtb_u_u1076) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1076)) else true) in dtb_u_u1086))))))

# 1080 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1084 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1086 = (if dtb_u_u1084 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1086)))

# 1251 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1088 : string) (dtb_u_u1091 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1096 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1099 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1088) dtb_u_u1096) in (let dtb_u_u1101 = (if dtb_u_u1099 then (v_ifaceSelfCheckGo dtb_u_u1091) else true) in dtb_u_u1101))))))

# 1251 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1099 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1101 = (if dtb_u_u1099 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1101)))

# 1154 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1103 : string) (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1106 : string) (dtb_u_u1112 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1113 : Driver_dDt.t_CheckedPackage) (dtb_u_u1114 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1115 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1112) = "") then (let dtb_u_u1117 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1118 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1117)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1112)) then (let dtb_u_u1120 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1121 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1120)))) else (Obj.repr ((fun (dtb_u_u1126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1129 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1103) dtb_u_u1105) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1112)) dtb_u_u1126) in (let dtb_u_u1130 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1138 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1104) dtb_u_u1126) in (let dtb_u_u1144 = Obj.obj ((match dtb_u_u1114 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1146) -> (let dtb_u_u1148 = dtb_u_u1146 in (Obj.repr ((fun (dtb_u_u1149 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1148))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1103) dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1112)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1150 = (dtb_u_u1144 dtb_u_u1126) in (let dtb_u_u1158 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1104) dtb_u_u1126) in (let dtb_u_u1166 = (((((v_ownSourceInfos_u_udirect dtb_u_u1103) dtb_u_u1105) dtb_u_u1112) dtb_u_u1150) dtb_u_u1126) in (let dtb_u_u1174 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1104) dtb_u_u1126) in (let dtb_u_u1175 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1112) dtb_u_u1150)) in (let dtb_u_u1176 = ((v_selfModsOf dtb_u_u1112) dtb_u_u1150) in (let dtb_u_u1177 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1115) in (let dtb_u_u1178 = ((v_exportedOwnOf dtb_u_u1112) dtb_u_u1176) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1112)) dtb_u_u1166) dtb_u_u1175) (dtb_u_u1113).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1115) (dtb_u_u1113).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1113).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1113).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1112)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (let dtb_u_u1180 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1179))) else 0) in (let dtb_u_u1182 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1182))
  | Base_dDiag.C_Check_OkC (dtb_u_u1184) -> (let dtb_u_u1192 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1104) dtb_u_u1126) in (let dtb_u_u1193 = ((v_missingNamesOf dtb_u_u1178) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1184)) in (let dtb_u_u1194 = ((B_dData_dList.v_filter (fun (dtb_u_u1239 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1239)) dtb_u_u1177)))) dtb_u_u1184) in (if ((B_dData_dList.v_length dtb_u_u1193) > 0) then (let dtb_u_u1195 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1176)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1178)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1184)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1193)])) else 0) in (let dtb_u_u1197 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1197)) else (let dtb_u_u1206 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1105) dtb_u_u1194) dtb_u_u1126) in (if (B_dData_dBool.v_not dtb_u_u1206) then (let dtb_u_u1207 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1194)))) else 0) in (let dtb_u_u1209 = (Base_dDiag.C_Check_OkC (dtb_u_u1184)) in dtb_u_u1209)) else (let dtb_u_u1218 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1126) in (let dtb_u_u1226 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1103) dtb_u_u1105) dtb_u_u1112) dtb_u_u1176) dtb_u_u1194) dtb_u_u1126) in (let dtb_u_u1234 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1104) dtb_u_u1126) in (let dtb_u_u1235 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1226); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1184)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1176)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1158 - dtb_u_u1138) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1174 - dtb_u_u1158) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1192 - dtb_u_u1174) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1234 - dtb_u_u1192) / 1000)); "ms"])) else 0) in (let dtb_u_u1237 = (Base_dDiag.C_Check_OkC (dtb_u_u1184)) in dtb_u_u1237)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1154 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1117 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1117) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1120 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1120) else (let dtb_u_u1129 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1130 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1138 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1144 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1146) -> (let dtb_u_u1148 = dtb_u_u1146 in (Obj.repr ((fun (dtb_u_u1149 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1148))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1150 = (dtb_u_u1144 _u_ueffTok) in (let dtb_u_u1158 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1166 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1150) _u_ueffTok) in (let dtb_u_u1174 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1175 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1150)) in (let dtb_u_u1176 = ((v_selfModsOf ctx) dtb_u_u1150) in (let dtb_u_u1177 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1178 = ((v_exportedOwnOf ctx) dtb_u_u1176) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1166) dtb_u_u1175) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (let dtb_u_u1180 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1179))) else 0) in (let dtb_u_u1182 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1182))
  | Base_dDiag.C_Check_OkC (dtb_u_u1184) -> (let dtb_u_u1192 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1193 = ((v_missingNamesOf dtb_u_u1178) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1184)) in (let dtb_u_u1194 = ((B_dData_dList.v_filter (fun (dtb_u_u1239 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1239)) dtb_u_u1177)))) dtb_u_u1184) in (if ((B_dData_dList.v_length dtb_u_u1193) > 0) then (let dtb_u_u1195 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1176)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1178)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1184)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1193)])) else 0) in (let dtb_u_u1197 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1197)) else (let dtb_u_u1206 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1194) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1206) then (let dtb_u_u1207 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1194)))) else 0) in (let dtb_u_u1209 = (Base_dDiag.C_Check_OkC (dtb_u_u1184)) in dtb_u_u1209)) else (let dtb_u_u1218 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1226 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1176) dtb_u_u1194) _u_ueffTok) in (let dtb_u_u1234 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1235 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1226); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1184)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1176)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1158 - dtb_u_u1138) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1174 - dtb_u_u1158) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1192 - dtb_u_u1174) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1234 - dtb_u_u1192) / 1000)); "ms"])) else 0) in (let dtb_u_u1237 = (Base_dDiag.C_Check_OkC (dtb_u_u1184)) in dtb_u_u1237)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1240 : string) (dtb_u_u1241 : string) (dtb_u_u1242 : string) (dtb_u_u1243 : string) (dtb_u_u1249 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1250 : Driver_dDt.t_CheckedPackage) (dtb_u_u1251 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1252 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1260 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1242) dtb_u_u1257) in (if (B_dData_dBool.v_not dtb_u_u1260) then (let dtb_u_u1262 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1262) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1240) dtb_u_u1241) dtb_u_u1242) dtb_u_u1243) dtb_u_u1249) dtb_u_u1250) dtb_u_u1251) dtb_u_u1252)) dtb_u_u1257)))))))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1260 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1260) then (let dtb_u_u1262 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1262) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1264 : string) (dtb_u_u1265 : string) (dtb_u_u1266 : string) (dtb_u_u1267 : string) (dtb_u_u1273 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1274 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1275 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1276 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (dtb_u_u1277 : string) -> (match dtb_u_u1276 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (match dtb_u_u1278 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1280 } -> (Obj.repr ((fun (dtb_u_u1285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1288 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1264) dtb_u_u1265) dtb_u_u1266) dtb_u_u1267) dtb_u_u1273) dtb_u_u1280) dtb_u_u1274) dtb_u_u1275) dtb_u_u1285) in (match dtb_u_u1288 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1289) -> (let dtb_u_u1291 = (Base_dDiag.C_Check_ErrC (dtb_u_u1289)) in dtb_u_u1291)
  | Base_dDiag.C_Check_OkC (dtb_u_u1293) -> (let dtb_u_u1301 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1264) dtb_u_u1266) dtb_u_u1267) dtb_u_u1273) dtb_u_u1277) (Driver_dSplit.v_canonicalTopo dtb_u_u1279)) dtb_u_u1285) in (let dtb_u_u1303 = (match dtb_u_u1301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1305) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1305))
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1280).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1303))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in (Obj.repr ((fun (dtb_u_u1310 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1309))))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (match dtb_u_u1278 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1280 } -> (let dtb_u_u1288 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1280) mc1) mc2) _u_ueffTok) in (match dtb_u_u1288 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1289) -> (let dtb_u_u1291 = (Base_dDiag.C_Check_ErrC (dtb_u_u1289)) in dtb_u_u1291)
  | Base_dDiag.C_Check_OkC (dtb_u_u1293) -> (let dtb_u_u1301 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1279)) _u_ueffTok) in (let dtb_u_u1303 = (match dtb_u_u1301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1305) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1305))
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1280).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1303))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in dtb_u_u1309)
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1322 : t_SplitInputs) (dtb_u_u1323 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1324 : string) (dtb_u_u1325 : bool) (dtb_u_u1326 : string) -> (Obj.repr ((fun (dtb_u_u1331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1334 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1311) dtb_u_u1313) dtb_u_u1314) dtb_u_u1315) dtb_u_u1323) dtb_u_u1322) dtb_u_u1331) in (let dtb_u_u1342 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1311) dtb_u_u1312) dtb_u_u1313) dtb_u_u1314) dtb_u_u1315) dtb_u_u1323) (dtb_u_u1322).f_SplitInputs_siDepIfaces) dtb_u_u1324) dtb_u_u1325) dtb_u_u1331) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1311) dtb_u_u1313) dtb_u_u1314) dtb_u_u1315) dtb_u_u1323) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1322).f_SplitInputs_siClosure))) dtb_u_u1334) dtb_u_u1342) dtb_u_u1326)) dtb_u_u1331)))))))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1334 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1342 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1334) dtb_u_u1342) outDir)) _u_ueffTok))))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 301 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1359 : string) (dtb_u_u1360 : string) (dtb_u_u1361 : string) (dtb_u_u1362 : string) (dtb_u_u1363 : string) (dtb_u_u1370 : t_SplitInputs) (dtb_u_u1371 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1372 : string) (dtb_u_u1373 : string) (dtb_u_u1374 : Driver_dDt.t_PreparedTestEntry) -> (Obj.repr ((fun (dtb_u_u1379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1382 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1359) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) dtb_u_u1370) dtb_u_u1379) in (let dtb_u_u1390 = ((((((((Driver_dDt.v_dtSplitPrepared_u_udirect dtb_u_u1359) dtb_u_u1360) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) dtb_u_u1372) dtb_u_u1374) dtb_u_u1379) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1359) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1370).f_SplitInputs_siClosure))) dtb_u_u1382) dtb_u_u1390) dtb_u_u1373)) dtb_u_u1379)))))))

# 301 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1382 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1390 = ((((((((Driver_dDt.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1382) dtb_u_u1390) outDir)) _u_ueffTok))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1391 : string) (dtb_u_u1392 : string) (dtb_u_u1393 : string) (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1402 : t_SplitInputs) (dtb_u_u1403 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1404 : string) (dtb_u_u1405 : bool) (dtb_u_u1406 : string) -> (Obj.repr ((fun (dtb_u_u1411 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1414 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1391) dtb_u_u1392) dtb_u_u1393) dtb_u_u1394) dtb_u_u1395) dtb_u_u1403) (dtb_u_u1402).f_SplitInputs_siDepIfaces) dtb_u_u1404) dtb_u_u1405) dtb_u_u1411) in (let dtb_u_u1422 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1391) dtb_u_u1392) dtb_u_u1394) dtb_u_u1395) dtb_u_u1403) dtb_u_u1404) dtb_u_u1405) dtb_u_u1411) in (let dtb_u_u1423 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1404)) else 0) in (let dtb_u_u1429 = Obj.obj ((let dtb_u_u1432 = ((((v_auditCompare "compile") dtb_u_u1404) (v_splitSignatureOf dtb_u_u1414)) (v_splitSignatureOf dtb_u_u1422)) in (Obj.repr ((fun (dtb_u_u1433 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1432))))) in (let dtb_u_u1434 = (dtb_u_u1429 dtb_u_u1411) in (match dtb_u_u1434 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1435) -> (let dtb_u_u1437 = (Base_dDiag.C_Check_ErrC (dtb_u_u1435)) in dtb_u_u1437)
  | Base_dDiag.C_Check_OkC (dtb_u_u1439) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1391) dtb_u_u1393) dtb_u_u1394) dtb_u_u1395) dtb_u_u1403) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1402).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1414) dtb_u_u1406)) dtb_u_u1411)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1414 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1422 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1423 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1429 = Obj.obj ((let dtb_u_u1432 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1414)) (v_splitSignatureOf dtb_u_u1422)) in (Obj.repr ((fun (dtb_u_u1433 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1432))))) in (let dtb_u_u1434 = (dtb_u_u1429 _u_ueffTok) in (match dtb_u_u1434 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1435) -> (let dtb_u_u1437 = (Base_dDiag.C_Check_ErrC (dtb_u_u1435)) in dtb_u_u1437)
  | Base_dDiag.C_Check_OkC (dtb_u_u1439) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1414) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1440 : string) (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1451 : t_SplitInputs) (dtb_u_u1452 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1453 : string) (dtb_u_u1454 : bool) (dtb_u_u1455 : string) -> (Obj.repr ((fun (dtb_u_u1460 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1463 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1443) dtb_u_u1460) in (if dtb_u_u1463 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1440) dtb_u_u1441) dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1451) dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1455)) dtb_u_u1460) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1440) dtb_u_u1441) dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1451) dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1455)) dtb_u_u1460)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1463 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1463 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1289 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1464 : string) (dtb_u_u1465 : string) (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1473 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1474 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1475 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1476 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1481 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1482 = Obj.obj (dtb_u_u1476) in (let dtb_u_u1484 = (dtb_u_u1482 dtb_u_u1481) in (match dtb_u_u1484 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1485) -> (let dtb_u_u1487 = (Base_dDiag.C_Check_ErrC (dtb_u_u1485)) in dtb_u_u1487)
  | Base_dDiag.C_Check_OkC (dtb_u_u1489) -> (let dtb_u_u1497 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1464) dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) dtb_u_u1473) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1489)) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) in (match dtb_u_u1497 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1500 = (Base_dDiag.C_Check_ErrC (dtb_u_u1498)) in dtb_u_u1500)
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> (let dtb_u_u1504 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1489); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1502 })) in dtb_u_u1504)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1289 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1482 = Obj.obj (checked) in (let dtb_u_u1484 = (dtb_u_u1482 _u_ueffTok) in (match dtb_u_u1484 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1485) -> (let dtb_u_u1487 = (Base_dDiag.C_Check_ErrC (dtb_u_u1485)) in dtb_u_u1487)
  | Base_dDiag.C_Check_OkC (dtb_u_u1489) -> (let dtb_u_u1497 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1489)) pre) clean) _u_ueffTok) in (match dtb_u_u1497 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1500 = (Base_dDiag.C_Check_ErrC (dtb_u_u1498)) in dtb_u_u1500)
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> (let dtb_u_u1504 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1489); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1502 })) in dtb_u_u1504)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1283 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1283 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 842 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1518 : string) (dtb_u_u1519 : string) (dtb_u_u1520 : string) (dtb_u_u1521 : string) (dtb_u_u1527 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1528 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1529 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1530 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1535 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1538 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1518) dtb_u_u1519) dtb_u_u1520) dtb_u_u1521) dtb_u_u1527) dtb_u_u1528) dtb_u_u1535) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1518) dtb_u_u1519) dtb_u_u1520) dtb_u_u1521) dtb_u_u1528) dtb_u_u1538) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1518) dtb_u_u1520) dtb_u_u1521) dtb_u_u1528) dtb_u_u1529))) dtb_u_u1535)))))))

# 842 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1530 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1538 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1538) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1303 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1539 : string) (dtb_u_u1540 : string) (dtb_u_u1541 : string) (dtb_u_u1546 : bool) (dtb_u_u1547 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1548 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1546 then (let dtb_u_u1550 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1551 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1550)))) else (Obj.repr ((fun (dtb_u_u1556 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1559 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1539) dtb_u_u1540) dtb_u_u1541) dtb_u_u1547) dtb_u_u1548) dtb_u_u1556) in (let dtb_u_u1561 = (match dtb_u_u1559 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1563) -> dtb_u_u1563
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1561)))))))

# 1303 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1550 = B_dData_dList.C_List_Nil in dtb_u_u1550) else (let dtb_u_u1559 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1561 = (match dtb_u_u1559 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1563) -> dtb_u_u1563
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1561))))

# 146 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1564 : string) (dtb_u_u1565 : string) (dtb_u_u1566 : string) (dtb_u_u1567 : string) (dtb_u_u1573 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1574 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1575 : int) (dtb_u_u1576 : bool) (dtb_u_u1577 : t_CheckScopes) (dtb_u_u1578 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1583 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1586 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1564) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1578)) dtb_u_u1583) in (if dtb_u_u1586 then (let dtb_u_u1592 = Obj.obj ((if (dtb_u_u1577).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1567) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1573) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1578)))) else (let dtb_u_u1595 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1596 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1595)))))) in (let dtb_u_u1597 = (dtb_u_u1592 dtb_u_u1583) in (if (B_dData_dBool.v_not (dtb_u_u1577).f_CheckScopes_csLib) then (let dtb_u_u1599 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1599) else (let dtb_u_u1601 = ((v_ownLibModuleNames dtb_u_u1574) dtb_u_u1578) in (let dtb_u_u1602 = (let dtb_u_u1630 = dtb_u_u1597 in (match dtb_u_u1630 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1631) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1632) -> (match dtb_u_u1632 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1633; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1634 } -> dtb_u_u1634
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1601) = 0) then (let dtb_u_u1604 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1604) else (let dtb_u_u1613 = ((v_elabFullRequested_u_udirect dtb_u_u1566) dtb_u_u1583) in (let dtb_u_u1614 = (if (dtb_u_u1577).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1601) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1602)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1613) then dtb_u_u1614 else false) then (let dtb_u_u1615 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1601)))) else 0) in (let dtb_u_u1617 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1617)) else (let dtb_u_u1626 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1567) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1573) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1601))) dtb_u_u1583) in (let dtb_u_u1628 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1597)) (v_dropSecondOk dtb_u_u1626)) in dtb_u_u1628))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1578) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1577).f_CheckScopes_csLib then (let dtb_u_u1636 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1578) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1578)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1578)) in dtb_u_u1636) else (let dtb_u_u1639 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1639))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1641) -> (if (B_dData_dBool.v_not (dtb_u_u1577).f_CheckScopes_csLib) then (let dtb_u_u1643 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1643) else (let dtb_u_u1652 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1567) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1573) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1641))) dtb_u_u1583) in (let dtb_u_u1654 = (v_dropSecondOk dtb_u_u1652) in dtb_u_u1654)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 634 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1656 : string) (dtb_u_u1657 : string) (dtb_u_u1658 : string) (dtb_u_u1659 : string) (dtb_u_u1665 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1666 : int) (dtb_u_u1667 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1668 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1667).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1670 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1671 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1670))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1672) -> (Obj.repr ((fun (dtb_u_u1677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1680 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1656) dtb_u_u1657) dtb_u_u1658) dtb_u_u1659) dtb_u_u1665) dtb_u_u1666) dtb_u_u1667) dtb_u_u1668) dtb_u_u1677) in (match dtb_u_u1680 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1681 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1683 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1683))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1685) -> (let dtb_u_u1687 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1685))) in dtb_u_u1687)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 698 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1689 : string) (dtb_u_u1690 : string) (dtb_u_u1691 : string) (dtb_u_u1692 : string) (dtb_u_u1698 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1699 : int) (dtb_u_u1700 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1701 : string) -> (if (dtb_u_u1699 <= 0) then (let dtb_u_u1703 = false in (Obj.repr ((fun (dtb_u_u1704 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1703)))) else (match ((v_findDepPackage dtb_u_u1701) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1700)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1706 = false in (Obj.repr ((fun (dtb_u_u1707 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1706))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1708) -> (let dtb_u_u1709 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1701)) else 0) in (Obj.repr ((fun (dtb_u_u1714 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1717 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1714) in (let dtb_u_u1725 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1689) dtb_u_u1690) dtb_u_u1691) dtb_u_u1692) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1708))) dtb_u_u1698) (dtb_u_u1699 - 1)) false) v_checkScopesLib) dtb_u_u1708) dtb_u_u1714) in (let dtb_u_u1727 = (match dtb_u_u1725 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1729) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1730) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1727)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 716 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1740 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1741 : int) (dtb_u_u1742 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1743 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1744 : string) -> (Obj.repr ((fun (dtb_u_u1749 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1752 = ((((((v_probeRequired_u_udirect dtb_u_u1731) dtb_u_u1733) dtb_u_u1742) dtb_u_u1743) dtb_u_u1744) dtb_u_u1749) in (match dtb_u_u1752 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1753) -> (let dtb_u_u1755 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1753)) in dtb_u_u1755)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1764 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1740) dtb_u_u1741) dtb_u_u1742) dtb_u_u1744) dtb_u_u1749) in (if dtb_u_u1764 then ((Obj.magic (((((v_probeRequired dtb_u_u1731) dtb_u_u1733) dtb_u_u1742) dtb_u_u1743) dtb_u_u1744)) dtb_u_u1749) else (let dtb_u_u1766 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1766)))
  | _ -> failwith "DT: impossible branch"
))))))
# 736 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1768 : string) (dtb_u_u1769 : string) (dtb_u_u1770 : string) (dtb_u_u1771 : string) (dtb_u_u1777 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1778 : int) (dtb_u_u1779 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1780 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1781 : string B_dData_dList.t_List) (dtb_u_u1782 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u1781 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1783, dtb_u_u1784) -> (Obj.repr ((fun (dtb_u_u1789 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1792 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1768) dtb_u_u1769) dtb_u_u1770) dtb_u_u1771) dtb_u_u1777) dtb_u_u1778) dtb_u_u1779) dtb_u_u1780) dtb_u_u1783) dtb_u_u1789) in (match dtb_u_u1792 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1794 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1794)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1796) -> ((Obj.magic ((((((((((v_goPkgsAt dtb_u_u1768) dtb_u_u1769) dtb_u_u1770) dtb_u_u1771) dtb_u_u1777) dtb_u_u1778) dtb_u_u1779) dtb_u_u1780) dtb_u_u1784) ((B_dData_dList.v_append dtb_u_u1782) dtb_u_u1796))) dtb_u_u1789)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1782) then (let dtb_u_u1797 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1799 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1800 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1799))))) else (let dtb_u_u1802 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1782)) in (Obj.repr ((fun (dtb_u_u1803 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1802)))))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1817 : string) (dtb_u_u1818 : string) (dtb_u_u1819 : string) (dtb_u_u1820 : string) (dtb_u_u1826 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1827 : int) (dtb_u_u1828 : bool) (dtb_u_u1829 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1830 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1835 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1838 = ((v_elabFullRequested_u_udirect dtb_u_u1819) dtb_u_u1835) in (if dtb_u_u1838 then ((Obj.magic (((((((v_fullCheckTarget dtb_u_u1817) dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) dtb_u_u1826) dtb_u_u1829) dtb_u_u1830)) dtb_u_u1835) else (let dtb_u_u1846 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1817) dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) dtb_u_u1826) dtb_u_u1829) dtb_u_u1835) in (let dtb_u_u1854 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1819) dtb_u_u1835) in (if dtb_u_u1854 then ((Obj.magic ((((((((((v_auditCheckAt dtb_u_u1817) dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) dtb_u_u1826) dtb_u_u1827) dtb_u_u1828) dtb_u_u1829) dtb_u_u1846) dtb_u_u1830)) dtb_u_u1835) else (let dtb_u_u1862 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1817) dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) dtb_u_u1826) dtb_u_u1827) dtb_u_u1828) dtb_u_u1829) dtb_u_u1846) dtb_u_u1830) dtb_u_u1835) in (let dtb_u_u1870 = (((((((v_cleanForWrite_u_udirect dtb_u_u1817) dtb_u_u1819) dtb_u_u1820) dtb_u_u1828) dtb_u_u1829) dtb_u_u1846) dtb_u_u1835) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1817) dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) dtb_u_u1829) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1846))) dtb_u_u1870) (let dtb_u_u1872 = dtb_u_u1862 in (Obj.repr ((fun (dtb_u_u1873 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1872)))))) dtb_u_u1835))))))))))))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1876 : string) (dtb_u_u1877 : string) (dtb_u_u1883 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1884 : int) (dtb_u_u1885 : bool) (dtb_u_u1886 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1887 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1888 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1893 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1896 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1874) dtb_u_u1875) dtb_u_u1876) dtb_u_u1877) dtb_u_u1883) dtb_u_u1884) dtb_u_u1886) dtb_u_u1887) dtb_u_u1893) in (match dtb_u_u1896 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1897 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1874) dtb_u_u1876) dtb_u_u1877) dtb_u_u1886) dtb_u_u1888)) dtb_u_u1893))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1898) -> (let dtb_u_u1906 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1874) dtb_u_u1876) dtb_u_u1877) dtb_u_u1886) dtb_u_u1887) dtb_u_u1893) in (match dtb_u_u1906 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1907) -> (let dtb_u_u1908 = (if dtb_u_u1885 then B_dData_dList.C_List_Nil else dtb_u_u1907) in (let dtb_u_u1909 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1886)))) else 0) in (let dtb_u_u1910 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1908)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1874) dtb_u_u1876) dtb_u_u1877) dtb_u_u1886) dtb_u_u1888) dtb_u_u1898) dtb_u_u1908)) dtb_u_u1893))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1911 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1886)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1874) dtb_u_u1876) dtb_u_u1877) dtb_u_u1886) dtb_u_u1888) dtb_u_u1898)) dtb_u_u1893))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1912 : string) (dtb_u_u1913 : string) (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1921 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1922 : int) (dtb_u_u1923 : bool) (dtb_u_u1924 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1925 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1926 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1927 = (Driver_dDt.v_targetSubject dtb_u_u1926) in (let dtb_u_u1928 = (Driver_dDt.v_targetSubjectKind dtb_u_u1926) in (let dtb_u_u1929 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1928; " entry="; dtb_u_u1927])) else 0) in (Obj.repr ((fun (dtb_u_u1934 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1937 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1915) dtb_u_u1921) dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1926) dtb_u_u1934) in (let dtb_u_u1945 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1912) dtb_u_u1914) dtb_u_u1915) dtb_u_u1924) dtb_u_u1926) dtb_u_u1934) in (let dtb_u_u1951 = Obj.obj ((let dtb_u_u1954 = ((((v_auditCompare dtb_u_u1928) dtb_u_u1927) (v_checkSignatureOf dtb_u_u1937)) (v_checkSignatureOf dtb_u_u1945)) in (Obj.repr ((fun (dtb_u_u1955 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1954))))) in (let dtb_u_u1956 = (dtb_u_u1951 dtb_u_u1934) in (match dtb_u_u1956 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1957) -> (let dtb_u_u1959 = (Base_dDiag.C_Check_ErrC (dtb_u_u1957)) in dtb_u_u1959)
  | Base_dDiag.C_Check_OkC (dtb_u_u1961) -> (let dtb_u_u1969 = (((((((v_cleanForWrite_u_udirect dtb_u_u1912) dtb_u_u1914) dtb_u_u1915) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1934) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1915) dtb_u_u1924) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1925))) dtb_u_u1969) (let dtb_u_u1971 = dtb_u_u1937 in (Obj.repr ((fun (dtb_u_u1972 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1971)))))) dtb_u_u1934))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 146 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1586 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1586 then (let dtb_u_u1592 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) else (let dtb_u_u1595 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1596 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1595)))))) in (let dtb_u_u1597 = (dtb_u_u1592 _u_ueffTok) in (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1599 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1599) else (let dtb_u_u1601 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1602 = (let dtb_u_u1630 = dtb_u_u1597 in (match dtb_u_u1630 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1631) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1632) -> (match dtb_u_u1632 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1633; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1634 } -> dtb_u_u1634
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1601) = 0) then (let dtb_u_u1604 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1604) else (let dtb_u_u1613 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1614 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1601) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1602)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1613) then dtb_u_u1614 else false) then (let dtb_u_u1615 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1601)))) else 0) in (let dtb_u_u1617 = (v_dropSecondOk dtb_u_u1597) in dtb_u_u1617)) else (let dtb_u_u1626 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1601))) _u_ueffTok) in (let dtb_u_u1628 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1597)) (v_dropSecondOk dtb_u_u1626)) in dtb_u_u1628))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1636 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1636) else (let dtb_u_u1639 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1639))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1641) -> (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1643 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1643) else (let dtb_u_u1652 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1641))) _u_ueffTok) in (let dtb_u_u1654 = (v_dropSecondOk dtb_u_u1652) in dtb_u_u1654)))
  | _ -> failwith "DT: impossible branch"
))))
# 634 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1670 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1670)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1672) -> (let dtb_u_u1680 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1680 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1681 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1683 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1683))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1685) -> (let dtb_u_u1687 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1685))) in dtb_u_u1687)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 698 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1703 = false in dtb_u_u1703) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1706 = false in dtb_u_u1706)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1708) -> (let dtb_u_u1709 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1717 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1725 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1708))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1708) _u_ueffTok) in (let dtb_u_u1727 = (match dtb_u_u1725 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1729) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1730) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1727))))
  | _ -> failwith "DT: impossible branch"
)))
# 716 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1752 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1752 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1753) -> (let dtb_u_u1755 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1753)) in dtb_u_u1755)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1764 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1764 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1766 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1766)))
  | _ -> failwith "DT: impossible branch"
)))
# 736 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1783, dtb_u_u1784) -> (let dtb_u_u1792 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1783) _u_ueffTok) in (match dtb_u_u1792 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1794 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1794)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1796) -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1784) ((B_dData_dList.v_append mc5) dtb_u_u1796))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1797 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1799 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1799)) else (let dtb_u_u1802 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1802))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1838 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1838 then ((Obj.magic (((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) raw) ctx) target)) _u_ueffTok) else (let dtb_u_u1846 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1854 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1854 then ((Obj.magic ((((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1846) target)) _u_ueffTok) else (let dtb_u_u1862 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1846) target) _u_ueffTok) in (let dtb_u_u1870 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1846) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1846))) dtb_u_u1870) (let dtb_u_u1872 = dtb_u_u1862 in (Obj.repr ((fun (dtb_u_u1873 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1872)))))) _u_ueffTok)))))))))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1896 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1896 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1897 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1898) -> (let dtb_u_u1906 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1906 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1907) -> (let dtb_u_u1908 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1907) in (let dtb_u_u1909 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1910 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1908)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1898) dtb_u_u1908)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1911 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1898)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1927 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1928 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1929 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1928; " entry="; dtb_u_u1927])) else 0) in (let dtb_u_u1937 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1945 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1951 = Obj.obj ((let dtb_u_u1954 = ((((v_auditCompare dtb_u_u1928) dtb_u_u1927) (v_checkSignatureOf dtb_u_u1937)) (v_checkSignatureOf dtb_u_u1945)) in (Obj.repr ((fun (dtb_u_u1955 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1954))))) in (let dtb_u_u1956 = (dtb_u_u1951 _u_ueffTok) in (match dtb_u_u1956 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1957) -> (let dtb_u_u1959 = (Base_dDiag.C_Check_ErrC (dtb_u_u1957)) in dtb_u_u1959)
  | Base_dDiag.C_Check_OkC (dtb_u_u1961) -> (let dtb_u_u1969 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1969) (let dtb_u_u1971 = dtb_u_u1937 in (Obj.repr ((fun (dtb_u_u1972 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1971)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u1973 : string) (dtb_u_u1974 : string) (dtb_u_u1975 : string) (dtb_u_u1976 : string) (dtb_u_u1982 : bool) (dtb_u_u1983 : bool) (dtb_u_u1984 : t_CheckScopes) (dtb_u_u1985 : Frontend_dPackages_dPkg.t_Package) -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage dtb_u_u1984)) then (let dtb_u_u1987 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1988 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1987)))) else (Obj.repr ((fun (dtb_u_u1993 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1996 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1973) dtb_u_u1975) dtb_u_u1985) dtb_u_u1993) in (match dtb_u_u1996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1997) -> (let dtb_u_u1999 = (Base_dDiag.C_Check_ErrC (dtb_u_u1997)) in dtb_u_u1999)
  | Base_dDiag.C_Check_OkC (dtb_u_u2001) -> (let dtb_u_u2002 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1982) dtb_u_u2001) in (let dtb_u_u2010 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1973) dtb_u_u1974) dtb_u_u1975) dtb_u_u1976) dtb_u_u2002) dtb_u_u1993) in ((Obj.magic ((((((((((v_checkPackageAt dtb_u_u1973) dtb_u_u1974) dtb_u_u1975) dtb_u_u1976) dtb_u_u2002) dtb_u_u2010) 64) dtb_u_u1983) dtb_u_u1984) dtb_u_u1985)) dtb_u_u1993)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u1987 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1987) else (let dtb_u_u1996 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1997) -> (let dtb_u_u1999 = (Base_dDiag.C_Check_ErrC (dtb_u_u1997)) in dtb_u_u1999)
  | Base_dDiag.C_Check_OkC (dtb_u_u2001) -> (let dtb_u_u2002 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2001) in (let dtb_u_u2010 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2002) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPackageAt nFs) nClock) nEnv) nProcess) dtb_u_u2002) dtb_u_u2010) 64) wantWarnings) scopes) pkg)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 628 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2011 : string) (dtb_u_u2012 : string) (dtb_u_u2013 : string) (dtb_u_u2014 : string) (dtb_u_u2020 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2021 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2026 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2029 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2011) dtb_u_u2012) dtb_u_u2013) dtb_u_u2014) dtb_u_u2020) dtb_u_u2026) in ((Obj.magic ((((((((v_depIfacesOfWithAt dtb_u_u2011) dtb_u_u2012) dtb_u_u2013) dtb_u_u2014) dtb_u_u2029) 64) dtb_u_u2020) dtb_u_u2021)) dtb_u_u2026))))))

# 628 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2029 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) dtb_u_u2029) 64) ctx) mods)) _u_ueffTok)))

# 1321 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2030 : string) (dtb_u_u2031 : string) (dtb_u_u2032 : string) (dtb_u_u2033 : string) (dtb_u_u2039 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2044 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2047 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2033) dtb_u_u2039) dtb_u_u2044) in (let dtb_u_u2055 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2033) dtb_u_u2039) dtb_u_u2047) dtb_u_u2044) in (let dtb_u_u2057 = { f_SplitInputs_siClosure = dtb_u_u2047; f_SplitInputs_siDepIfaces = dtb_u_u2055 } in dtb_u_u2057)))))))

# 1321 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2047 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2055 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2047) _u_ueffTok) in (let dtb_u_u2057 = { f_SplitInputs_siClosure = dtb_u_u2047; f_SplitInputs_siDepIfaces = dtb_u_u2055 } in dtb_u_u2057))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2059 : string) (dtb_u_u2060 : string) (dtb_u_u2061 : string) (dtb_u_u2062 : string) (dtb_u_u2063 : string) (dtb_u_u2070 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2071 : string) (dtb_u_u2072 : bool) (dtb_u_u2073 : string) -> (Obj.repr ((fun (dtb_u_u2078 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2081 = ((((((v_splitInputsOf_u_udirect dtb_u_u2059) dtb_u_u2061) dtb_u_u2062) dtb_u_u2063) dtb_u_u2070) dtb_u_u2078) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u2059) dtb_u_u2060) dtb_u_u2061) dtb_u_u2062) dtb_u_u2063) dtb_u_u2081) dtb_u_u2070) dtb_u_u2071) dtb_u_u2072) dtb_u_u2073)) dtb_u_u2078))))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2081 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2081) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__320; f_CheckScopes_csApp = dtb__321; f_CheckScopes_csTests = dtb__322 } -> dtb__320
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__323; f_CheckScopes_csApp = dtb__324; f_CheckScopes_csTests = dtb__325 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__326; f_CheckScopes_csApp = dtb__327; f_CheckScopes_csTests = dtb__328 } -> dtb__328
  | _ -> failwith "DT: impossible branch"
))

# 1317 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__329; f_SplitInputs_siDepIfaces = dtb__330 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 1318 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__331; f_SplitInputs_siDepIfaces = dtb__332 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))
