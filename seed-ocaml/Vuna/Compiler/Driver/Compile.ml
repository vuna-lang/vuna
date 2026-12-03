open Vuna_runtime
type t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 140 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 140 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 137 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 137 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 179 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 300 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 300 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 273 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u149 : string) (dtb_u_u150 : string) (dtb_u_u151 : string) (dtb_u_u156 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u157 : string) (dtb_u_u158 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect dtb_u_u149) dtb_u_u151) dtb_u_u157) dtb_u_u163) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u149) dtb_u_u150) dtb_u_u151) dtb_u_u156) dtb_u_u163) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect dtb_u_u149) (String.concat "" [dtb_u_u157; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) dtb_u_u163) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u149) dtb_u_u157) dtb_u_u158) dtb_u_u163) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u206 = (((((v_copyFfiFiles_u_udirect dtb_u_u149) dtb_u_u151) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u156)) dtb_u_u157) dtb_u_u163) in (let dtb_u_u214 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u149) (dtb_u_u157 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u158) dtb_u_u206)) dtb_u_u163) in (let dtb_u_u215 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u217 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u217))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 273 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) _u_ueffTok) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u206 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u214 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u206)) _u_ueffTok) in (let dtb_u_u215 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u217 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u217))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 328 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u219 : string) (dtb_u_u222 : string) (dtb_u_u223 : string) (dtb_u_u224 : string) -> (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u232 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u219) dtb_u_u222) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u223, B_dData_dList.C_List_Nil))))))) dtb_u_u229) in (let dtb_u_u234 = (if (dtb_u_u232 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u224; ": sh build.sh "; dtb_u_u223; " failed in "; dtb_u_u222; " (exit "; (string_of_int dtb_u_u232); ")"]))) in dtb_u_u234))))))

# 328 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u232 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u234 = (if (dtb_u_u232 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u232); ")"]))) in dtb_u_u234)))

# 340 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 360 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__37)
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 374 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> dtb__38
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 398 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 410 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> dtb__39
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 417 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 424 "Vuna/Compiler/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-state", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 429 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) (mods0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let hasPrelude = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let preludeByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendPrelude preludeByPkg) hasPrelude)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

# 460 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u264 : string) (dtb_u_u265 : string) (dtb_u_u266 : string) (dtb_u_u267 : string) (dtb_u_u273 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u274 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u279 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u282 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u279) in (let dtb_u_u290 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u265) dtb_u_u279) in (let dtb_u_u298 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u264) dtb_u_u273) dtb_u_u274) dtb_u_u279) in (let dtb_u_u306 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u265) dtb_u_u279) in (let dtb_u_u307 = ((v_ifaceModsWithRaw dtb_u_u274) dtb_u_u298) in (let dtb_u_u313 = Obj.obj ((let dtb_u_u316 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u307)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u306 - dtb_u_u290) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u316))))) in (let dtb_u_u318 = (dtb_u_u313 dtb_u_u279) in (let dtb_u_u326 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u279) in (let dtb_u_u327 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u307) in (let dtb_u_u328 = (Driver_dGraph.v_graphStats dtb_u_u327) in (let dtb_u_u329 = (match (Driver_dGraph.v_graphLayers dtb_u_u327) with
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (string_of_int (B_dData_dList.v_length dtb_u_u334))
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u330 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u329])) else 0) in (let dtb_u_u332 = dtb_u_u307 in dtb_u_u332)))))))))))))))))

# 460 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u282 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u290 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u298 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u306 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u307 = ((v_ifaceModsWithRaw pkgs) dtb_u_u298) in (let dtb_u_u313 = Obj.obj ((let dtb_u_u316 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u307)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u306 - dtb_u_u290) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u316))))) in (let dtb_u_u318 = (dtb_u_u313 _u_ueffTok) in (let dtb_u_u326 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u327 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u307) in (let dtb_u_u328 = (Driver_dGraph.v_graphStats dtb_u_u327) in (let dtb_u_u329 = (match (Driver_dGraph.v_graphLayers dtb_u_u327) with
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (string_of_int (B_dData_dList.v_length dtb_u_u334))
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u330 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u329])) else 0) in (let dtb_u_u332 = dtb_u_u307 in dtb_u_u332))))))))))))))

# 493 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = name))

# 496 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots))

# 533 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 536 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 563 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 566 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 573 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 576 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 579 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 582 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if ((B_dData_dList.v_memName (dtb__54).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__55) mc1) else ((v_distinctPkgs dtb__55) (B_dData_dList.C_List__x58__x58_ ((dtb__54).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u359 : string) (dtb_u_u360 : string) (dtb_u_u364 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u365 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u365 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u366, dtb_u_u367) -> (Obj.repr ((fun (dtb_u_u372 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u375 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u359) dtb_u_u360) dtb_u_u364) dtb_u_u366) dtb_u_u372) in (let dtb_u_u383 = (((((v_probePairs_u_udirect dtb_u_u359) dtb_u_u360) dtb_u_u364) dtb_u_u367) dtb_u_u372) in (match dtb_u_u375 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u391 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u372) in (let dtb_u_u393 = dtb_u_u383 in dtb_u_u393))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u395) -> (let dtb_u_u403 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u372) in (let dtb_u_u405 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u366; B_dData_dPair.f_Pair_second = dtb_u_u395 }, dtb_u_u383)) in dtb_u_u405))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u408 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u409 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u408))))
  | _ -> failwith "DT: impossible branch"
))
# 588 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u366, dtb_u_u367) -> (let dtb_u_u375 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u366) _u_ueffTok) in (let dtb_u_u383 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u367) _u_ueffTok) in (match dtb_u_u375 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u391 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u393 = dtb_u_u383 in dtb_u_u393))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u395) -> (let dtb_u_u403 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u405 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u366; B_dData_dPair.f_Pair_second = dtb_u_u395 }, dtb_u_u383)) in dtb_u_u405))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u408 = B_dData_dList.C_List_Nil in dtb_u_u408)
  | _ -> failwith "DT: impossible branch"
))

# 605 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__67) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__67)) else ((v_findDepPackage mc0) dtb__68))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if ((B_dData_dList.v_memName dtb__69) dtb__70) then true else (v_duplicateNamesOf dtb__70))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 685 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__71) = mc0) then (dtb__71).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__72))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 786 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u424 : string) -> (Obj.repr ((fun (dtb_u_u431 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u434 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u424) "VUNA_ELAB_FULL") dtb_u_u431) in (let dtb_u_u436 = (dtb_u_u434 = "1") in dtb_u_u436))))))

# 786 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u434 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u436 = (dtb_u_u434 = "1") in dtb_u_u436)))

# 794 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u438 : string) -> (Obj.repr ((fun (dtb_u_u445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u448 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u438) "VUNA_IFACE_AUDIT") dtb_u_u445) in (let dtb_u_u450 = (dtb_u_u448 = "1") in dtb_u_u450))))))

# 794 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u448 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u450 = (dtb_u_u448 = "1") in dtb_u_u450)))

# 804 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__77) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__77))
  | Base_dDiag.C_Check_OkC (dtb__78) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__79) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__79))
  | Base_dDiag.C_Check_OkC (dtb__80) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__80)))
  | _ -> failwith "DT: impossible branch"
))

