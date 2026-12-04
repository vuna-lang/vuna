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

# 1031 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u822 : string) (dtb_u_u823 : string) (dtb_u_u824 : string) (dtb_u_u825 : string) (dtb_u_u831 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u836 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u839 = ((((((v_ifaceModsEff_u_udirect dtb_u_u822) dtb_u_u823) dtb_u_u824) dtb_u_u825) dtb_u_u831) dtb_u_u836) in (let dtb_u_u847 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u822) dtb_u_u824) dtb_u_u825) dtb_u_u831)) ((v_selfModsOf dtb_u_u831) dtb_u_u839)) dtb_u_u836) in (let dtb_u_u848 = ((v_selfModsOf dtb_u_u831) dtb_u_u839) in (let dtb_u_u849 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u848) in (let dtb_u_u850 = (v_readStates dtb_u_u847) in (let dtb_u_u851 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u850) in (let dtb_u_u852 = ((B_dData_dList.v_filter (fun (dtb_u_u866 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u866) dtb_u_u851)))) dtb_u_u849) in (let dtb_u_u853 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u850) + 1)) B_dData_dList.C_List_Nil) dtb_u_u850) in (let dtb_u_u854 = ((B_dData_dList.v_filter (fun (dtb_u_u865 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u865) dtb_u_u852)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u865) dtb_u_u853)) else false))) dtb_u_u849) in (let dtb_u_u855 = ((B_dData_dList.v_filter (fun (dtb_u_u864 : string) -> ((B_dData_dList.v_memName dtb_u_u864) dtb_u_u853))) dtb_u_u849) in (let dtb_u_u856 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u831) in (let dtb_u_u857 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u861 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u861)); " hit"]))) dtb_u_u854)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u862 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u862)); " stale:no-iface"]))) dtb_u_u852)) ((B_dData_dList.v_map (fun (dtb_u_u863 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u863)); " stale:reexport-dirty"]))) dtb_u_u855))) in (let dtb_u_u859 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u857) in dtb_u_u859)))))))))))))))))

# 1031 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u839 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u847 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u839)) _u_ueffTok) in (let dtb_u_u848 = ((v_selfModsOf ctx) dtb_u_u839) in (let dtb_u_u849 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u848) in (let dtb_u_u850 = (v_readStates dtb_u_u847) in (let dtb_u_u851 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u850) in (let dtb_u_u852 = ((B_dData_dList.v_filter (fun (dtb_u_u866 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u866) dtb_u_u851)))) dtb_u_u849) in (let dtb_u_u853 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u850) + 1)) B_dData_dList.C_List_Nil) dtb_u_u850) in (let dtb_u_u854 = ((B_dData_dList.v_filter (fun (dtb_u_u865 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u865) dtb_u_u852)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u865) dtb_u_u853)) else false))) dtb_u_u849) in (let dtb_u_u855 = ((B_dData_dList.v_filter (fun (dtb_u_u864 : string) -> ((B_dData_dList.v_memName dtb_u_u864) dtb_u_u853))) dtb_u_u849) in (let dtb_u_u856 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u857 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u861 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u861)); " hit"]))) dtb_u_u854)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u862 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u862)); " stale:no-iface"]))) dtb_u_u852)) ((B_dData_dList.v_map (fun (dtb_u_u863 : string) -> (String.concat "" ["explain "; dtb_u_u856; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u863)); " stale:reexport-dirty"]))) dtb_u_u855))) in (let dtb_u_u859 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u857) in dtb_u_u859))))))))))))))

# 1049 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1049 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u886 : string) (dtb_u_u887 : string) (dtb_u_u891 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u896 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u899 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u887) (dtb_u_u891).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u896) in (let dtb_u_u905 = Obj.obj ((((fun dtb_u_u909 dtb_u_u910 -> (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u912 = Obj.obj (dtb_u_u910) in (dtb_u_u909 (dtb_u_u912 dtb_u_u911))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u886) dtb_u_u899))) in (let dtb_u_u913 = (dtb_u_u905 dtb_u_u896) in (let dtb_u_u919 = Obj.obj ((((fun dtb_u_u923 dtb_u_u924 -> (Obj.repr ((fun (dtb_u_u925 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u926 = Obj.obj (dtb_u_u924) in (dtb_u_u923 (dtb_u_u926 dtb_u_u925))))))) (fun (dtb_u_u927 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u927))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u886) dtb_u_u899))) in (let dtb_u_u928 = (dtb_u_u919 dtb_u_u896) in (let dtb_u_u930 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u891).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u899; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u891).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u913; Driver_dIface.f_SourceInfo_siSize = dtb_u_u928 } } in dtb_u_u930))))))))))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u899 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u905 = Obj.obj ((((fun dtb_u_u909 dtb_u_u910 -> (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u912 = Obj.obj (dtb_u_u910) in (dtb_u_u909 (dtb_u_u912 dtb_u_u911))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u899))) in (let dtb_u_u913 = (dtb_u_u905 _u_ueffTok) in (let dtb_u_u919 = Obj.obj ((((fun dtb_u_u923 dtb_u_u924 -> (Obj.repr ((fun (dtb_u_u925 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u926 = Obj.obj (dtb_u_u924) in (dtb_u_u923 (dtb_u_u926 dtb_u_u925))))))) (fun (dtb_u_u927 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u927))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u899))) in (let dtb_u_u928 = (dtb_u_u919 _u_ueffTok) in (let dtb_u_u930 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u899; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u913; Driver_dIface.f_SourceInfo_siSize = dtb_u_u928 } } in dtb_u_u930)))))))