# 814 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__82) B_dData_dList.C_List_Nil) then dtb__81 else (String.concat "" [dtb__81; "\n"; (v_joinLines dtb__82)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 820 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 841 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u465 : string) (dtb_u_u466 : string) (dtb_u_u467 : string) (dtb_u_u472 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u473 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u472).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u478 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u481 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u465) dtb_u_u466) dtb_u_u467) dtb_u_u472) dtb_u_u478) in (let dtb_u_u489 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u465) dtb_u_u466) dtb_u_u478) in (let dtb_u_u491 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u473); "|"; dtb_u_u489; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u481))])) in dtb_u_u491))))))))

# 841 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u473 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u481 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u489 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u491 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u473); "|"; dtb_u_u489; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u481))])) in dtb_u_u491)))))

# 343 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u493 : string) (dtb_u_u494 : string) (dtb_u_u495 : string) (dtb_u_u500 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u505 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u508 = (((((v_packageEnvHash_u_udirect dtb_u_u493) dtb_u_u494) dtb_u_u495) dtb_u_u500) dtb_u_u505) in (let dtb_u_u509 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u500); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u500); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u500)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u508); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u500) } in (let dtb_u_u529 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u517 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u522 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u525 = (((((v_packageEnvHash_u_udirect dtb_u_u493) dtb_u_u494) dtb_u_u495) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u517)) dtb_u_u522) in (let dtb_u_u527 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u517); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u517); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u517)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u525); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u517) } in dtb_u_u527))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u500)) dtb_u_u505) in (let dtb_u_u531 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u509, dtb_u_u529)) in dtb_u_u531))))))))

# 343 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u508 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u509 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u508); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u529 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u517 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u522 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u525 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u517)) dtb_u_u522) in (let dtb_u_u527 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u517); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u517); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u517)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u525); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u517) } in dtb_u_u527))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u531 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u509, dtb_u_u529)) in dtb_u_u531)))))

# 443 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u533 : string) (dtb_u_u534 : string) (dtb_u_u535 : string) (dtb_u_u536 : string) (dtb_u_u542 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u547 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u550 = (((((v_pkgTableEff_u_udirect dtb_u_u533) dtb_u_u535) dtb_u_u536) dtb_u_u542) dtb_u_u547) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u533) dtb_u_u534) dtb_u_u535) dtb_u_u536) dtb_u_u542) dtb_u_u550)) dtb_u_u547))))))

# 443 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u550 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u550)) _u_ueffTok)))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u551 : string) (dtb_u_u552 : string) (dtb_u_u553 : string) (dtb_u_u554 : string) (dtb_u_u560 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u565 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u568 = (((((v_pkgTableEff_u_udirect dtb_u_u551) dtb_u_u553) dtb_u_u554) dtb_u_u560) dtb_u_u565) in ((Obj.magic (((Driver_dCompile_dScan.v_closureModsEff dtb_u_u551) dtb_u_u560) dtb_u_u568)) dtb_u_u565))))))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u568 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((Driver_dCompile_dScan.v_closureModsEff nFs) ctx) dtb_u_u568)) _u_ueffTok)))

# 500 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u569 : string) (dtb_u_u570 : string) (dtb_u_u571 : string) (dtb_u_u572 : string) (dtb_u_u578 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u579 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u584 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u587 = (((((v_pkgTableEff_u_udirect dtb_u_u569) dtb_u_u571) dtb_u_u572) dtb_u_u579) dtb_u_u584) in (let dtb_u_u589 = ((v_ifaceModsWithRaw dtb_u_u587) ((v_closureModsOfRoots dtb_u_u578) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u579))) in dtb_u_u589))))))

# 500 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u587 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u589 = ((v_ifaceModsWithRaw dtb_u_u587) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextRoots ctx))) in dtb_u_u589)))

# 508 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u593 : string) (dtb_u_u594 : string) (dtb_u_u600 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u601 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u601).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u603 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u604 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u603))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u605) -> ((((((v_contextIfaceModsEff dtb_u_u591) dtb_u_u592) dtb_u_u593) dtb_u_u594) dtb_u_u600) dtb_u_u601)
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u603 = B_dData_dList.C_List_Nil in dtb_u_u603)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u605) -> ((Obj.magic ((((((v_contextIfaceModsEff nFs) nClock) nEnv) nProcess) raw) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u606 : string) (dtb_u_u607 : string) (dtb_u_u608 : string) (dtb_u_u609 : string) (dtb_u_u615 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u623 = ((((((v_ifaceModsEff_u_udirect dtb_u_u606) dtb_u_u607) dtb_u_u608) dtb_u_u609) dtb_u_u615) dtb_u_u620) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff dtb_u_u606) dtb_u_u608) dtb_u_u615) dtb_u_u623)) dtb_u_u620))))))

# 527 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u623 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readStateListInEff nFs) nEnv) ctx) dtb_u_u623)) _u_ueffTok)))

# 830 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u624 : string) (dtb_u_u625 : string) (dtb_u_u626 : string) (dtb_u_u627 : string) (dtb_u_u633 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u638 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u641 = ((((((v_ifaceModsEff_u_udirect dtb_u_u624) dtb_u_u625) dtb_u_u626) dtb_u_u627) dtb_u_u633) dtb_u_u638) in (let dtb_u_u643 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u633) dtb_u_u641)) in dtb_u_u643))))))

# 830 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u641 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u643 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u641)) in dtb_u_u643)))

# 867 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u645 : string) (dtb_u_u646 : string) (dtb_u_u647 : string) (dtb_u_u652 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u653 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u658 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u661 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u645) dtb_u_u646) dtb_u_u652) dtb_u_u653) dtb_u_u658) in (if dtb_u_u661 then (let dtb_u_u669 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u645) dtb_u_u646) dtb_u_u652) dtb_u_u653) dtb_u_u658) in (let dtb_u_u671 = { B_dData_dPair.f_Pair_first = dtb_u_u653; B_dData_dPair.f_Pair_second = dtb_u_u669 } in dtb_u_u671)) else (let dtb_u_u674 = { B_dData_dPair.f_Pair_first = dtb_u_u653; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u674)))))))

# 867 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u661 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u661 then (let dtb_u_u669 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u671 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u669 } in dtb_u_u671)) else (let dtb_u_u674 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u674))))

# 898 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match (B_dData_dPair.v_secondOf dtb__108) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__109)
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (B_dData_dList.C_List__x58__x58_ (dtb__110, (v_readStates dtb__109)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 916 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((B_dData_dString.v_startsWith (dtb__111 ^ ".")) mc1) then true else ((v_fromDirty dtb__112) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 911 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (if ((v_fromDirty mc0) (dtb__113).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__114))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 923 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 932 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 885 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u699 : string) (dtb_u_u700 : string) (dtb_u_u701 : string) (dtb_u_u706 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u707 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u712 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u715 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u699) dtb_u_u700) dtb_u_u701) dtb_u_u706)) ((v_selfModsOf dtb_u_u706) dtb_u_u707)) dtb_u_u712) in (let dtb_u_u716 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u706) dtb_u_u707)) in (let dtb_u_u717 = (v_readStates dtb_u_u715) in (let dtb_u_u718 = ((B_dData_dList.v_filter (fun (dtb_u_u723 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u723) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u717))))) dtb_u_u716) in (let dtb_u_u719 = ((v_collectClean dtb_u_u718) dtb_u_u717) in (let dtb_u_u721 = (if ((B_dData_dList.v_length dtb_u_u719) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u719))) in dtb_u_u721))))))))))