# 1075 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1075 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1093 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> true
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u941 : string) (dtb_u_u942 : string) (dtb_u_u943 : string) (dtb_u_u944 : string) (dtb_u_u950 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u951 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u951) = "") then (let dtb_u_u953 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u954 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u953)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u951)) then (let dtb_u_u956 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u957 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u956)))) else (Obj.repr ((fun (dtb_u_u962 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u965 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u941) dtb_u_u942) dtb_u_u943) dtb_u_u944) dtb_u_u950) dtb_u_u951) dtb_u_u962) in (let dtb_u_u967 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u965)) in dtb_u_u967))))))))

# 602 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u953 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u953) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u956 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u956) else (let dtb_u_u965 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u967 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u965)) in dtb_u_u967)))))

# 1100 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 763 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__152)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 727 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u976 : string) (dtb_u_u977 : string) (dtb_u_u981 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u982 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u983 : string) -> (Obj.repr ((fun (dtb_u_u988 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u991 = (((((v_probePairs_u_udirect dtb_u_u976) dtb_u_u977) dtb_u_u981) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u983)) dtb_u_u982)) dtb_u_u988) in (let dtb_u_u992 = ((B_dData_dList.v_map (fun (dtb_u_u997 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u997))))) dtb_u_u991) in (let dtb_u_u993 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u981) dtb_u_u983) dtb_u_u982)) in (let dtb_u_u995 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u993) dtb_u_u992) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u991))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u995))))))))

# 727 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u991 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u992 = ((B_dData_dList.v_map (fun (dtb_u_u997 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u997))))) dtb_u_u991) in (let dtb_u_u993 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u995 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u993) dtb_u_u992) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u991))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u995)))))

# 1109 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__155) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__156)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1002 : string) -> (Obj.repr ((fun (dtb_u_u1009 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1012 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1002) "VUNA_IFACE_WRITE") dtb_u_u1009) in (let dtb_u_u1014 = (dtb_u_u1012 <> "0") in dtb_u_u1014))))))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1012 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1014 = (dtb_u_u1012 <> "0") in dtb_u_u1014)))

# 1219 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if ((B_dData_dList.v_memName (dtb__159).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__160) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__159).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__160) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1236 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__161) in (let h2 = (Driver_dIface.v_hashOfIface dtb__161) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__161); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__162) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1256 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1027 : string) -> (Obj.repr ((fun (dtb_u_u1034 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1037 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1027) "VUNA_IFACE_SELFTEST") dtb_u_u1034) in (let dtb_u_u1039 = (dtb_u_u1037 = "1") in dtb_u_u1039))))))

# 1256 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1037 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1039 = (dtb_u_u1037 = "1") in dtb_u_u1039)))

# 1059 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1041 : string) (dtb_u_u1044 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1049 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1052 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1041) dtb_u_u1049) in (let dtb_u_u1054 = (if dtb_u_u1052 then ((Driver_dIface.v_hashOfIface dtb_u_u1044) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1044)) else true) in dtb_u_u1054))))))

# 1059 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1052 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1054 = (if dtb_u_u1052 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1054)))

# 1230 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1056 : string) (dtb_u_u1059 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1064 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1067 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1056) dtb_u_u1064) in (let dtb_u_u1069 = (if dtb_u_u1067 then (v_ifaceSelfCheckGo dtb_u_u1059) else true) in dtb_u_u1069))))))

# 1230 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1067 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1069 = (if dtb_u_u1067 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1069)))