# 885 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u715 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u716 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u717 = (v_readStates dtb_u_u715) in (let dtb_u_u718 = ((B_dData_dList.v_filter (fun (dtb_u_u723 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u723) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u717))))) dtb_u_u716) in (let dtb_u_u719 = ((v_collectClean dtb_u_u718) dtb_u_u717) in (let dtb_u_u721 = (if ((B_dData_dList.v_length dtb_u_u719) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u719))) in dtb_u_u721)))))))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u724 : string) (dtb_u_u725 : string) (dtb_u_u726 : string) (dtb_u_u727 : string) (dtb_u_u733 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u734 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u739 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u742 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u724) dtb_u_u726) dtb_u_u727) dtb_u_u733) (dtb_u_u734).f_SplitInputs_siClosure) dtb_u_u739) in (let dtb_u_u744 = (match dtb_u_u742 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u746) -> dtb_u_u746
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u744))))))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u742 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u744 = (match dtb_u_u742 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u746) -> dtb_u_u746
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u744)))

# 878 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u756 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u761 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u764 = ((((((v_ifaceModsEff_u_udirect dtb_u_u747) dtb_u_u748) dtb_u_u749) dtb_u_u750) dtb_u_u756) dtb_u_u761) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u747) dtb_u_u749) dtb_u_u750) dtb_u_u756) dtb_u_u764)) dtb_u_u761))))))

# 878 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u764 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u764)) _u_ueffTok)))

# 944 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u765 : string) (dtb_u_u766 : string) (dtb_u_u767 : string) (dtb_u_u768 : string) (dtb_u_u774 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u779 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u782 = ((((((v_ifaceModsEff_u_udirect dtb_u_u765) dtb_u_u766) dtb_u_u767) dtb_u_u768) dtb_u_u774) dtb_u_u779) in (let dtb_u_u790 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u765) dtb_u_u767) dtb_u_u768) dtb_u_u774)) ((v_selfModsOf dtb_u_u774) dtb_u_u782)) dtb_u_u779) in (let dtb_u_u791 = ((v_selfModsOf dtb_u_u774) dtb_u_u782) in (let dtb_u_u792 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u791) in (let dtb_u_u793 = (v_readStates dtb_u_u790) in (let dtb_u_u794 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u793) in (let dtb_u_u795 = ((B_dData_dList.v_filter (fun (dtb_u_u809 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u809) dtb_u_u794)))) dtb_u_u792) in (let dtb_u_u796 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u793) + 1)) B_dData_dList.C_List_Nil) dtb_u_u793) in (let dtb_u_u797 = ((B_dData_dList.v_filter (fun (dtb_u_u808 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u808) dtb_u_u795)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u808) dtb_u_u796)) else false))) dtb_u_u792) in (let dtb_u_u798 = ((B_dData_dList.v_filter (fun (dtb_u_u807 : string) -> ((B_dData_dList.v_memName dtb_u_u807) dtb_u_u796))) dtb_u_u792) in (let dtb_u_u799 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u774) in (let dtb_u_u800 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u804 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u804)); " hit"]))) dtb_u_u797)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u805 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u805)); " stale:no-iface"]))) dtb_u_u795)) ((B_dData_dList.v_map (fun (dtb_u_u806 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u806)); " stale:reexport-dirty"]))) dtb_u_u798))) in (let dtb_u_u802 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u800) in dtb_u_u802)))))))))))))))))

# 944 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u782 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u790 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u782)) _u_ueffTok) in (let dtb_u_u791 = ((v_selfModsOf ctx) dtb_u_u782) in (let dtb_u_u792 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u791) in (let dtb_u_u793 = (v_readStates dtb_u_u790) in (let dtb_u_u794 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u793) in (let dtb_u_u795 = ((B_dData_dList.v_filter (fun (dtb_u_u809 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u809) dtb_u_u794)))) dtb_u_u792) in (let dtb_u_u796 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u793) + 1)) B_dData_dList.C_List_Nil) dtb_u_u793) in (let dtb_u_u797 = ((B_dData_dList.v_filter (fun (dtb_u_u808 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u808) dtb_u_u795)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u808) dtb_u_u796)) else false))) dtb_u_u792) in (let dtb_u_u798 = ((B_dData_dList.v_filter (fun (dtb_u_u807 : string) -> ((B_dData_dList.v_memName dtb_u_u807) dtb_u_u796))) dtb_u_u792) in (let dtb_u_u799 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u800 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u804 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u804)); " hit"]))) dtb_u_u797)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u805 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u805)); " stale:no-iface"]))) dtb_u_u795)) ((B_dData_dList.v_map (fun (dtb_u_u806 : string) -> (String.concat "" ["explain "; dtb_u_u799; " "; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u806)); " stale:reexport-dirty"]))) dtb_u_u798))) in (let dtb_u_u802 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u800) in dtb_u_u802))))))))))))))

# 962 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 962 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 966 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 966 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 991 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u829 : string) (dtb_u_u830 : string) (dtb_u_u834 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u839 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u842 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u830) (dtb_u_u834).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u839) in (let dtb_u_u848 = Obj.obj ((((fun dtb_u_u852 dtb_u_u853 -> (Obj.repr ((fun (dtb_u_u854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u855 = Obj.obj (dtb_u_u853) in (dtb_u_u852 (dtb_u_u855 dtb_u_u854))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u829) dtb_u_u842))) in (let dtb_u_u856 = (dtb_u_u848 dtb_u_u839) in (let dtb_u_u862 = Obj.obj ((((fun dtb_u_u866 dtb_u_u867 -> (Obj.repr ((fun (dtb_u_u868 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u869 = Obj.obj (dtb_u_u867) in (dtb_u_u866 (dtb_u_u869 dtb_u_u868))))))) (fun (dtb_u_u870 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u870))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u829) dtb_u_u842))) in (let dtb_u_u871 = (dtb_u_u862 dtb_u_u839) in (let dtb_u_u873 = { B_dData_dPair.f_Pair_first = (dtb_u_u834).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u842; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u834).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u856; Driver_dIface.f_SourceInfo_siSize = dtb_u_u871 } } in dtb_u_u873))))))))))

# 991 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u842 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u848 = Obj.obj ((((fun dtb_u_u852 dtb_u_u853 -> (Obj.repr ((fun (dtb_u_u854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u855 = Obj.obj (dtb_u_u853) in (dtb_u_u852 (dtb_u_u855 dtb_u_u854))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u842))) in (let dtb_u_u856 = (dtb_u_u848 _u_ueffTok) in (let dtb_u_u862 = Obj.obj ((((fun dtb_u_u866 dtb_u_u867 -> (Obj.repr ((fun (dtb_u_u868 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u869 = Obj.obj (dtb_u_u867) in (dtb_u_u866 (dtb_u_u869 dtb_u_u868))))))) (fun (dtb_u_u870 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u870))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u842))) in (let dtb_u_u871 = (dtb_u_u862 _u_ueffTok) in (let dtb_u_u873 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u842; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u856; Driver_dIface.f_SourceInfo_siSize = dtb_u_u871 } } in dtb_u_u873)))))))

# 988 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 988 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1006 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> true
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u884 : string) (dtb_u_u885 : string) (dtb_u_u886 : string) (dtb_u_u887 : string) (dtb_u_u893 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u894 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u894) = "") then (let dtb_u_u896 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u897 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u896)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u894)) then (let dtb_u_u899 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u900 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u899)))) else (Obj.repr ((fun (dtb_u_u905 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u908 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u884) dtb_u_u885) dtb_u_u886) dtb_u_u887) dtb_u_u893) dtb_u_u894) dtb_u_u905) in (let dtb_u_u910 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u908)) in dtb_u_u910))))))))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u896 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u896) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u899 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u899) else (let dtb_u_u908 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u910 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u908)) in dtb_u_u910)))))