# 1133 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1071 : string) (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1080 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1081 : Driver_dDt.t_CheckedPackage) (dtb_u_u1082 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1083 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1080) = "") then (let dtb_u_u1085 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1086 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1085)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1080)) then (let dtb_u_u1088 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1089 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1088)))) else (Obj.repr ((fun (dtb_u_u1094 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1097 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1071) dtb_u_u1073) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1080)) dtb_u_u1094) in (let dtb_u_u1098 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1106 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1072) dtb_u_u1094) in (let dtb_u_u1112 = Obj.obj ((match dtb_u_u1082 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1114) -> (let dtb_u_u1116 = dtb_u_u1114 in (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1116))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1071) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1080)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1118 = (dtb_u_u1112 dtb_u_u1094) in (let dtb_u_u1126 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1072) dtb_u_u1094) in (let dtb_u_u1134 = (((((v_ownSourceInfos_u_udirect dtb_u_u1071) dtb_u_u1073) dtb_u_u1080) dtb_u_u1118) dtb_u_u1094) in (let dtb_u_u1142 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1072) dtb_u_u1094) in (let dtb_u_u1143 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1080) dtb_u_u1118)) in (let dtb_u_u1144 = ((v_selfModsOf dtb_u_u1080) dtb_u_u1118) in (let dtb_u_u1145 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1083) in (let dtb_u_u1146 = ((v_exportedOwnOf dtb_u_u1080) dtb_u_u1144) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1080)) dtb_u_u1134) dtb_u_u1143) (dtb_u_u1081).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1083) (dtb_u_u1081).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1081).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1081).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1080)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1148 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1147))) else 0) in (let dtb_u_u1150 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1150))
  | Base_dDiag.C_Check_OkC (dtb_u_u1152) -> (let dtb_u_u1160 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1072) dtb_u_u1094) in (let dtb_u_u1161 = ((v_missingNamesOf dtb_u_u1146) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1152)) in (let dtb_u_u1162 = ((B_dData_dList.v_filter (fun (dtb_u_u1207 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1207)) dtb_u_u1145)))) dtb_u_u1152) in (if ((B_dData_dList.v_length dtb_u_u1161) > 0) then (let dtb_u_u1163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1144)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1146)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1152)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1161)])) else 0) in (let dtb_u_u1165 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1165)) else (let dtb_u_u1174 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1073) dtb_u_u1162) dtb_u_u1094) in (if (B_dData_dBool.v_not dtb_u_u1174) then (let dtb_u_u1175 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1162)))) else 0) in (let dtb_u_u1177 = (Base_dDiag.C_Check_OkC (dtb_u_u1152)) in dtb_u_u1177)) else (let dtb_u_u1186 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1094) in (let dtb_u_u1194 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1071) dtb_u_u1073) dtb_u_u1080) dtb_u_u1144) dtb_u_u1162) dtb_u_u1094) in (let dtb_u_u1202 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1072) dtb_u_u1094) in (let dtb_u_u1203 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1194); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1152)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1144)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1126 - dtb_u_u1106) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1142 - dtb_u_u1126) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1160 - dtb_u_u1142) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1202 - dtb_u_u1160) / 1000)); "ms"])) else 0) in (let dtb_u_u1205 = (Base_dDiag.C_Check_OkC (dtb_u_u1152)) in dtb_u_u1205)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1133 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1085 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1085) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1088 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1088) else (let dtb_u_u1097 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1098 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1106 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1112 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1114) -> (let dtb_u_u1116 = dtb_u_u1114 in (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1116))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1118 = (dtb_u_u1112 _u_ueffTok) in (let dtb_u_u1126 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1134 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1118) _u_ueffTok) in (let dtb_u_u1142 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1143 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1118)) in (let dtb_u_u1144 = ((v_selfModsOf ctx) dtb_u_u1118) in (let dtb_u_u1145 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1146 = ((v_exportedOwnOf ctx) dtb_u_u1144) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1134) dtb_u_u1143) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1148 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1147))) else 0) in (let dtb_u_u1150 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1150))
  | Base_dDiag.C_Check_OkC (dtb_u_u1152) -> (let dtb_u_u1160 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1161 = ((v_missingNamesOf dtb_u_u1146) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1152)) in (let dtb_u_u1162 = ((B_dData_dList.v_filter (fun (dtb_u_u1207 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1207)) dtb_u_u1145)))) dtb_u_u1152) in (if ((B_dData_dList.v_length dtb_u_u1161) > 0) then (let dtb_u_u1163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1144)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1146)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1152)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1161)])) else 0) in (let dtb_u_u1165 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1165)) else (let dtb_u_u1174 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1162) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1174) then (let dtb_u_u1175 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1162)))) else 0) in (let dtb_u_u1177 = (Base_dDiag.C_Check_OkC (dtb_u_u1152)) in dtb_u_u1177)) else (let dtb_u_u1186 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1194 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1144) dtb_u_u1162) _u_ueffTok) in (let dtb_u_u1202 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1203 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1194); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1152)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1144)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1126 - dtb_u_u1106) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1142 - dtb_u_u1126) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1160 - dtb_u_u1142) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1202 - dtb_u_u1160) / 1000)); "ms"])) else 0) in (let dtb_u_u1205 = (Base_dDiag.C_Check_OkC (dtb_u_u1152)) in dtb_u_u1205)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1127 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1208 : string) (dtb_u_u1209 : string) (dtb_u_u1210 : string) (dtb_u_u1211 : string) (dtb_u_u1217 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1218 : Driver_dDt.t_CheckedPackage) (dtb_u_u1219 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1220 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1225 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1228 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1210) dtb_u_u1225) in (if (B_dData_dBool.v_not dtb_u_u1228) then (let dtb_u_u1230 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1230) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1208) dtb_u_u1209) dtb_u_u1210) dtb_u_u1211) dtb_u_u1217) dtb_u_u1218) dtb_u_u1219) dtb_u_u1220)) dtb_u_u1225)))))))

# 1127 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1228 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1228) then (let dtb_u_u1230 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1230) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1232 : string) (dtb_u_u1233 : string) (dtb_u_u1234 : string) (dtb_u_u1235 : string) (dtb_u_u1241 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1242 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1243 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1244 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (dtb_u_u1245 : string) -> (match dtb_u_u1244 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (match dtb_u_u1246 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1247; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1248 } -> (Obj.repr ((fun (dtb_u_u1253 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1256 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1232) dtb_u_u1233) dtb_u_u1234) dtb_u_u1235) dtb_u_u1241) dtb_u_u1248) dtb_u_u1242) dtb_u_u1243) dtb_u_u1253) in (match dtb_u_u1256 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1257) -> (let dtb_u_u1259 = (Base_dDiag.C_Check_ErrC (dtb_u_u1257)) in dtb_u_u1259)
  | Base_dDiag.C_Check_OkC (dtb_u_u1261) -> (let dtb_u_u1269 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1232) dtb_u_u1234) dtb_u_u1235) dtb_u_u1241) dtb_u_u1245) (Driver_dSplit.v_canonicalTopo dtb_u_u1247)) dtb_u_u1253) in (let dtb_u_u1271 = (match dtb_u_u1269 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1273))
  | Base_dDiag.C_Check_OkC (dtb_u_u1274) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1274; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1248).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1271))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (let dtb_u_u1277 = (Base_dDiag.C_Check_ErrC (dtb_u_u1275)) in (Obj.repr ((fun (dtb_u_u1278 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1277))))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (match dtb_u_u1246 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1247; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1248 } -> (let dtb_u_u1256 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1248) mc1) mc2) _u_ueffTok) in (match dtb_u_u1256 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1257) -> (let dtb_u_u1259 = (Base_dDiag.C_Check_ErrC (dtb_u_u1257)) in dtb_u_u1259)
  | Base_dDiag.C_Check_OkC (dtb_u_u1261) -> (let dtb_u_u1269 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1247)) _u_ueffTok) in (let dtb_u_u1271 = (match dtb_u_u1269 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1273))
  | Base_dDiag.C_Check_OkC (dtb_u_u1274) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1274; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1248).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1271))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (let dtb_u_u1277 = (Base_dDiag.C_Check_ErrC (dtb_u_u1275)) in dtb_u_u1277)
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : string) (dtb_u_u1290 : t_SplitInputs) (dtb_u_u1291 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1292 : string) (dtb_u_u1293 : bool) (dtb_u_u1294 : string) -> (Obj.repr ((fun (dtb_u_u1299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1302 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1279) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1291) dtb_u_u1290) dtb_u_u1299) in (let dtb_u_u1310 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1279) dtb_u_u1280) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1291) (dtb_u_u1290).f_SplitInputs_siDepIfaces) dtb_u_u1292) dtb_u_u1293) dtb_u_u1299) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1279) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1291) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1290).f_SplitInputs_siClosure))) dtb_u_u1302) dtb_u_u1310) dtb_u_u1294)) dtb_u_u1299)))))))