# 1013 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__137)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 640 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u919 : string) (dtb_u_u920 : string) (dtb_u_u924 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u925 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u926 : string) -> (Obj.repr ((fun (dtb_u_u931 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u934 = (((((v_probePairs_u_udirect dtb_u_u919) dtb_u_u920) dtb_u_u924) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u926)) dtb_u_u925)) dtb_u_u931) in (let dtb_u_u935 = ((B_dData_dList.v_map (fun (dtb_u_u940 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u940))))) dtb_u_u934) in (let dtb_u_u936 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u924) dtb_u_u926) dtb_u_u925)) in (let dtb_u_u938 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u936) dtb_u_u935) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u934))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u938))))))))

# 640 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u934 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u935 = ((B_dData_dList.v_map (fun (dtb_u_u940 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u940))))) dtb_u_u934) in (let dtb_u_u936 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u938 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u936) dtb_u_u935) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u934))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u938)))))

# 1022 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__140) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__141)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1033 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u945 : string) -> (Obj.repr ((fun (dtb_u_u952 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u955 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u945) "VUNA_IFACE_WRITE") dtb_u_u952) in (let dtb_u_u957 = (dtb_u_u955 <> "0") in dtb_u_u957))))))

# 1033 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u955 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u957 = (dtb_u_u955 <> "0") in dtb_u_u957)))

# 1132 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (if ((B_dData_dList.v_memName (dtb__144).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__145) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__144).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__145) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1149 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__146) in (let h2 = (Driver_dIface.v_hashOfIface dtb__146) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__146); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__147) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u970 : string) -> (Obj.repr ((fun (dtb_u_u977 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u980 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u970) "VUNA_IFACE_SELFTEST") dtb_u_u977) in (let dtb_u_u982 = (dtb_u_u980 = "1") in dtb_u_u982))))))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u980 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u982 = (dtb_u_u980 = "1") in dtb_u_u982)))

# 972 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u984 : string) (dtb_u_u987 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u992 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u995 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u984) dtb_u_u992) in (let dtb_u_u997 = (if dtb_u_u995 then ((Driver_dIface.v_hashOfIface dtb_u_u987) = (Driver_dIface.v_msIfaceHashOf dtb_u_u987)) else true) in dtb_u_u997))))))

# 972 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u995 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u997 = (if dtb_u_u995 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u997)))

# 1143 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u999 : string) (dtb_u_u1002 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1007 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1010 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u999) dtb_u_u1007) in (let dtb_u_u1012 = (if dtb_u_u1010 then (v_ifaceSelfCheckGo dtb_u_u1002) else true) in dtb_u_u1012))))))

# 1143 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1010 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1012 = (if dtb_u_u1010 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1012)))

# 1046 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1014 : string) (dtb_u_u1015 : string) (dtb_u_u1016 : string) (dtb_u_u1017 : string) (dtb_u_u1023 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1024 : Driver_dDt.t_CheckedPackage) (dtb_u_u1025 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1026 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1023) = "") then (let dtb_u_u1028 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1029 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1028)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1023)) then (let dtb_u_u1031 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1032 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1031)))) else (Obj.repr ((fun (dtb_u_u1037 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1040 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1014) dtb_u_u1016) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1023)) dtb_u_u1037) in (let dtb_u_u1041 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1049 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1015) dtb_u_u1037) in (let dtb_u_u1055 = Obj.obj ((match dtb_u_u1025 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1057) -> (let dtb_u_u1059 = dtb_u_u1057 in (Obj.repr ((fun (dtb_u_u1060 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1059))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) dtb_u_u1017) dtb_u_u1023)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1061 = (dtb_u_u1055 dtb_u_u1037) in (let dtb_u_u1069 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1015) dtb_u_u1037) in (let dtb_u_u1077 = (((((v_ownSourceInfos_u_udirect dtb_u_u1014) dtb_u_u1016) dtb_u_u1023) dtb_u_u1061) dtb_u_u1037) in (let dtb_u_u1085 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1015) dtb_u_u1037) in (let dtb_u_u1086 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1023) dtb_u_u1061)) in (let dtb_u_u1087 = ((v_selfModsOf dtb_u_u1023) dtb_u_u1061) in (let dtb_u_u1088 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1026) in (let dtb_u_u1089 = ((v_exportedOwnOf dtb_u_u1023) dtb_u_u1087) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1023)) dtb_u_u1077) dtb_u_u1086) (dtb_u_u1024).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1026) (dtb_u_u1024).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1024).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1024).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1023)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (let dtb_u_u1091 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1090))) else 0) in (let dtb_u_u1093 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> (let dtb_u_u1103 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1015) dtb_u_u1037) in (let dtb_u_u1104 = ((v_missingNamesOf dtb_u_u1089) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1095)) in (let dtb_u_u1105 = ((B_dData_dList.v_filter (fun (dtb_u_u1150 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1150)) dtb_u_u1088)))) dtb_u_u1095) in (if ((B_dData_dList.v_length dtb_u_u1104) > 0) then (let dtb_u_u1106 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1087)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1089)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1095)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1104)])) else 0) in (let dtb_u_u1108 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1108)) else (let dtb_u_u1117 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1016) dtb_u_u1105) dtb_u_u1037) in (if (B_dData_dBool.v_not dtb_u_u1117) then (let dtb_u_u1118 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1105)))) else 0) in (let dtb_u_u1120 = (Base_dDiag.C_Check_OkC (dtb_u_u1095)) in dtb_u_u1120)) else (let dtb_u_u1129 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1037) in (let dtb_u_u1137 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1014) dtb_u_u1016) dtb_u_u1023) dtb_u_u1087) dtb_u_u1105) dtb_u_u1037) in (let dtb_u_u1145 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1015) dtb_u_u1037) in (let dtb_u_u1146 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1137); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1095)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1087)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1069 - dtb_u_u1049) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1085 - dtb_u_u1069) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1103 - dtb_u_u1085) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1145 - dtb_u_u1103) / 1000)); "ms"])) else 0) in (let dtb_u_u1148 = (Base_dDiag.C_Check_OkC (dtb_u_u1095)) in dtb_u_u1148)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1046 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1028 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1028) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1031 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1031) else (let dtb_u_u1040 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1041 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1049 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1055 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1057) -> (let dtb_u_u1059 = dtb_u_u1057 in (Obj.repr ((fun (dtb_u_u1060 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1059))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1061 = (dtb_u_u1055 _u_ueffTok) in (let dtb_u_u1069 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1077 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1061) _u_ueffTok) in (let dtb_u_u1085 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1086 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1061)) in (let dtb_u_u1087 = ((v_selfModsOf ctx) dtb_u_u1061) in (let dtb_u_u1088 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1089 = ((v_exportedOwnOf ctx) dtb_u_u1087) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1077) dtb_u_u1086) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (let dtb_u_u1091 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1090))) else 0) in (let dtb_u_u1093 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> (let dtb_u_u1103 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1104 = ((v_missingNamesOf dtb_u_u1089) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1095)) in (let dtb_u_u1105 = ((B_dData_dList.v_filter (fun (dtb_u_u1150 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1150)) dtb_u_u1088)))) dtb_u_u1095) in (if ((B_dData_dList.v_length dtb_u_u1104) > 0) then (let dtb_u_u1106 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1087)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1089)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1095)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1104)])) else 0) in (let dtb_u_u1108 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1108)) else (let dtb_u_u1117 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1105) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1117) then (let dtb_u_u1118 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1105)))) else 0) in (let dtb_u_u1120 = (Base_dDiag.C_Check_OkC (dtb_u_u1095)) in dtb_u_u1120)) else (let dtb_u_u1129 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1137 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1087) dtb_u_u1105) _u_ueffTok) in (let dtb_u_u1145 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1146 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1137); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1095)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1087)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1069 - dtb_u_u1049) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1085 - dtb_u_u1069) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1103 - dtb_u_u1085) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1145 - dtb_u_u1103) / 1000)); "ms"])) else 0) in (let dtb_u_u1148 = (Base_dDiag.C_Check_OkC (dtb_u_u1095)) in dtb_u_u1148)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1040 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1151 : string) (dtb_u_u1152 : string) (dtb_u_u1153 : string) (dtb_u_u1154 : string) (dtb_u_u1160 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1161 : Driver_dDt.t_CheckedPackage) (dtb_u_u1162 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1163 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1171 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1153) dtb_u_u1168) in (if (B_dData_dBool.v_not dtb_u_u1171) then (let dtb_u_u1173 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1173) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1151) dtb_u_u1152) dtb_u_u1153) dtb_u_u1154) dtb_u_u1160) dtb_u_u1161) dtb_u_u1162) dtb_u_u1163)) dtb_u_u1168)))))))

# 1040 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1171 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1171) then (let dtb_u_u1173 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1173) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 215 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1175 : string) (dtb_u_u1176 : string) (dtb_u_u1177 : string) (dtb_u_u1178 : string) (dtb_u_u1184 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1185 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1186 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1187 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u1188 : string) -> (match dtb_u_u1187 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1189) -> (match dtb_u_u1189 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1190; B_dData_dPair.f_Pair_second = dtb_u_u1191 } -> (Obj.repr ((fun (dtb_u_u1196 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1199 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1175) dtb_u_u1176) dtb_u_u1177) dtb_u_u1178) dtb_u_u1184) dtb_u_u1191) dtb_u_u1185) dtb_u_u1186) dtb_u_u1196) in (match dtb_u_u1199 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1200) -> (let dtb_u_u1202 = (Base_dDiag.C_Check_ErrC (dtb_u_u1200)) in dtb_u_u1202)
  | Base_dDiag.C_Check_OkC (dtb_u_u1204) -> (let dtb_u_u1212 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1175) dtb_u_u1177) dtb_u_u1178) dtb_u_u1184) dtb_u_u1188) (Driver_dSplit.v_canonicalTopo dtb_u_u1190)) dtb_u_u1196) in (let dtb_u_u1214 = (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1216) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1216))
  | Base_dDiag.C_Check_OkC (dtb_u_u1217) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1217; B_dData_dPair.f_Pair_second = (dtb_u_u1191).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1214))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (let dtb_u_u1220 = (Base_dDiag.C_Check_ErrC (dtb_u_u1218)) in (Obj.repr ((fun (dtb_u_u1221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1220))))
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1189) -> (match dtb_u_u1189 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1190; B_dData_dPair.f_Pair_second = dtb_u_u1191 } -> (let dtb_u_u1199 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1191) mc1) mc2) _u_ueffTok) in (match dtb_u_u1199 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1200) -> (let dtb_u_u1202 = (Base_dDiag.C_Check_ErrC (dtb_u_u1200)) in dtb_u_u1202)
  | Base_dDiag.C_Check_OkC (dtb_u_u1204) -> (let dtb_u_u1212 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1190)) _u_ueffTok) in (let dtb_u_u1214 = (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1216) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1216))
  | Base_dDiag.C_Check_OkC (dtb_u_u1217) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1217; B_dData_dPair.f_Pair_second = (dtb_u_u1191).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1214))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (let dtb_u_u1220 = (Base_dDiag.C_Check_ErrC (dtb_u_u1218)) in dtb_u_u1220)
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1222 : string) (dtb_u_u1223 : string) (dtb_u_u1224 : string) (dtb_u_u1225 : string) (dtb_u_u1226 : string) (dtb_u_u1233 : t_SplitInputs) (dtb_u_u1234 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1235 : string) (dtb_u_u1236 : bool) (dtb_u_u1237 : string) -> (Obj.repr ((fun (dtb_u_u1242 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1245 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1222) dtb_u_u1224) dtb_u_u1225) dtb_u_u1226) dtb_u_u1234) dtb_u_u1233) dtb_u_u1242) in (let dtb_u_u1253 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1222) dtb_u_u1223) dtb_u_u1224) dtb_u_u1225) dtb_u_u1226) dtb_u_u1234) (dtb_u_u1233).f_SplitInputs_siDepIfaces) dtb_u_u1235) dtb_u_u1236) dtb_u_u1242) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1222) dtb_u_u1224) dtb_u_u1225) dtb_u_u1226) dtb_u_u1234) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1233).f_SplitInputs_siClosure))) dtb_u_u1245) dtb_u_u1253) dtb_u_u1237)) dtb_u_u1242)))))))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1245 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1253 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1245) dtb_u_u1253) outDir)) _u_ueffTok))))

# 200 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 200 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 244 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1270 : string) (dtb_u_u1271 : string) (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1281 : t_SplitInputs) (dtb_u_u1282 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1283 : string) (dtb_u_u1284 : bool) (dtb_u_u1285 : string) -> (Obj.repr ((fun (dtb_u_u1290 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1293 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1270) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1282) (dtb_u_u1281).f_SplitInputs_siDepIfaces) dtb_u_u1283) dtb_u_u1284) dtb_u_u1290) in (let dtb_u_u1301 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1270) dtb_u_u1271) dtb_u_u1273) dtb_u_u1274) dtb_u_u1282) dtb_u_u1283) dtb_u_u1284) dtb_u_u1290) in (let dtb_u_u1302 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1283)) else 0) in (let dtb_u_u1308 = Obj.obj ((let dtb_u_u1311 = ((((v_auditCompare "compile") dtb_u_u1283) (v_splitSignatureOf dtb_u_u1293)) (v_splitSignatureOf dtb_u_u1301)) in (Obj.repr ((fun (dtb_u_u1312 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1311))))) in (let dtb_u_u1313 = (dtb_u_u1308 dtb_u_u1290) in (match dtb_u_u1313 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1314) -> (let dtb_u_u1316 = (Base_dDiag.C_Check_ErrC (dtb_u_u1314)) in dtb_u_u1316)
  | Base_dDiag.C_Check_OkC (dtb_u_u1318) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1270) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1282) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1281).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1293) dtb_u_u1285)) dtb_u_u1290)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 244 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1293 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1301 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1302 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1308 = Obj.obj ((let dtb_u_u1311 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1293)) (v_splitSignatureOf dtb_u_u1301)) in (Obj.repr ((fun (dtb_u_u1312 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1311))))) in (let dtb_u_u1313 = (dtb_u_u1308 _u_ueffTok) in (match dtb_u_u1313 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1314) -> (let dtb_u_u1316 = (Base_dDiag.C_Check_ErrC (dtb_u_u1314)) in dtb_u_u1316)
  | Base_dDiag.C_Check_OkC (dtb_u_u1318) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1293) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 169 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1319 : string) (dtb_u_u1320 : string) (dtb_u_u1321 : string) (dtb_u_u1322 : string) (dtb_u_u1323 : string) (dtb_u_u1330 : t_SplitInputs) (dtb_u_u1331 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1332 : string) (dtb_u_u1333 : bool) (dtb_u_u1334 : string) -> (Obj.repr ((fun (dtb_u_u1339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1342 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1322) dtb_u_u1339) in (if dtb_u_u1342 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1319) dtb_u_u1320) dtb_u_u1321) dtb_u_u1322) dtb_u_u1323) dtb_u_u1330) dtb_u_u1331) dtb_u_u1332) dtb_u_u1333) dtb_u_u1334)) dtb_u_u1339) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1319) dtb_u_u1320) dtb_u_u1321) dtb_u_u1322) dtb_u_u1323) dtb_u_u1330) dtb_u_u1331) dtb_u_u1332) dtb_u_u1333) dtb_u_u1334)) dtb_u_u1339)))))))