# 269 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1302 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1310 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1302) dtb_u_u1310) outDir)) _u_ueffTok))))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 301 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1327 : string) (dtb_u_u1328 : string) (dtb_u_u1329 : string) (dtb_u_u1330 : string) (dtb_u_u1331 : string) (dtb_u_u1338 : t_SplitInputs) (dtb_u_u1339 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1340 : string) (dtb_u_u1341 : string) (dtb_u_u1342 : Driver_dDt.t_PreparedTestEntry) -> (Obj.repr ((fun (dtb_u_u1347 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1350 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1327) dtb_u_u1329) dtb_u_u1330) dtb_u_u1331) dtb_u_u1339) dtb_u_u1338) dtb_u_u1347) in (let dtb_u_u1358 = ((((((((Driver_dDt.v_dtSplitPrepared_u_udirect dtb_u_u1327) dtb_u_u1328) dtb_u_u1330) dtb_u_u1331) dtb_u_u1339) dtb_u_u1340) dtb_u_u1342) dtb_u_u1347) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1327) dtb_u_u1329) dtb_u_u1330) dtb_u_u1331) dtb_u_u1339) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1338).f_SplitInputs_siClosure))) dtb_u_u1350) dtb_u_u1358) dtb_u_u1341)) dtb_u_u1347)))))))

# 301 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1350 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1358 = ((((((((Driver_dDt.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1350) dtb_u_u1358) outDir)) _u_ueffTok))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1359 : string) (dtb_u_u1360 : string) (dtb_u_u1361 : string) (dtb_u_u1362 : string) (dtb_u_u1363 : string) (dtb_u_u1370 : t_SplitInputs) (dtb_u_u1371 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1372 : string) (dtb_u_u1373 : bool) (dtb_u_u1374 : string) -> (Obj.repr ((fun (dtb_u_u1379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1382 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1359) dtb_u_u1360) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) (dtb_u_u1370).f_SplitInputs_siDepIfaces) dtb_u_u1372) dtb_u_u1373) dtb_u_u1379) in (let dtb_u_u1390 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1359) dtb_u_u1360) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) dtb_u_u1372) dtb_u_u1373) dtb_u_u1379) in (let dtb_u_u1391 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1372)) else 0) in (let dtb_u_u1397 = Obj.obj ((let dtb_u_u1400 = ((((v_auditCompare "compile") dtb_u_u1372) (v_splitSignatureOf dtb_u_u1382)) (v_splitSignatureOf dtb_u_u1390)) in (Obj.repr ((fun (dtb_u_u1401 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1400))))) in (let dtb_u_u1402 = (dtb_u_u1397 dtb_u_u1379) in (match dtb_u_u1402 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1403) -> (let dtb_u_u1405 = (Base_dDiag.C_Check_ErrC (dtb_u_u1403)) in dtb_u_u1405)
  | Base_dDiag.C_Check_OkC (dtb_u_u1407) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1359) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1371) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1370).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1382) dtb_u_u1374)) dtb_u_u1379)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1382 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1390 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1391 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1397 = Obj.obj ((let dtb_u_u1400 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1382)) (v_splitSignatureOf dtb_u_u1390)) in (Obj.repr ((fun (dtb_u_u1401 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1400))))) in (let dtb_u_u1402 = (dtb_u_u1397 _u_ueffTok) in (match dtb_u_u1402 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1403) -> (let dtb_u_u1405 = (Base_dDiag.C_Check_ErrC (dtb_u_u1403)) in dtb_u_u1405)
  | Base_dDiag.C_Check_OkC (dtb_u_u1407) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1382) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1408 : string) (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1412 : string) (dtb_u_u1419 : t_SplitInputs) (dtb_u_u1420 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1421 : string) (dtb_u_u1422 : bool) (dtb_u_u1423 : string) -> (Obj.repr ((fun (dtb_u_u1428 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1431 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1411) dtb_u_u1428) in (if dtb_u_u1431 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1408) dtb_u_u1409) dtb_u_u1410) dtb_u_u1411) dtb_u_u1412) dtb_u_u1419) dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1423)) dtb_u_u1428) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1408) dtb_u_u1409) dtb_u_u1410) dtb_u_u1411) dtb_u_u1412) dtb_u_u1419) dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1423)) dtb_u_u1428)))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1431 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1431 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1268 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1432 : string) (dtb_u_u1433 : string) (dtb_u_u1434 : string) (dtb_u_u1435 : string) (dtb_u_u1441 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1442 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1443 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1444 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1449 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1450 = Obj.obj (dtb_u_u1444) in (let dtb_u_u1452 = (dtb_u_u1450 dtb_u_u1449) in (match dtb_u_u1452 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1453) -> (let dtb_u_u1455 = (Base_dDiag.C_Check_ErrC (dtb_u_u1453)) in dtb_u_u1455)
  | Base_dDiag.C_Check_OkC (dtb_u_u1457) -> (let dtb_u_u1465 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1432) dtb_u_u1433) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1457)) dtb_u_u1442) dtb_u_u1443) dtb_u_u1449) in (match dtb_u_u1465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1466) -> (let dtb_u_u1468 = (Base_dDiag.C_Check_ErrC (dtb_u_u1466)) in dtb_u_u1468)
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1472 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1457); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1470 })) in dtb_u_u1472)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1268 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1450 = Obj.obj (checked) in (let dtb_u_u1452 = (dtb_u_u1450 _u_ueffTok) in (match dtb_u_u1452 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1453) -> (let dtb_u_u1455 = (Base_dDiag.C_Check_ErrC (dtb_u_u1453)) in dtb_u_u1455)
  | Base_dDiag.C_Check_OkC (dtb_u_u1457) -> (let dtb_u_u1465 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1457)) pre) clean) _u_ueffTok) in (match dtb_u_u1465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1466) -> (let dtb_u_u1468 = (Base_dDiag.C_Check_ErrC (dtb_u_u1466)) in dtb_u_u1468)
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1472 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1457); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1470 })) in dtb_u_u1472)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1262 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1262 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 842 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1486 : string) (dtb_u_u1487 : string) (dtb_u_u1488 : string) (dtb_u_u1489 : string) (dtb_u_u1495 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1496 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1497 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1498 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1503 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1506 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1486) dtb_u_u1487) dtb_u_u1488) dtb_u_u1489) dtb_u_u1495) dtb_u_u1496) dtb_u_u1503) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1486) dtb_u_u1487) dtb_u_u1488) dtb_u_u1489) dtb_u_u1496) dtb_u_u1506) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1486) dtb_u_u1488) dtb_u_u1489) dtb_u_u1496) dtb_u_u1497))) dtb_u_u1503)))))))

# 842 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1498 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1506 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1506) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1282 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1507 : string) (dtb_u_u1508 : string) (dtb_u_u1509 : string) (dtb_u_u1514 : bool) (dtb_u_u1515 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1516 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1514 then (let dtb_u_u1518 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1519 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1518)))) else (Obj.repr ((fun (dtb_u_u1524 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1527 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) dtb_u_u1516) dtb_u_u1524) in (let dtb_u_u1529 = (match dtb_u_u1527 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> dtb_u_u1531
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1529)))))))

# 1282 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1518 = B_dData_dList.C_List_Nil in dtb_u_u1518) else (let dtb_u_u1527 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1529 = (match dtb_u_u1527 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> dtb_u_u1531
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1529))))

# 146 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1534 : string) (dtb_u_u1535 : string) (dtb_u_u1541 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1542 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1543 : int) (dtb_u_u1544 : bool) (dtb_u_u1545 : t_CheckScopes) (dtb_u_u1546 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1551 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1554 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1532) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1546)) dtb_u_u1551) in (if dtb_u_u1554 then (let dtb_u_u1560 = Obj.obj ((if (dtb_u_u1545).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1541) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1546)))) else (let dtb_u_u1563 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1564 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1563)))))) in (let dtb_u_u1565 = (dtb_u_u1560 dtb_u_u1551) in (if (B_dData_dBool.v_not (dtb_u_u1545).f_CheckScopes_csLib) then (let dtb_u_u1567 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1567) else (let dtb_u_u1569 = ((v_ownLibModuleNames dtb_u_u1542) dtb_u_u1546) in (let dtb_u_u1570 = (let dtb_u_u1598 = dtb_u_u1565 in (match dtb_u_u1598 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1599) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1600) -> (match dtb_u_u1600 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1601; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1602 } -> dtb_u_u1602
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1569) = 0) then (let dtb_u_u1572 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1572) else (let dtb_u_u1581 = ((v_elabFullRequested_u_udirect dtb_u_u1534) dtb_u_u1551) in (let dtb_u_u1582 = (if (dtb_u_u1545).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1569) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1570)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1581) then dtb_u_u1582 else false) then (let dtb_u_u1583 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1569)))) else 0) in (let dtb_u_u1585 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1585)) else (let dtb_u_u1594 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1541) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1569))) dtb_u_u1551) in (let dtb_u_u1596 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1565)) (v_dropSecondOk dtb_u_u1594)) in dtb_u_u1596))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1546) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1545).f_CheckScopes_csLib then (let dtb_u_u1604 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1546) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1546)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1546)) in dtb_u_u1604) else (let dtb_u_u1607 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1607))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1609) -> (if (B_dData_dBool.v_not (dtb_u_u1545).f_CheckScopes_csLib) then (let dtb_u_u1611 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1611) else (let dtb_u_u1620 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1541) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1609))) dtb_u_u1551) in (let dtb_u_u1622 = (v_dropSecondOk dtb_u_u1620) in dtb_u_u1622)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 634 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1627 : string) (dtb_u_u1633 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1634 : int) (dtb_u_u1635 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1636 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1635).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1638 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1639 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1638))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1640) -> (Obj.repr ((fun (dtb_u_u1645 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1648 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1624) dtb_u_u1625) dtb_u_u1626) dtb_u_u1627) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1645) in (match dtb_u_u1648 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1649 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1651 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1651))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1653) -> (let dtb_u_u1655 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1653))) in dtb_u_u1655)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 698 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1657 : string) (dtb_u_u1658 : string) (dtb_u_u1659 : string) (dtb_u_u1660 : string) (dtb_u_u1666 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1667 : int) (dtb_u_u1668 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1669 : string) -> (if (dtb_u_u1667 <= 0) then (let dtb_u_u1671 = false in (Obj.repr ((fun (dtb_u_u1672 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1671)))) else (match ((v_findDepPackage dtb_u_u1669) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1668)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1674 = false in (Obj.repr ((fun (dtb_u_u1675 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1674))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1676) -> (let dtb_u_u1677 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1669)) else 0) in (Obj.repr ((fun (dtb_u_u1682 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1685 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1682) in (let dtb_u_u1693 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1657) dtb_u_u1658) dtb_u_u1659) dtb_u_u1660) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1676))) dtb_u_u1666) (dtb_u_u1667 - 1)) false) v_checkScopesLib) dtb_u_u1676) dtb_u_u1682) in (let dtb_u_u1695 = (match dtb_u_u1693 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1697) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1698) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1695)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 716 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1699 : string) (dtb_u_u1700 : string) (dtb_u_u1701 : string) (dtb_u_u1702 : string) (dtb_u_u1708 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1709 : int) (dtb_u_u1710 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1711 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1712 : string) -> (Obj.repr ((fun (dtb_u_u1717 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1720 = ((((((v_probeRequired_u_udirect dtb_u_u1699) dtb_u_u1701) dtb_u_u1710) dtb_u_u1711) dtb_u_u1712) dtb_u_u1717) in (match dtb_u_u1720 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1721) -> (let dtb_u_u1723 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1721)) in dtb_u_u1723)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1732 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1712) dtb_u_u1717) in (if dtb_u_u1732 then ((Obj.magic (((((v_probeRequired dtb_u_u1699) dtb_u_u1701) dtb_u_u1710) dtb_u_u1711) dtb_u_u1712)) dtb_u_u1717) else (let dtb_u_u1734 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1734)))
  | _ -> failwith "DT: impossible branch"
))))))
# 736 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1738 : string) (dtb_u_u1739 : string) (dtb_u_u1745 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1746 : int) (dtb_u_u1747 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1748 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1749 : string B_dData_dList.t_List) (dtb_u_u1750 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u1749 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1751, dtb_u_u1752) -> (Obj.repr ((fun (dtb_u_u1757 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1760 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1736) dtb_u_u1737) dtb_u_u1738) dtb_u_u1739) dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1751) dtb_u_u1757) in (match dtb_u_u1760 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1762 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1762)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1764) -> ((Obj.magic ((((((((((v_goPkgsAt dtb_u_u1736) dtb_u_u1737) dtb_u_u1738) dtb_u_u1739) dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1752) ((B_dData_dList.v_append dtb_u_u1750) dtb_u_u1764))) dtb_u_u1757)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1750) then (let dtb_u_u1765 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1767 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1768 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1767))))) else (let dtb_u_u1770 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1750)) in (Obj.repr ((fun (dtb_u_u1771 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1770)))))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1785 : string) (dtb_u_u1786 : string) (dtb_u_u1787 : string) (dtb_u_u1788 : string) (dtb_u_u1794 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1795 : int) (dtb_u_u1796 : bool) (dtb_u_u1797 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1798 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1803 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1806 = ((v_elabFullRequested_u_udirect dtb_u_u1787) dtb_u_u1803) in (if dtb_u_u1806 then ((Obj.magic (((((((v_fullCheckTarget dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) dtb_u_u1797) dtb_u_u1798)) dtb_u_u1803) else (let dtb_u_u1814 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) dtb_u_u1797) dtb_u_u1803) in (let dtb_u_u1822 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1787) dtb_u_u1803) in (if dtb_u_u1822 then ((Obj.magic ((((((((((v_auditCheckAt dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) dtb_u_u1814) dtb_u_u1798)) dtb_u_u1803) else (let dtb_u_u1830 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) dtb_u_u1814) dtb_u_u1798) dtb_u_u1803) in (let dtb_u_u1838 = (((((((v_cleanForWrite_u_udirect dtb_u_u1785) dtb_u_u1787) dtb_u_u1788) dtb_u_u1796) dtb_u_u1797) dtb_u_u1814) dtb_u_u1803) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1797) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1814))) dtb_u_u1838) (let dtb_u_u1840 = dtb_u_u1830 in (Obj.repr ((fun (dtb_u_u1841 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1840)))))) dtb_u_u1803))))))))))))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1842 : string) (dtb_u_u1843 : string) (dtb_u_u1844 : string) (dtb_u_u1845 : string) (dtb_u_u1851 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1852 : int) (dtb_u_u1853 : bool) (dtb_u_u1854 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1855 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1856 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1861 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1864 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1842) dtb_u_u1843) dtb_u_u1844) dtb_u_u1845) dtb_u_u1851) dtb_u_u1852) dtb_u_u1854) dtb_u_u1855) dtb_u_u1861) in (match dtb_u_u1864 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1865 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1842) dtb_u_u1844) dtb_u_u1845) dtb_u_u1854) dtb_u_u1856)) dtb_u_u1861))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1866) -> (let dtb_u_u1874 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1842) dtb_u_u1844) dtb_u_u1845) dtb_u_u1854) dtb_u_u1855) dtb_u_u1861) in (match dtb_u_u1874 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1875) -> (let dtb_u_u1876 = (if dtb_u_u1853 then B_dData_dList.C_List_Nil else dtb_u_u1875) in (let dtb_u_u1877 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1854)))) else 0) in (let dtb_u_u1878 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1876)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1842) dtb_u_u1844) dtb_u_u1845) dtb_u_u1854) dtb_u_u1856) dtb_u_u1866) dtb_u_u1876)) dtb_u_u1861))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1879 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1854)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1842) dtb_u_u1844) dtb_u_u1845) dtb_u_u1854) dtb_u_u1856) dtb_u_u1866)) dtb_u_u1861))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1883 : string) (dtb_u_u1889 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1890 : int) (dtb_u_u1891 : bool) (dtb_u_u1892 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1893 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1894 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1895 = (Driver_dDt.v_targetSubject dtb_u_u1894) in (let dtb_u_u1896 = (Driver_dDt.v_targetSubjectKind dtb_u_u1894) in (let dtb_u_u1897 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1896; " entry="; dtb_u_u1895])) else 0) in (Obj.repr ((fun (dtb_u_u1902 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1905 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1889) dtb_u_u1890) dtb_u_u1891) dtb_u_u1892) dtb_u_u1893) dtb_u_u1894) dtb_u_u1902) in (let dtb_u_u1913 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1880) dtb_u_u1882) dtb_u_u1883) dtb_u_u1892) dtb_u_u1894) dtb_u_u1902) in (let dtb_u_u1919 = Obj.obj ((let dtb_u_u1922 = ((((v_auditCompare dtb_u_u1896) dtb_u_u1895) (v_checkSignatureOf dtb_u_u1905)) (v_checkSignatureOf dtb_u_u1913)) in (Obj.repr ((fun (dtb_u_u1923 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1922))))) in (let dtb_u_u1924 = (dtb_u_u1919 dtb_u_u1902) in (match dtb_u_u1924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1925) -> (let dtb_u_u1927 = (Base_dDiag.C_Check_ErrC (dtb_u_u1925)) in dtb_u_u1927)
  | Base_dDiag.C_Check_OkC (dtb_u_u1929) -> (let dtb_u_u1937 = (((((((v_cleanForWrite_u_udirect dtb_u_u1880) dtb_u_u1882) dtb_u_u1883) dtb_u_u1891) dtb_u_u1892) dtb_u_u1893) dtb_u_u1902) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1892) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1893))) dtb_u_u1937) (let dtb_u_u1939 = dtb_u_u1905 in (Obj.repr ((fun (dtb_u_u1940 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1939)))))) dtb_u_u1902))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 146 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1554 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1554 then (let dtb_u_u1560 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) else (let dtb_u_u1563 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1564 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1563)))))) in (let dtb_u_u1565 = (dtb_u_u1560 _u_ueffTok) in (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1567 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1567) else (let dtb_u_u1569 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1570 = (let dtb_u_u1598 = dtb_u_u1565 in (match dtb_u_u1598 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1599) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u1600) -> (match dtb_u_u1600 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1601; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1602 } -> dtb_u_u1602
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1569) = 0) then (let dtb_u_u1572 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1572) else (let dtb_u_u1581 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1582 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1569) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1570)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1581) then dtb_u_u1582 else false) then (let dtb_u_u1583 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1569)))) else 0) in (let dtb_u_u1585 = (v_dropSecondOk dtb_u_u1565) in dtb_u_u1585)) else (let dtb_u_u1594 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1569))) _u_ueffTok) in (let dtb_u_u1596 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1565)) (v_dropSecondOk dtb_u_u1594)) in dtb_u_u1596))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1604 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1604) else (let dtb_u_u1607 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1607))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1609) -> (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1611 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1611) else (let dtb_u_u1620 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1609))) _u_ueffTok) in (let dtb_u_u1622 = (v_dropSecondOk dtb_u_u1620) in dtb_u_u1622)))
  | _ -> failwith "DT: impossible branch"
))))
# 634 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1638 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1638)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1640) -> (let dtb_u_u1648 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1648 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1649 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1651 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1651))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1653) -> (let dtb_u_u1655 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1653))) in dtb_u_u1655)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 698 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1671 = false in dtb_u_u1671) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1674 = false in dtb_u_u1674)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1676) -> (let dtb_u_u1677 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1685 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1693 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1676))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1676) _u_ueffTok) in (let dtb_u_u1695 = (match dtb_u_u1693 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1697) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1698) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1695))))
  | _ -> failwith "DT: impossible branch"
)))
# 716 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1720 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1720 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1721) -> (let dtb_u_u1723 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1721)) in dtb_u_u1723)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1732 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1732 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1734 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1734)))
  | _ -> failwith "DT: impossible branch"
)))
# 736 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1751, dtb_u_u1752) -> (let dtb_u_u1760 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1751) _u_ueffTok) in (match dtb_u_u1760 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1762 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1762)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1764) -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1752) ((B_dData_dList.v_append mc5) dtb_u_u1764))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1765 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1767 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1767)) else (let dtb_u_u1770 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1770))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1806 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1806 then ((Obj.magic (((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) raw) ctx) target)) _u_ueffTok) else (let dtb_u_u1814 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1822 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1822 then ((Obj.magic ((((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1814) target)) _u_ueffTok) else (let dtb_u_u1830 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1814) target) _u_ueffTok) in (let dtb_u_u1838 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1814) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1814))) dtb_u_u1838) (let dtb_u_u1840 = dtb_u_u1830 in (Obj.repr ((fun (dtb_u_u1841 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1840)))))) _u_ueffTok)))))))))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1864 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1864 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1865 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1866) -> (let dtb_u_u1874 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1874 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1875) -> (let dtb_u_u1876 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1875) in (let dtb_u_u1877 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1878 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1876)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1866) dtb_u_u1876)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1879 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1866)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1895 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1896 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1897 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1896; " entry="; dtb_u_u1895])) else 0) in (let dtb_u_u1905 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1913 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1919 = Obj.obj ((let dtb_u_u1922 = ((((v_auditCompare dtb_u_u1896) dtb_u_u1895) (v_checkSignatureOf dtb_u_u1905)) (v_checkSignatureOf dtb_u_u1913)) in (Obj.repr ((fun (dtb_u_u1923 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1922))))) in (let dtb_u_u1924 = (dtb_u_u1919 _u_ueffTok) in (match dtb_u_u1924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1925) -> (let dtb_u_u1927 = (Base_dDiag.C_Check_ErrC (dtb_u_u1925)) in dtb_u_u1927)
  | Base_dDiag.C_Check_OkC (dtb_u_u1929) -> (let dtb_u_u1937 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1937) (let dtb_u_u1939 = dtb_u_u1905 in (Obj.repr ((fun (dtb_u_u1940 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1939)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u1941 : string) (dtb_u_u1942 : string) (dtb_u_u1943 : string) (dtb_u_u1944 : string) (dtb_u_u1950 : bool) (dtb_u_u1951 : bool) (dtb_u_u1952 : t_CheckScopes) (dtb_u_u1953 : Frontend_dPackages_dPkg.t_Package) -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage dtb_u_u1952)) then (let dtb_u_u1955 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1956 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1955)))) else (Obj.repr ((fun (dtb_u_u1961 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1964 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1941) dtb_u_u1943) dtb_u_u1953) dtb_u_u1961) in (match dtb_u_u1964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> (let dtb_u_u1967 = (Base_dDiag.C_Check_ErrC (dtb_u_u1965)) in dtb_u_u1967)
  | Base_dDiag.C_Check_OkC (dtb_u_u1969) -> (let dtb_u_u1970 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1950) dtb_u_u1969) in (let dtb_u_u1978 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1941) dtb_u_u1942) dtb_u_u1943) dtb_u_u1944) dtb_u_u1970) dtb_u_u1961) in ((Obj.magic ((((((((((v_checkPackageAt dtb_u_u1941) dtb_u_u1942) dtb_u_u1943) dtb_u_u1944) dtb_u_u1970) dtb_u_u1978) 64) dtb_u_u1951) dtb_u_u1952) dtb_u_u1953)) dtb_u_u1961)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 105 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u1955 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1955) else (let dtb_u_u1964 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> (let dtb_u_u1967 = (Base_dDiag.C_Check_ErrC (dtb_u_u1965)) in dtb_u_u1967)
  | Base_dDiag.C_Check_OkC (dtb_u_u1969) -> (let dtb_u_u1970 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1969) in (let dtb_u_u1978 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u1970) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPackageAt nFs) nClock) nEnv) nProcess) dtb_u_u1970) dtb_u_u1978) 64) wantWarnings) scopes) pkg)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 628 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u1979 : string) (dtb_u_u1980 : string) (dtb_u_u1981 : string) (dtb_u_u1982 : string) (dtb_u_u1988 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1989 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1997 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1979) dtb_u_u1980) dtb_u_u1981) dtb_u_u1982) dtb_u_u1988) dtb_u_u1994) in ((Obj.magic ((((((((v_depIfacesOfWithAt dtb_u_u1979) dtb_u_u1980) dtb_u_u1981) dtb_u_u1982) dtb_u_u1997) 64) dtb_u_u1988) dtb_u_u1989)) dtb_u_u1994))))))