# 169 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1342 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1342 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1181 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1346 : string) (dtb_u_u1352 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1353 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1354 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1355 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1361 = Obj.obj (dtb_u_u1355) in (let dtb_u_u1363 = (dtb_u_u1361 dtb_u_u1360) in (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (let dtb_u_u1366 = (Base_dDiag.C_Check_ErrC (dtb_u_u1364)) in dtb_u_u1366)
  | Base_dDiag.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1376 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1346) dtb_u_u1352) (B_dData_dPair.v_secondOf dtb_u_u1368)) dtb_u_u1353) dtb_u_u1354) dtb_u_u1360) in (match dtb_u_u1376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (let dtb_u_u1379 = (Base_dDiag.C_Check_ErrC (dtb_u_u1377)) in dtb_u_u1379)
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (let dtb_u_u1383 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1368); B_dData_dPair.f_Pair_second = dtb_u_u1381 })) in dtb_u_u1383)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1181 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1361 = Obj.obj (checked) in (let dtb_u_u1363 = (dtb_u_u1361 _u_ueffTok) in (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (let dtb_u_u1366 = (Base_dDiag.C_Check_ErrC (dtb_u_u1364)) in dtb_u_u1366)
  | Base_dDiag.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1376 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u1368)) pre) clean) _u_ueffTok) in (match dtb_u_u1376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (let dtb_u_u1379 = (Base_dDiag.C_Check_ErrC (dtb_u_u1377)) in dtb_u_u1379)
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (let dtb_u_u1383 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1368); B_dData_dPair.f_Pair_second = dtb_u_u1381 })) in dtb_u_u1383)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1175 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1175 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1397 : string) (dtb_u_u1398 : string) (dtb_u_u1399 : string) (dtb_u_u1400 : string) (dtb_u_u1406 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1407 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1408 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1409 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1414 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1417 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1397) dtb_u_u1398) dtb_u_u1399) dtb_u_u1400) dtb_u_u1406) dtb_u_u1407) dtb_u_u1414) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1397) dtb_u_u1398) dtb_u_u1399) dtb_u_u1400) dtb_u_u1407) dtb_u_u1417) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1397) dtb_u_u1399) dtb_u_u1400) dtb_u_u1407) dtb_u_u1408))) dtb_u_u1414)))))))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1409 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1417 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1417) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1195 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1418 : string) (dtb_u_u1419 : string) (dtb_u_u1420 : string) (dtb_u_u1425 : bool) (dtb_u_u1426 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1427 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1425 then (let dtb_u_u1429 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1430 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1429)))) else (Obj.repr ((fun (dtb_u_u1435 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1438 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1418) dtb_u_u1419) dtb_u_u1420) dtb_u_u1426) dtb_u_u1427) dtb_u_u1435) in (let dtb_u_u1440 = (match dtb_u_u1438 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1442) -> dtb_u_u1442
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1440)))))))

# 1195 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1429 = B_dData_dList.C_List_Nil in dtb_u_u1429) else (let dtb_u_u1438 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1440 = (match dtb_u_u1438 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1442) -> dtb_u_u1442
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1440))))