# 628 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1997 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) dtb_u_u1997) 64) ctx) mods)) _u_ueffTok)))

# 1300 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u1998 : string) (dtb_u_u1999 : string) (dtb_u_u2000 : string) (dtb_u_u2001 : string) (dtb_u_u2007 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2012 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2015 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1998) dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2007) dtb_u_u2012) in (let dtb_u_u2023 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u1998) dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2007) dtb_u_u2015) dtb_u_u2012) in (let dtb_u_u2025 = { f_SplitInputs_siClosure = dtb_u_u2015; f_SplitInputs_siDepIfaces = dtb_u_u2023 } in dtb_u_u2025)))))))

# 1300 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2015 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2023 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2015) _u_ueffTok) in (let dtb_u_u2025 = { f_SplitInputs_siClosure = dtb_u_u2015; f_SplitInputs_siDepIfaces = dtb_u_u2023 } in dtb_u_u2025))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2027 : string) (dtb_u_u2028 : string) (dtb_u_u2029 : string) (dtb_u_u2030 : string) (dtb_u_u2031 : string) (dtb_u_u2038 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2039 : string) (dtb_u_u2040 : bool) (dtb_u_u2041 : string) -> (Obj.repr ((fun (dtb_u_u2046 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2049 = ((((((v_splitInputsOf_u_udirect dtb_u_u2027) dtb_u_u2029) dtb_u_u2030) dtb_u_u2031) dtb_u_u2038) dtb_u_u2046) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u2027) dtb_u_u2028) dtb_u_u2029) dtb_u_u2030) dtb_u_u2031) dtb_u_u2049) dtb_u_u2038) dtb_u_u2039) dtb_u_u2040) dtb_u_u2041)) dtb_u_u2046))))))

# 226 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2049 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2049) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__315; f_CheckScopes_csApp = dtb__316; f_CheckScopes_csTests = dtb__317 } -> dtb__315
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__318; f_CheckScopes_csApp = dtb__319; f_CheckScopes_csTests = dtb__320 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__321; f_CheckScopes_csApp = dtb__322; f_CheckScopes_csTests = dtb__323 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 1296 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__324; f_SplitInputs_siDepIfaces = dtb__325 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 1297 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__326; f_SplitInputs_siDepIfaces = dtb__327 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))