# 81 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1445 : string) (dtb_u_u1446 : string) (dtb_u_u1452 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1453 : int) (dtb_u_u1454 : bool) (dtb_u_u1455 : bool) (dtb_u_u1456 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1457 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1454) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1456)) in (Obj.repr ((fun (dtb_u_u1462 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1465 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1443) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1456)) dtb_u_u1462) in (if dtb_u_u1465 then (let dtb_u_u1473 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) dtb_u_u1452) dtb_u_u1453) dtb_u_u1455) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1456)))) dtb_u_u1462) in (let dtb_u_u1474 = dtb_u_u1473 in (match dtb_u_u1474 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> (match dtb_u_u1475 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1476; B_dData_dPair.f_Pair_second = dtb_u_u1477 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1456) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1479 = (Base_dDiag.C_Check_OkC (dtb_u_u1476)) in dtb_u_u1479)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1481) -> (let dtb_u_u1489 = ((v_elabFullRequested_u_udirect dtb_u_u1445) dtb_u_u1462) in (let dtb_u_u1490 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1481) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1477)) in (if (if (B_dData_dBool.v_not dtb_u_u1489) then dtb_u_u1490 else false) then (let dtb_u_u1491 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1481)))) else 0) in (let dtb_u_u1493 = (Base_dDiag.C_Check_OkC (dtb_u_u1476)) in dtb_u_u1493)) else (let dtb_u_u1502 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) dtb_u_u1452) dtb_u_u1453) dtb_u_u1455) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1481))) dtb_u_u1462) in (let dtb_u_u1503 = dtb_u_u1502 in (match dtb_u_u1503 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1504) -> (match dtb_u_u1504 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1505; B_dData_dPair.f_Pair_second = dtb_u_u1506 } -> (let dtb_u_u1508 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1476) dtb_u_u1505))) in dtb_u_u1508)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1510) -> (let dtb_u_u1512 = (Base_dDiag.C_Check_ErrC (dtb_u_u1510)) in dtb_u_u1512)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiag.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1456) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1519 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1456) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1456)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1456)) in dtb_u_u1519)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1521) -> (let dtb_u_u1529 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) dtb_u_u1452) dtb_u_u1453) dtb_u_u1455) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1521))) dtb_u_u1462) in (let dtb_u_u1530 = dtb_u_u1529 in (match dtb_u_u1530 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1531) -> (match dtb_u_u1531 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1532; B_dData_dPair.f_Pair_second = dtb_u_u1533 } -> (let dtb_u_u1535 = (Base_dDiag.C_Check_OkC (dtb_u_u1532)) in dtb_u_u1535)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1537) -> (let dtb_u_u1539 = (Base_dDiag.C_Check_ErrC (dtb_u_u1537)) in dtb_u_u1539)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 547 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1541 : string) (dtb_u_u1542 : string) (dtb_u_u1543 : string) (dtb_u_u1544 : string) (dtb_u_u1550 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1551 : int) (dtb_u_u1552 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1553 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1552).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1555 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1556 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1555))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1557) -> (Obj.repr ((fun (dtb_u_u1562 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1565 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1550) dtb_u_u1551) dtb_u_u1552) dtb_u_u1553) dtb_u_u1562) in (match dtb_u_u1565 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1566 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1568 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1568))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1570) -> (let dtb_u_u1572 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1570))) in dtb_u_u1572)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 611 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1576 : string) (dtb_u_u1577 : string) (dtb_u_u1583 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1584 : int) (dtb_u_u1585 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1586 : string) -> (if (dtb_u_u1584 <= 0) then (let dtb_u_u1588 = false in (Obj.repr ((fun (dtb_u_u1589 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1588)))) else (match ((v_findDepPackage dtb_u_u1586) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1585)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1591 = false in (Obj.repr ((fun (dtb_u_u1592 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1591))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1593) -> (let dtb_u_u1594 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1586)) else 0) in (Obj.repr ((fun (dtb_u_u1599 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1602 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1599) in (let dtb_u_u1610 = ((((((((((v_checkPackageAt_u_udirect dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1577) dtb_u_u1583) (dtb_u_u1584 - 1)) false) false) dtb_u_u1593) dtb_u_u1599) in (let dtb_u_u1612 = (match dtb_u_u1610 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1614) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1615) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1612)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1618 : string) (dtb_u_u1619 : string) (dtb_u_u1625 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1626 : int) (dtb_u_u1627 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1628 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1629 : string) -> (Obj.repr ((fun (dtb_u_u1634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1637 = ((((((v_probeRequired_u_udirect dtb_u_u1616) dtb_u_u1618) dtb_u_u1627) dtb_u_u1628) dtb_u_u1629) dtb_u_u1634) in (match dtb_u_u1637 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1638) -> (let dtb_u_u1640 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1638)) in dtb_u_u1640)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1649 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1619) dtb_u_u1625) dtb_u_u1626) dtb_u_u1627) dtb_u_u1629) dtb_u_u1634) in (if dtb_u_u1649 then ((Obj.magic (((((v_probeRequired dtb_u_u1616) dtb_u_u1618) dtb_u_u1627) dtb_u_u1628) dtb_u_u1629)) dtb_u_u1634) else (let dtb_u_u1651 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1651)))
  | _ -> failwith "DT: impossible branch"
))))))
# 649 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1653 : string) (dtb_u_u1654 : string) (dtb_u_u1655 : string) (dtb_u_u1656 : string) (dtb_u_u1662 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1663 : int) (dtb_u_u1664 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1665 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1666 : string B_dData_dList.t_List) (dtb_u_u1667 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u1666 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1668, dtb_u_u1669) -> (Obj.repr ((fun (dtb_u_u1674 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1677 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1653) dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1668) dtb_u_u1674) in (match dtb_u_u1677 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1679 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1679)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1681) -> ((Obj.magic ((((((((((v_goPkgsAt dtb_u_u1653) dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1669) ((B_dData_dList.v_append dtb_u_u1667) dtb_u_u1681))) dtb_u_u1674)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1667) then (let dtb_u_u1682 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1684 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1685 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1684))))) else (let dtb_u_u1687 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1667)) in (Obj.repr ((fun (dtb_u_u1688 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1687)))))
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 703 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1702 : string) (dtb_u_u1703 : string) (dtb_u_u1704 : string) (dtb_u_u1705 : string) (dtb_u_u1711 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1712 : int) (dtb_u_u1713 : bool) (dtb_u_u1714 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1715 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1723 = ((v_elabFullRequested_u_udirect dtb_u_u1704) dtb_u_u1720) in (if dtb_u_u1723 then ((Obj.magic (((((((v_fullCheckTarget dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1711) dtb_u_u1714) dtb_u_u1715)) dtb_u_u1720) else (let dtb_u_u1731 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1711) dtb_u_u1714) dtb_u_u1720) in (let dtb_u_u1739 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1704) dtb_u_u1720) in (if dtb_u_u1739 then ((Obj.magic ((((((((((v_auditCheckAt dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1711) dtb_u_u1712) dtb_u_u1713) dtb_u_u1714) dtb_u_u1731) dtb_u_u1715)) dtb_u_u1720) else (let dtb_u_u1747 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1711) dtb_u_u1712) dtb_u_u1713) dtb_u_u1714) dtb_u_u1731) dtb_u_u1715) dtb_u_u1720) in (let dtb_u_u1755 = (((((((v_cleanForWrite_u_udirect dtb_u_u1702) dtb_u_u1704) dtb_u_u1705) dtb_u_u1713) dtb_u_u1714) dtb_u_u1731) dtb_u_u1720) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1714) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1731))) dtb_u_u1755) (let dtb_u_u1757 = dtb_u_u1747 in (Obj.repr ((fun (dtb_u_u1758 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1757)))))) dtb_u_u1720))))))))))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1759 : string) (dtb_u_u1760 : string) (dtb_u_u1761 : string) (dtb_u_u1762 : string) (dtb_u_u1768 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1769 : int) (dtb_u_u1770 : bool) (dtb_u_u1771 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1772 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1773 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1778 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1781 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1759) dtb_u_u1760) dtb_u_u1761) dtb_u_u1762) dtb_u_u1768) dtb_u_u1769) dtb_u_u1771) dtb_u_u1772) dtb_u_u1778) in (match dtb_u_u1781 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1782 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1759) dtb_u_u1761) dtb_u_u1762) dtb_u_u1771) dtb_u_u1773)) dtb_u_u1778))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1783) -> (let dtb_u_u1791 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1759) dtb_u_u1761) dtb_u_u1762) dtb_u_u1771) dtb_u_u1772) dtb_u_u1778) in (match dtb_u_u1791 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1792) -> (let dtb_u_u1793 = (if dtb_u_u1770 then B_dData_dList.C_List_Nil else dtb_u_u1792) in (let dtb_u_u1794 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1771)))) else 0) in (let dtb_u_u1795 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1793)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1759) dtb_u_u1761) dtb_u_u1762) dtb_u_u1771) dtb_u_u1773) dtb_u_u1783) dtb_u_u1793)) dtb_u_u1778))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1796 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1771)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1759) dtb_u_u1761) dtb_u_u1762) dtb_u_u1771) dtb_u_u1773) dtb_u_u1783)) dtb_u_u1778))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 765 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1797 : string) (dtb_u_u1798 : string) (dtb_u_u1799 : string) (dtb_u_u1800 : string) (dtb_u_u1806 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1807 : int) (dtb_u_u1808 : bool) (dtb_u_u1809 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1810 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1811 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1812 = (Driver_dDt.v_targetSubject dtb_u_u1811) in (let dtb_u_u1813 = (Driver_dDt.v_targetSubjectKind dtb_u_u1811) in (let dtb_u_u1814 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1813; " entry="; dtb_u_u1812])) else 0) in (Obj.repr ((fun (dtb_u_u1819 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1822 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) dtb_u_u1806) dtb_u_u1807) dtb_u_u1808) dtb_u_u1809) dtb_u_u1810) dtb_u_u1811) dtb_u_u1819) in (let dtb_u_u1830 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1797) dtb_u_u1799) dtb_u_u1800) dtb_u_u1809) dtb_u_u1811) dtb_u_u1819) in (let dtb_u_u1836 = Obj.obj ((let dtb_u_u1839 = ((((v_auditCompare dtb_u_u1813) dtb_u_u1812) (v_checkSignatureOf dtb_u_u1822)) (v_checkSignatureOf dtb_u_u1830)) in (Obj.repr ((fun (dtb_u_u1840 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1839))))) in (let dtb_u_u1841 = (dtb_u_u1836 dtb_u_u1819) in (match dtb_u_u1841 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1842) -> (let dtb_u_u1844 = (Base_dDiag.C_Check_ErrC (dtb_u_u1842)) in dtb_u_u1844)
  | Base_dDiag.C_Check_OkC (dtb_u_u1846) -> (let dtb_u_u1854 = (((((((v_cleanForWrite_u_udirect dtb_u_u1797) dtb_u_u1799) dtb_u_u1800) dtb_u_u1808) dtb_u_u1809) dtb_u_u1810) dtb_u_u1819) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) dtb_u_u1809) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1810))) dtb_u_u1854) (let dtb_u_u1856 = dtb_u_u1822 in (Obj.repr ((fun (dtb_u_u1857 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1856)))))) dtb_u_u1819))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 81 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1457 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1465 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1465 then (let dtb_u_u1473 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) _u_ueffTok) in (let dtb_u_u1474 = dtb_u_u1473 in (match dtb_u_u1474 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> (match dtb_u_u1475 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1476; B_dData_dPair.f_Pair_second = dtb_u_u1477 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1479 = (Base_dDiag.C_Check_OkC (dtb_u_u1476)) in dtb_u_u1479)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1481) -> (let dtb_u_u1489 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1490 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1481) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1477)) in (if (if (B_dData_dBool.v_not dtb_u_u1489) then dtb_u_u1490 else false) then (let dtb_u_u1491 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1481)))) else 0) in (let dtb_u_u1493 = (Base_dDiag.C_Check_OkC (dtb_u_u1476)) in dtb_u_u1493)) else (let dtb_u_u1502 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1481))) _u_ueffTok) in (let dtb_u_u1503 = dtb_u_u1502 in (match dtb_u_u1503 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1504) -> (match dtb_u_u1504 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1505; B_dData_dPair.f_Pair_second = dtb_u_u1506 } -> (let dtb_u_u1508 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1476) dtb_u_u1505))) in dtb_u_u1508)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1510) -> (let dtb_u_u1512 = (Base_dDiag.C_Check_ErrC (dtb_u_u1510)) in dtb_u_u1512)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiag.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1519 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1519)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1521) -> (let dtb_u_u1529 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1457) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1521))) _u_ueffTok) in (let dtb_u_u1530 = dtb_u_u1529 in (match dtb_u_u1530 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1531) -> (match dtb_u_u1531 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1532; B_dData_dPair.f_Pair_second = dtb_u_u1533 } -> (let dtb_u_u1535 = (Base_dDiag.C_Check_OkC (dtb_u_u1532)) in dtb_u_u1535)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1537) -> (let dtb_u_u1539 = (Base_dDiag.C_Check_ErrC (dtb_u_u1537)) in dtb_u_u1539)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 547 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1555 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1555)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1557) -> (let dtb_u_u1565 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1565 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1566 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1568 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1568))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1570) -> (let dtb_u_u1572 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1570))) in dtb_u_u1572)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 611 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1588 = false in dtb_u_u1588) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1591 = false in dtb_u_u1591)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1593) -> (let dtb_u_u1594 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1602 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1610 = ((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) raw) (fuel - 1)) false) false) dtb_u_u1593) _u_ueffTok) in (let dtb_u_u1612 = (match dtb_u_u1610 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1614) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1615) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1612))))
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1637 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1637 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1638) -> (let dtb_u_u1640 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1638)) in dtb_u_u1640)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1649 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1649 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1651 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1651)))
  | _ -> failwith "DT: impossible branch"
)))
# 649 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1668, dtb_u_u1669) -> (let dtb_u_u1677 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1668) _u_ueffTok) in (match dtb_u_u1677 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1679 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1679)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1681) -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1669) ((B_dData_dList.v_append mc5) dtb_u_u1681))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1682 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1684 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1684)) else (let dtb_u_u1687 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1687))
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 703 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1723 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1723 then ((Obj.magic (((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) raw) ctx) target)) _u_ueffTok) else (let dtb_u_u1731 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1739 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1739 then ((Obj.magic ((((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1731) target)) _u_ueffTok) else (let dtb_u_u1747 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1731) target) _u_ueffTok) in (let dtb_u_u1755 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1731) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1731))) dtb_u_u1755) (let dtb_u_u1757 = dtb_u_u1747 in (Obj.repr ((fun (dtb_u_u1758 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1757)))))) _u_ueffTok)))))))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1781 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1781 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1782 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1783) -> (let dtb_u_u1791 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1791 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1792) -> (let dtb_u_u1793 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1792) in (let dtb_u_u1794 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1795 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1793)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1783) dtb_u_u1793)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1796 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1783)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 765 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1812 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1813 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1814 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1813; " entry="; dtb_u_u1812])) else 0) in (let dtb_u_u1822 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1830 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1836 = Obj.obj ((let dtb_u_u1839 = ((((v_auditCompare dtb_u_u1813) dtb_u_u1812) (v_checkSignatureOf dtb_u_u1822)) (v_checkSignatureOf dtb_u_u1830)) in (Obj.repr ((fun (dtb_u_u1840 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1839))))) in (let dtb_u_u1841 = (dtb_u_u1836 _u_ueffTok) in (match dtb_u_u1841 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1842) -> (let dtb_u_u1844 = (Base_dDiag.C_Check_ErrC (dtb_u_u1842)) in dtb_u_u1844)
  | Base_dDiag.C_Check_OkC (dtb_u_u1846) -> (let dtb_u_u1854 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1854) (let dtb_u_u1856 = dtb_u_u1822 in (Obj.repr ((fun (dtb_u_u1857 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1856)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u1858 : string) (dtb_u_u1859 : string) (dtb_u_u1860 : string) (dtb_u_u1861 : string) (dtb_u_u1867 : bool) (dtb_u_u1868 : bool) (dtb_u_u1869 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1870 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1867) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1869)) in (Obj.repr ((fun (dtb_u_u1875 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1878 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1858) dtb_u_u1859) dtb_u_u1860) dtb_u_u1861) dtb_u_u1870) dtb_u_u1875) in ((Obj.magic (((((((((v_checkPackageAt dtb_u_u1858) dtb_u_u1859) dtb_u_u1860) dtb_u_u1861) dtb_u_u1878) 64) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869)) dtb_u_u1875)))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1870 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1878 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u1870) _u_ueffTok) in ((Obj.magic (((((((((v_checkPackageAt nFs) nClock) nEnv) nProcess) dtb_u_u1878) 64) release) wantWarnings) pkg)) _u_ueffTok))))

# 541 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1888 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1889 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1894 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1897 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1888) dtb_u_u1894) in ((Obj.magic ((((((((v_depIfacesOfWithAt dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1897) 64) dtb_u_u1888) dtb_u_u1889)) dtb_u_u1894))))))

# 541 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1897 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) dtb_u_u1897) 64) ctx) mods)) _u_ueffTok)))

# 1213 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1901 : string) (dtb_u_u1907 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1912 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1915 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1907) dtb_u_u1912) in (let dtb_u_u1923 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1907) dtb_u_u1915) dtb_u_u1912) in (let dtb_u_u1925 = { f_SplitInputs_siClosure = dtb_u_u1915; f_SplitInputs_siDepIfaces = dtb_u_u1923 } in dtb_u_u1925)))))))

# 1213 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1915 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1923 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1915) _u_ueffTok) in (let dtb_u_u1925 = { f_SplitInputs_siClosure = dtb_u_u1915; f_SplitInputs_siDepIfaces = dtb_u_u1923 } in dtb_u_u1925))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u1927 : string) (dtb_u_u1928 : string) (dtb_u_u1929 : string) (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1938 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1939 : string) (dtb_u_u1940 : bool) (dtb_u_u1941 : string) -> (Obj.repr ((fun (dtb_u_u1946 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1949 = ((((((v_splitInputsOf_u_udirect dtb_u_u1927) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) dtb_u_u1938) dtb_u_u1946) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) dtb_u_u1949) dtb_u_u1938) dtb_u_u1939) dtb_u_u1940) dtb_u_u1941)) dtb_u_u1946))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1949 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1949) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1209 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__301; f_SplitInputs_siDepIfaces = dtb__302 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__303; f_SplitInputs_siDepIfaces = dtb__304 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))
