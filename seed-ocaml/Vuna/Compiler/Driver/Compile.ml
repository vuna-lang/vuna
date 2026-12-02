open Vuna_runtime
type t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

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
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 300 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 300 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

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
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> dtb__38
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 398 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 410 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> dtb__39
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 417 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 424 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 429 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) (mods0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let hasPrelude = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let preludeByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendPrelude preludeByPkg) hasPrelude)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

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
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 576 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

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
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u366, dtb_u_u367) -> (Obj.repr ((fun (dtb_u_u372 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u375 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u359) dtb_u_u360) dtb_u_u364) dtb_u_u366) dtb_u_u372) in (let dtb_u_u383 = (((((v_probePairs_u_udirect dtb_u_u359) dtb_u_u360) dtb_u_u364) dtb_u_u367) dtb_u_u372) in (match dtb_u_u375 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u391 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u372) in (let dtb_u_u393 = dtb_u_u383 in dtb_u_u393))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u395) -> (let dtb_u_u403 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u372) in (let dtb_u_u405 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u366; B_dData_dPair.f_Pair_second = dtb_u_u395 }, dtb_u_u383)) in dtb_u_u405))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u408 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u409 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u408))))
  | _ -> failwith "DT: impossible branch"
))
# 588 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u366, dtb_u_u367) -> (let dtb_u_u375 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u366) _u_ueffTok) in (let dtb_u_u383 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u367) _u_ueffTok) in (match dtb_u_u375 with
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
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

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

# 796 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u438 : string) -> (Obj.repr ((fun (dtb_u_u445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u448 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u438) "VUNA_IFACE_AUDIT") dtb_u_u445) in (let dtb_u_u450 = (dtb_u_u448 = "1") in dtb_u_u450))))))

# 796 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u448 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u450 = (dtb_u_u448 = "1") in dtb_u_u450)))

# 806 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__77) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__77))
  | Base_dDiag.C_Check_OkC (dtb__78) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__79) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__79))
  | Base_dDiag.C_Check_OkC (dtb__80) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__80)))
  | _ -> failwith "DT: impossible branch"
))

# 816 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__82) B_dData_dList.C_List_Nil) then dtb__81 else (String.concat "" [dtb__81; "\n"; (v_joinLines dtb__82)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u465 : string) (dtb_u_u466 : string) (dtb_u_u467 : string) (dtb_u_u472 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u473 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u472).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u478 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u481 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u465) dtb_u_u466) dtb_u_u467) dtb_u_u472) dtb_u_u478) in (let dtb_u_u489 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u465) dtb_u_u466) dtb_u_u478) in (let dtb_u_u491 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u473); "|"; dtb_u_u489; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u481))])) in dtb_u_u491))))))))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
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
let v_ifacesForContextEff = (fun (dtb_u_u606 : string) (dtb_u_u607 : string) (dtb_u_u608 : string) (dtb_u_u609 : string) (dtb_u_u615 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u623 = ((((((v_ifaceModsEff_u_udirect dtb_u_u606) dtb_u_u607) dtb_u_u608) dtb_u_u609) dtb_u_u615) dtb_u_u620) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff dtb_u_u606) dtb_u_u608) dtb_u_u615) dtb_u_u623)) dtb_u_u620))))))

# 527 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u623 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u623)) _u_ueffTok)))

# 832 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u624 : string) (dtb_u_u625 : string) (dtb_u_u626 : string) (dtb_u_u627 : string) (dtb_u_u633 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u638 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u641 = ((((((v_ifaceModsEff_u_udirect dtb_u_u624) dtb_u_u625) dtb_u_u626) dtb_u_u627) dtb_u_u633) dtb_u_u638) in (let dtb_u_u643 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u633) dtb_u_u641)) in dtb_u_u643))))))

# 832 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u641 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u643 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u641)) in dtb_u_u643)))

# 869 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u645 : string) (dtb_u_u646 : string) (dtb_u_u647 : string) (dtb_u_u652 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u653 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u658 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u661 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u645) dtb_u_u646) dtb_u_u652) dtb_u_u653) dtb_u_u658) in (let dtb_u_u663 = { B_dData_dPair.f_Pair_first = dtb_u_u653; B_dData_dPair.f_Pair_second = dtb_u_u661 } in dtb_u_u663))))))

# 869 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u661 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u663 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u661 } in dtb_u_u663)))

# 895 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match (B_dData_dPair.v_secondOf dtb__106) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__107)
  | B_dData_dMaybe.C_Maybe_Just (dtb__108) -> (B_dData_dList.C_List__x58__x58_ (dtb__108, (v_readIfaces dtb__107)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 913 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((B_dData_dString.v_startsWith (dtb__109 ^ ".")) mc1) then true else ((v_fromDirty dtb__110) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((v_fromDirty mc0) (dtb__111).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__112))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 905 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 920 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 929 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 882 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u688 : string) (dtb_u_u689 : string) (dtb_u_u690 : string) (dtb_u_u695 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u696 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u701 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u704 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u688) dtb_u_u689) dtb_u_u690) dtb_u_u695)) ((v_selfModsOf dtb_u_u695) dtb_u_u696)) dtb_u_u701) in (let dtb_u_u705 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u695) dtb_u_u696)) in (let dtb_u_u706 = (v_readIfaces dtb_u_u704) in (let dtb_u_u707 = ((B_dData_dList.v_filter (fun (dtb_u_u712 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u712) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u706))))) dtb_u_u705) in (let dtb_u_u708 = ((v_collectClean dtb_u_u707) dtb_u_u706) in (let dtb_u_u710 = (if ((B_dData_dList.v_length dtb_u_u708) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u708))) in dtb_u_u710))))))))))

# 882 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u704 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u705 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u706 = (v_readIfaces dtb_u_u704) in (let dtb_u_u707 = ((B_dData_dList.v_filter (fun (dtb_u_u712 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u712) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u706))))) dtb_u_u705) in (let dtb_u_u708 = ((v_collectClean dtb_u_u707) dtb_u_u706) in (let dtb_u_u710 = (if ((B_dData_dList.v_length dtb_u_u708) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u708))) in dtb_u_u710)))))))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u713 : string) (dtb_u_u714 : string) (dtb_u_u715 : string) (dtb_u_u716 : string) (dtb_u_u722 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u723 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u728 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u731 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u713) dtb_u_u715) dtb_u_u716) dtb_u_u722) (dtb_u_u723).f_SplitInputs_siClosure) dtb_u_u728) in (let dtb_u_u733 = (match dtb_u_u731 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u735) -> dtb_u_u735
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u733))))))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u731 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u733 = (match dtb_u_u731 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u735) -> dtb_u_u735
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u733)))

# 875 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u736 : string) (dtb_u_u737 : string) (dtb_u_u738 : string) (dtb_u_u739 : string) (dtb_u_u745 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u750 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u753 = ((((((v_ifaceModsEff_u_udirect dtb_u_u736) dtb_u_u737) dtb_u_u738) dtb_u_u739) dtb_u_u745) dtb_u_u750) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u736) dtb_u_u738) dtb_u_u739) dtb_u_u745) dtb_u_u753)) dtb_u_u750))))))

# 875 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u753 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u753)) _u_ueffTok)))

# 941 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u754 : string) (dtb_u_u755 : string) (dtb_u_u756 : string) (dtb_u_u757 : string) (dtb_u_u763 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u768 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u771 = ((((((v_ifaceModsEff_u_udirect dtb_u_u754) dtb_u_u755) dtb_u_u756) dtb_u_u757) dtb_u_u763) dtb_u_u768) in (let dtb_u_u779 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u754) dtb_u_u756) dtb_u_u757) dtb_u_u763)) ((v_selfModsOf dtb_u_u763) dtb_u_u771)) dtb_u_u768) in (let dtb_u_u780 = ((v_selfModsOf dtb_u_u763) dtb_u_u771) in (let dtb_u_u781 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u780) in (let dtb_u_u782 = (v_readIfaces dtb_u_u779) in (let dtb_u_u783 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u782) in (let dtb_u_u784 = ((B_dData_dList.v_filter (fun (dtb_u_u798 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u798) dtb_u_u783)))) dtb_u_u781) in (let dtb_u_u785 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u782) + 1)) B_dData_dList.C_List_Nil) dtb_u_u782) in (let dtb_u_u786 = ((B_dData_dList.v_filter (fun (dtb_u_u797 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u797) dtb_u_u784)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u797) dtb_u_u785)) else false))) dtb_u_u781) in (let dtb_u_u787 = ((B_dData_dList.v_filter (fun (dtb_u_u796 : string) -> ((B_dData_dList.v_memName dtb_u_u796) dtb_u_u785))) dtb_u_u781) in (let dtb_u_u788 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u763) in (let dtb_u_u789 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u793 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u793)); " hit"]))) dtb_u_u786)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u794 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u794)); " stale:no-iface"]))) dtb_u_u784)) ((B_dData_dList.v_map (fun (dtb_u_u795 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u795)); " stale:reexport-dirty"]))) dtb_u_u787))) in (let dtb_u_u791 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u789) in dtb_u_u791)))))))))))))))))

# 941 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u771 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u779 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u771)) _u_ueffTok) in (let dtb_u_u780 = ((v_selfModsOf ctx) dtb_u_u771) in (let dtb_u_u781 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u780) in (let dtb_u_u782 = (v_readIfaces dtb_u_u779) in (let dtb_u_u783 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u782) in (let dtb_u_u784 = ((B_dData_dList.v_filter (fun (dtb_u_u798 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u798) dtb_u_u783)))) dtb_u_u781) in (let dtb_u_u785 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u782) + 1)) B_dData_dList.C_List_Nil) dtb_u_u782) in (let dtb_u_u786 = ((B_dData_dList.v_filter (fun (dtb_u_u797 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u797) dtb_u_u784)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u797) dtb_u_u785)) else false))) dtb_u_u781) in (let dtb_u_u787 = ((B_dData_dList.v_filter (fun (dtb_u_u796 : string) -> ((B_dData_dList.v_memName dtb_u_u796) dtb_u_u785))) dtb_u_u781) in (let dtb_u_u788 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u789 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u793 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u793)); " hit"]))) dtb_u_u786)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u794 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u794)); " stale:no-iface"]))) dtb_u_u784)) ((B_dData_dList.v_map (fun (dtb_u_u795 : string) -> (String.concat "" ["explain "; dtb_u_u788; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u795)); " stale:reexport-dirty"]))) dtb_u_u787))) in (let dtb_u_u791 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u789) in dtb_u_u791))))))))))))))

# 959 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 959 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 963 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 963 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 990 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u818 : string) (dtb_u_u819 : string) (dtb_u_u823 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u828 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u831 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u819) (dtb_u_u823).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u828) in (let dtb_u_u837 = Obj.obj ((((fun dtb_u_u841 dtb_u_u842 -> (Obj.repr ((fun (dtb_u_u843 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u844 = Obj.obj (dtb_u_u842) in (dtb_u_u841 (dtb_u_u844 dtb_u_u843))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u818) dtb_u_u831))) in (let dtb_u_u845 = (dtb_u_u837 dtb_u_u828) in (let dtb_u_u851 = Obj.obj ((((fun dtb_u_u855 dtb_u_u856 -> (Obj.repr ((fun (dtb_u_u857 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u858 = Obj.obj (dtb_u_u856) in (dtb_u_u855 (dtb_u_u858 dtb_u_u857))))))) (fun (dtb_u_u859 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u859))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u818) dtb_u_u831))) in (let dtb_u_u860 = (dtb_u_u851 dtb_u_u828) in (let dtb_u_u862 = { B_dData_dPair.f_Pair_first = (dtb_u_u823).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u831; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u823).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u845; Driver_dIface.f_SourceInfo_siSize = dtb_u_u860 } } in dtb_u_u862))))))))))

# 990 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u831 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u837 = Obj.obj ((((fun dtb_u_u841 dtb_u_u842 -> (Obj.repr ((fun (dtb_u_u843 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u844 = Obj.obj (dtb_u_u842) in (dtb_u_u841 (dtb_u_u844 dtb_u_u843))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u831))) in (let dtb_u_u845 = (dtb_u_u837 _u_ueffTok) in (let dtb_u_u851 = Obj.obj ((((fun dtb_u_u855 dtb_u_u856 -> (Obj.repr ((fun (dtb_u_u857 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u858 = Obj.obj (dtb_u_u856) in (dtb_u_u855 (dtb_u_u858 dtb_u_u857))))))) (fun (dtb_u_u859 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u859))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u831))) in (let dtb_u_u860 = (dtb_u_u851 _u_ueffTok) in (let dtb_u_u862 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u831; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u845; Driver_dIface.f_SourceInfo_siSize = dtb_u_u860 } } in dtb_u_u862)))))))

# 987 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 987 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1005 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> true
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u873 : string) (dtb_u_u874 : string) (dtb_u_u875 : string) (dtb_u_u876 : string) (dtb_u_u882 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u883 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u883) = "") then (let dtb_u_u885 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u886 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u885)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u883)) then (let dtb_u_u888 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u889 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u888)))) else (Obj.repr ((fun (dtb_u_u894 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u897 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u873) dtb_u_u874) dtb_u_u875) dtb_u_u876) dtb_u_u882) dtb_u_u883) dtb_u_u894) in (let dtb_u_u899 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u897)) in dtb_u_u899))))))))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u885 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u885) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u888 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u888) else (let dtb_u_u897 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u899 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u897)) in dtb_u_u899)))))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__135)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 640 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u908 : string) (dtb_u_u909 : string) (dtb_u_u913 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u914 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u915 : string) -> (Obj.repr ((fun (dtb_u_u920 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u923 = (((((v_probePairs_u_udirect dtb_u_u908) dtb_u_u909) dtb_u_u913) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u915)) dtb_u_u914)) dtb_u_u920) in (let dtb_u_u924 = ((B_dData_dList.v_map (fun (dtb_u_u929 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u929))))) dtb_u_u923) in (let dtb_u_u925 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u913) dtb_u_u915) dtb_u_u914)) in (let dtb_u_u927 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u925) dtb_u_u924) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u923))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u927))))))))

# 640 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u923 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u924 = ((B_dData_dList.v_map (fun (dtb_u_u929 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u929))))) dtb_u_u923) in (let dtb_u_u925 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u927 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u925) dtb_u_u924) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u923))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u927)))))

# 1021 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__138) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__139)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u934 : string) -> (Obj.repr ((fun (dtb_u_u941 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u944 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u934) "VUNA_IFACE_WRITE") dtb_u_u941) in (let dtb_u_u946 = (dtb_u_u944 <> "0") in dtb_u_u946))))))

# 1032 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u944 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u946 = (dtb_u_u944 <> "0") in dtb_u_u946)))

# 1131 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> (if ((B_dData_dList.v_memName (dtb__142).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__143) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__142).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__143) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__144) in (let h2 = (Driver_dIface.v_hashOfIface dtb__144) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__144); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__145) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u959 : string) -> (Obj.repr ((fun (dtb_u_u966 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u969 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u959) "VUNA_IFACE_SELFTEST") dtb_u_u966) in (let dtb_u_u971 = (dtb_u_u969 = "1") in dtb_u_u971))))))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u969 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u971 = (dtb_u_u969 = "1") in dtb_u_u971)))

# 969 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u973 : string) (dtb_u_u976 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u984 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u973) dtb_u_u981) in (let dtb_u_u986 = (if dtb_u_u984 then ((Driver_dIface.v_hashOfIface dtb_u_u976) = (Driver_dIface.v_miIfaceHashOf dtb_u_u976)) else true) in dtb_u_u986))))))

# 969 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u984 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u986 = (if dtb_u_u984 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u986)))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u988 : string) (dtb_u_u991 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u996 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u999 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u988) dtb_u_u996) in (let dtb_u_u1001 = (if dtb_u_u999 then (v_ifaceSelfCheckGo dtb_u_u991) else true) in dtb_u_u1001))))))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u999 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1001 = (if dtb_u_u999 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1001)))

# 1045 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1012 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1013 : Driver_dDt.t_CheckedPackage) (dtb_u_u1014 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1015 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1012) = "") then (let dtb_u_u1017 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1018 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1017)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1012)) then (let dtb_u_u1020 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1021 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1020)))) else (Obj.repr ((fun (dtb_u_u1026 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1029 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1003) dtb_u_u1005) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1012)) dtb_u_u1026) in (let dtb_u_u1030 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1038 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1004) dtb_u_u1026) in (let dtb_u_u1044 = Obj.obj ((match dtb_u_u1014 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1046) -> (let dtb_u_u1048 = dtb_u_u1046 in (Obj.repr ((fun (dtb_u_u1049 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1048))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1012)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1050 = (dtb_u_u1044 dtb_u_u1026) in (let dtb_u_u1058 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1004) dtb_u_u1026) in (let dtb_u_u1066 = (((((v_ownSourceInfos_u_udirect dtb_u_u1003) dtb_u_u1005) dtb_u_u1012) dtb_u_u1050) dtb_u_u1026) in (let dtb_u_u1074 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1004) dtb_u_u1026) in (let dtb_u_u1075 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1012) dtb_u_u1050)) in (let dtb_u_u1076 = ((v_selfModsOf dtb_u_u1012) dtb_u_u1050) in (let dtb_u_u1077 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1015) in (let dtb_u_u1078 = ((v_exportedOwnOf dtb_u_u1012) dtb_u_u1076) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1012)) dtb_u_u1066) dtb_u_u1075) (dtb_u_u1013).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1015) (dtb_u_u1013).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1013).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1013).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1012)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1079) -> (let dtb_u_u1080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1079))) else 0) in (let dtb_u_u1082 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1082))
  | Base_dDiag.C_Check_OkC (dtb_u_u1084) -> (let dtb_u_u1092 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1004) dtb_u_u1026) in (let dtb_u_u1093 = ((v_missingNamesOf dtb_u_u1078) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1084)) in (let dtb_u_u1094 = ((B_dData_dList.v_filter (fun (dtb_u_u1139 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1139)) dtb_u_u1077)))) dtb_u_u1084) in (if ((B_dData_dList.v_length dtb_u_u1093) > 0) then (let dtb_u_u1095 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1076)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1078)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1084)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1093)])) else 0) in (let dtb_u_u1097 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1097)) else (let dtb_u_u1106 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1005) dtb_u_u1094) dtb_u_u1026) in (if (B_dData_dBool.v_not dtb_u_u1106) then (let dtb_u_u1107 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1094)))) else 0) in (let dtb_u_u1109 = (Base_dDiag.C_Check_OkC (dtb_u_u1084)) in dtb_u_u1109)) else (let dtb_u_u1118 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1026) in (let dtb_u_u1126 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect dtb_u_u1003) dtb_u_u1005) dtb_u_u1006) dtb_u_u1012) dtb_u_u1076) dtb_u_u1094) dtb_u_u1026) in (let dtb_u_u1134 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1004) dtb_u_u1026) in (let dtb_u_u1135 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1126); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1084)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1076)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1058 - dtb_u_u1038) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1074 - dtb_u_u1058) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1092 - dtb_u_u1074) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1134 - dtb_u_u1092) / 1000)); "ms"])) else 0) in (let dtb_u_u1137 = (Base_dDiag.C_Check_OkC (dtb_u_u1084)) in dtb_u_u1137)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1045 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1017 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1017) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1020 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1020) else (let dtb_u_u1029 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1030 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1038 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1044 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1046) -> (let dtb_u_u1048 = dtb_u_u1046 in (Obj.repr ((fun (dtb_u_u1049 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1048))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1050 = (dtb_u_u1044 _u_ueffTok) in (let dtb_u_u1058 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1066 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1050) _u_ueffTok) in (let dtb_u_u1074 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1075 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1050)) in (let dtb_u_u1076 = ((v_selfModsOf ctx) dtb_u_u1050) in (let dtb_u_u1077 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u1078 = ((v_exportedOwnOf ctx) dtb_u_u1076) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1066) dtb_u_u1075) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1079) -> (let dtb_u_u1080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1079))) else 0) in (let dtb_u_u1082 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1082))
  | Base_dDiag.C_Check_OkC (dtb_u_u1084) -> (let dtb_u_u1092 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1093 = ((v_missingNamesOf dtb_u_u1078) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1084)) in (let dtb_u_u1094 = ((B_dData_dList.v_filter (fun (dtb_u_u1139 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1139)) dtb_u_u1077)))) dtb_u_u1084) in (if ((B_dData_dList.v_length dtb_u_u1093) > 0) then (let dtb_u_u1095 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1076)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1078)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1084)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1093)])) else 0) in (let dtb_u_u1097 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1097)) else (let dtb_u_u1106 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1094) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1106) then (let dtb_u_u1107 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1094)))) else 0) in (let dtb_u_u1109 = (Base_dDiag.C_Check_OkC (dtb_u_u1084)) in dtb_u_u1109)) else (let dtb_u_u1118 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1126 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u1076) dtb_u_u1094) _u_ueffTok) in (let dtb_u_u1134 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1135 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1126); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1084)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1076)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1058 - dtb_u_u1038) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1074 - dtb_u_u1058) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1092 - dtb_u_u1074) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1134 - dtb_u_u1092) / 1000)); "ms"])) else 0) in (let dtb_u_u1137 = (Base_dDiag.C_Check_OkC (dtb_u_u1084)) in dtb_u_u1137)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1039 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1140 : string) (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : string) (dtb_u_u1149 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1150 : Driver_dDt.t_CheckedPackage) (dtb_u_u1151 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1152 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1157 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1160 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1142) dtb_u_u1157) in (if (B_dData_dBool.v_not dtb_u_u1160) then (let dtb_u_u1162 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1162) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1140) dtb_u_u1141) dtb_u_u1142) dtb_u_u1143) dtb_u_u1149) dtb_u_u1150) dtb_u_u1151) dtb_u_u1152)) dtb_u_u1157)))))))

# 1039 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1160 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1160) then (let dtb_u_u1162 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1162) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 215 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1164 : string) (dtb_u_u1165 : string) (dtb_u_u1166 : string) (dtb_u_u1167 : string) (dtb_u_u1173 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1174 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1175 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1176 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u1177 : string) -> (match dtb_u_u1176 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1178) -> (match dtb_u_u1178 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1179; B_dData_dPair.f_Pair_second = dtb_u_u1180 } -> (Obj.repr ((fun (dtb_u_u1185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1188 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1164) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1173) dtb_u_u1180) dtb_u_u1174) dtb_u_u1175) dtb_u_u1185) in (match dtb_u_u1188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiag.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1201 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1164) dtb_u_u1166) dtb_u_u1167) dtb_u_u1173) dtb_u_u1177) (Driver_dSplit.v_canonicalTopo dtb_u_u1179)) dtb_u_u1185) in (let dtb_u_u1203 = (match dtb_u_u1201 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1205) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1205))
  | Base_dDiag.C_Check_OkC (dtb_u_u1206) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1206; B_dData_dPair.f_Pair_second = (dtb_u_u1180).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1203))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1207) -> (let dtb_u_u1209 = (Base_dDiag.C_Check_ErrC (dtb_u_u1207)) in (Obj.repr ((fun (dtb_u_u1210 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1209))))
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1178) -> (match dtb_u_u1178 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1179; B_dData_dPair.f_Pair_second = dtb_u_u1180 } -> (let dtb_u_u1188 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1180) mc1) mc2) _u_ueffTok) in (match dtb_u_u1188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiag.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1201 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1179)) _u_ueffTok) in (let dtb_u_u1203 = (match dtb_u_u1201 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1205) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1205))
  | Base_dDiag.C_Check_OkC (dtb_u_u1206) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1206; B_dData_dPair.f_Pair_second = (dtb_u_u1180).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1203))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1207) -> (let dtb_u_u1209 = (Base_dDiag.C_Check_ErrC (dtb_u_u1207)) in dtb_u_u1209)
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1211 : string) (dtb_u_u1212 : string) (dtb_u_u1213 : string) (dtb_u_u1214 : string) (dtb_u_u1215 : string) (dtb_u_u1222 : t_SplitInputs) (dtb_u_u1223 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1224 : string) (dtb_u_u1225 : bool) (dtb_u_u1226 : string) -> (Obj.repr ((fun (dtb_u_u1231 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1234 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1211) dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) dtb_u_u1222) dtb_u_u1231) in (let dtb_u_u1242 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1211) dtb_u_u1212) dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) (dtb_u_u1222).f_SplitInputs_siDepIfaces) dtb_u_u1224) dtb_u_u1225) dtb_u_u1231) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1211) dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1222).f_SplitInputs_siClosure))) dtb_u_u1234) dtb_u_u1242) dtb_u_u1226)) dtb_u_u1231)))))))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1234 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1242 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1234) dtb_u_u1242) outDir)) _u_ueffTok))))

# 200 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 200 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 244 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1259 : string) (dtb_u_u1260 : string) (dtb_u_u1261 : string) (dtb_u_u1262 : string) (dtb_u_u1263 : string) (dtb_u_u1270 : t_SplitInputs) (dtb_u_u1271 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1272 : string) (dtb_u_u1273 : bool) (dtb_u_u1274 : string) -> (Obj.repr ((fun (dtb_u_u1279 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1282 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1259) dtb_u_u1260) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1271) (dtb_u_u1270).f_SplitInputs_siDepIfaces) dtb_u_u1272) dtb_u_u1273) dtb_u_u1279) in (let dtb_u_u1290 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1259) dtb_u_u1260) dtb_u_u1262) dtb_u_u1263) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1279) in (let dtb_u_u1291 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1272)) else 0) in (let dtb_u_u1297 = Obj.obj ((let dtb_u_u1300 = ((((v_auditCompare "compile") dtb_u_u1272) (v_splitSignatureOf dtb_u_u1282)) (v_splitSignatureOf dtb_u_u1290)) in (Obj.repr ((fun (dtb_u_u1301 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1300))))) in (let dtb_u_u1302 = (dtb_u_u1297 dtb_u_u1279) in (match dtb_u_u1302 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1303) -> (let dtb_u_u1305 = (Base_dDiag.C_Check_ErrC (dtb_u_u1303)) in dtb_u_u1305)
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1259) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1271) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1270).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1282) dtb_u_u1274)) dtb_u_u1279)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 244 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1282 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1290 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1291 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1297 = Obj.obj ((let dtb_u_u1300 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1282)) (v_splitSignatureOf dtb_u_u1290)) in (Obj.repr ((fun (dtb_u_u1301 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1300))))) in (let dtb_u_u1302 = (dtb_u_u1297 _u_ueffTok) in (match dtb_u_u1302 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1303) -> (let dtb_u_u1305 = (Base_dDiag.C_Check_ErrC (dtb_u_u1303)) in dtb_u_u1305)
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1282) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 169 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1308 : string) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1319 : t_SplitInputs) (dtb_u_u1320 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1321 : string) (dtb_u_u1322 : bool) (dtb_u_u1323 : string) -> (Obj.repr ((fun (dtb_u_u1328 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1331 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1311) dtb_u_u1328) in (if dtb_u_u1331 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1319) dtb_u_u1320) dtb_u_u1321) dtb_u_u1322) dtb_u_u1323)) dtb_u_u1328) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1319) dtb_u_u1320) dtb_u_u1321) dtb_u_u1322) dtb_u_u1323)) dtb_u_u1328)))))))

# 169 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1331 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1331 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1180 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1332 : string) (dtb_u_u1333 : string) (dtb_u_u1334 : string) (dtb_u_u1335 : string) (dtb_u_u1341 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1342 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1343 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1344 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1349 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1350 = Obj.obj (dtb_u_u1344) in (let dtb_u_u1352 = (dtb_u_u1350 dtb_u_u1349) in (match dtb_u_u1352 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1353) -> (let dtb_u_u1355 = (Base_dDiag.C_Check_ErrC (dtb_u_u1353)) in dtb_u_u1355)
  | Base_dDiag.C_Check_OkC (dtb_u_u1357) -> (let dtb_u_u1365 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1332) dtb_u_u1333) dtb_u_u1334) dtb_u_u1335) dtb_u_u1341) (B_dData_dPair.v_secondOf dtb_u_u1357)) dtb_u_u1342) dtb_u_u1343) dtb_u_u1349) in (match dtb_u_u1365 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1366) -> (let dtb_u_u1368 = (Base_dDiag.C_Check_ErrC (dtb_u_u1366)) in dtb_u_u1368)
  | Base_dDiag.C_Check_OkC (dtb_u_u1370) -> (let dtb_u_u1372 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1357); B_dData_dPair.f_Pair_second = dtb_u_u1370 })) in dtb_u_u1372)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1180 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1350 = Obj.obj (checked) in (let dtb_u_u1352 = (dtb_u_u1350 _u_ueffTok) in (match dtb_u_u1352 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1353) -> (let dtb_u_u1355 = (Base_dDiag.C_Check_ErrC (dtb_u_u1353)) in dtb_u_u1355)
  | Base_dDiag.C_Check_OkC (dtb_u_u1357) -> (let dtb_u_u1365 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u1357)) pre) clean) _u_ueffTok) in (match dtb_u_u1365 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1366) -> (let dtb_u_u1368 = (Base_dDiag.C_Check_ErrC (dtb_u_u1366)) in dtb_u_u1368)
  | Base_dDiag.C_Check_OkC (dtb_u_u1370) -> (let dtb_u_u1372 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1357); B_dData_dPair.f_Pair_second = dtb_u_u1370 })) in dtb_u_u1372)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1174 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1174 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1388 : string) (dtb_u_u1389 : string) (dtb_u_u1395 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1396 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1397 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1398 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1403 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1406 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1386) dtb_u_u1387) dtb_u_u1388) dtb_u_u1389) dtb_u_u1395) dtb_u_u1396) dtb_u_u1403) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1386) dtb_u_u1387) dtb_u_u1388) dtb_u_u1389) dtb_u_u1396) dtb_u_u1406) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1386) dtb_u_u1388) dtb_u_u1389) dtb_u_u1396) dtb_u_u1397))) dtb_u_u1403)))))))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1398 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1406 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1406) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1194 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1407 : string) (dtb_u_u1408 : string) (dtb_u_u1409 : string) (dtb_u_u1414 : bool) (dtb_u_u1415 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1416 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1414 then (let dtb_u_u1418 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1419 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1418)))) else (Obj.repr ((fun (dtb_u_u1424 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1427 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) dtb_u_u1415) dtb_u_u1416) dtb_u_u1424) in (let dtb_u_u1429 = (match dtb_u_u1427 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1431) -> dtb_u_u1431
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1429)))))))

# 1194 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1418 = B_dData_dList.C_List_Nil in dtb_u_u1418) else (let dtb_u_u1427 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1429 = (match dtb_u_u1427 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1431) -> dtb_u_u1431
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1429))))

# 81 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1432 : string) (dtb_u_u1433 : string) (dtb_u_u1434 : string) (dtb_u_u1435 : string) (dtb_u_u1441 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1442 : int) (dtb_u_u1443 : bool) (dtb_u_u1444 : bool) (dtb_u_u1445 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1446 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1443) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1445)) in (Obj.repr ((fun (dtb_u_u1451 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1454 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1432) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1445)) dtb_u_u1451) in (if dtb_u_u1454 then (let dtb_u_u1462 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1432) dtb_u_u1433) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) dtb_u_u1442) dtb_u_u1444) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1445)))) dtb_u_u1451) in (let dtb_u_u1463 = dtb_u_u1462 in (match dtb_u_u1463 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1464) -> (match dtb_u_u1464 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1465; B_dData_dPair.f_Pair_second = dtb_u_u1466 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1445) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1468 = (Base_dDiag.C_Check_OkC (dtb_u_u1465)) in dtb_u_u1468)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1470) -> (let dtb_u_u1478 = ((v_elabFullRequested_u_udirect dtb_u_u1434) dtb_u_u1451) in (let dtb_u_u1479 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1470) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1466)) in (if (if (B_dData_dBool.v_not dtb_u_u1478) then dtb_u_u1479 else false) then (let dtb_u_u1480 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1470)))) else 0) in (let dtb_u_u1482 = (Base_dDiag.C_Check_OkC (dtb_u_u1465)) in dtb_u_u1482)) else (let dtb_u_u1491 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1432) dtb_u_u1433) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) dtb_u_u1442) dtb_u_u1444) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1470))) dtb_u_u1451) in (let dtb_u_u1492 = dtb_u_u1491 in (match dtb_u_u1492 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1493) -> (match dtb_u_u1493 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1494; B_dData_dPair.f_Pair_second = dtb_u_u1495 } -> (let dtb_u_u1497 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1465) dtb_u_u1494))) in dtb_u_u1497)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1499) -> (let dtb_u_u1501 = (Base_dDiag.C_Check_ErrC (dtb_u_u1499)) in dtb_u_u1501)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1503) -> (let dtb_u_u1505 = (Base_dDiag.C_Check_ErrC (dtb_u_u1503)) in dtb_u_u1505)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1445) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1508 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1445) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1445)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1445)) in dtb_u_u1508)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1510) -> (let dtb_u_u1518 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1432) dtb_u_u1433) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) dtb_u_u1442) dtb_u_u1444) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1510))) dtb_u_u1451) in (let dtb_u_u1519 = dtb_u_u1518 in (match dtb_u_u1519 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1520) -> (match dtb_u_u1520 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1521; B_dData_dPair.f_Pair_second = dtb_u_u1522 } -> (let dtb_u_u1524 = (Base_dDiag.C_Check_OkC (dtb_u_u1521)) in dtb_u_u1524)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1526) -> (let dtb_u_u1528 = (Base_dDiag.C_Check_ErrC (dtb_u_u1526)) in dtb_u_u1528)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 547 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1530 : string) (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1539 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1540 : int) (dtb_u_u1541 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1542 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1541).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1544 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1545 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1544))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1546) -> (Obj.repr ((fun (dtb_u_u1551 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1554 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1539) dtb_u_u1540) dtb_u_u1541) dtb_u_u1542) dtb_u_u1551) in (match dtb_u_u1554 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1555 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1557 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1557))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1559) -> (let dtb_u_u1561 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1559))) in dtb_u_u1561)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 611 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1563 : string) (dtb_u_u1564 : string) (dtb_u_u1565 : string) (dtb_u_u1566 : string) (dtb_u_u1572 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1573 : int) (dtb_u_u1574 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1575 : string) -> (if (dtb_u_u1573 <= 0) then (let dtb_u_u1577 = false in (Obj.repr ((fun (dtb_u_u1578 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1577)))) else (match ((v_findDepPackage dtb_u_u1575) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1574)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1580 = false in (Obj.repr ((fun (dtb_u_u1581 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1580))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1582) -> (let dtb_u_u1583 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1575)) else 0) in (Obj.repr ((fun (dtb_u_u1588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1591 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1588) in (let dtb_u_u1599 = ((((((((((v_checkPackageAt_u_udirect dtb_u_u1563) dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1572) (dtb_u_u1573 - 1)) false) false) dtb_u_u1582) dtb_u_u1588) in (let dtb_u_u1601 = (match dtb_u_u1599 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1603) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1604) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1601)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1605 : string) (dtb_u_u1606 : string) (dtb_u_u1607 : string) (dtb_u_u1608 : string) (dtb_u_u1614 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1615 : int) (dtb_u_u1616 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1617 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1618 : string) -> (Obj.repr ((fun (dtb_u_u1623 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1626 = ((((((v_probeRequired_u_udirect dtb_u_u1605) dtb_u_u1607) dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1623) in (match dtb_u_u1626 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1627) -> (let dtb_u_u1629 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1627)) in dtb_u_u1629)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1638 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1605) dtb_u_u1606) dtb_u_u1607) dtb_u_u1608) dtb_u_u1614) dtb_u_u1615) dtb_u_u1616) dtb_u_u1618) dtb_u_u1623) in (if dtb_u_u1638 then ((Obj.magic (((((v_probeRequired dtb_u_u1605) dtb_u_u1607) dtb_u_u1616) dtb_u_u1617) dtb_u_u1618)) dtb_u_u1623) else (let dtb_u_u1640 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1640)))
  | _ -> failwith "DT: impossible branch"
))))))
# 649 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1642 : string) (dtb_u_u1643 : string) (dtb_u_u1644 : string) (dtb_u_u1645 : string) (dtb_u_u1651 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1652 : int) (dtb_u_u1653 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1654 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1655 : string B_dData_dList.t_List) (dtb_u_u1656 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u1655 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1657, dtb_u_u1658) -> (Obj.repr ((fun (dtb_u_u1663 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1666 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1642) dtb_u_u1643) dtb_u_u1644) dtb_u_u1645) dtb_u_u1651) dtb_u_u1652) dtb_u_u1653) dtb_u_u1654) dtb_u_u1657) dtb_u_u1663) in (match dtb_u_u1666 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1668 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1668)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1670) -> ((Obj.magic ((((((((((v_goPkgsAt dtb_u_u1642) dtb_u_u1643) dtb_u_u1644) dtb_u_u1645) dtb_u_u1651) dtb_u_u1652) dtb_u_u1653) dtb_u_u1654) dtb_u_u1658) ((B_dData_dList.v_append dtb_u_u1656) dtb_u_u1670))) dtb_u_u1663)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1656) then (let dtb_u_u1671 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1673 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1673))))) else (let dtb_u_u1676 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1656)) in (Obj.repr ((fun (dtb_u_u1677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1676)))))
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 703 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1691 : string) (dtb_u_u1692 : string) (dtb_u_u1693 : string) (dtb_u_u1694 : string) (dtb_u_u1700 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1701 : int) (dtb_u_u1702 : bool) (dtb_u_u1703 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1704 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1709 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1712 = ((v_elabFullRequested_u_udirect dtb_u_u1693) dtb_u_u1709) in (if dtb_u_u1712 then ((Obj.magic (((((((v_fullCheckTarget dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1700) dtb_u_u1703) dtb_u_u1704)) dtb_u_u1709) else (let dtb_u_u1720 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1700) dtb_u_u1703) dtb_u_u1709) in (let dtb_u_u1728 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1693) dtb_u_u1709) in (if dtb_u_u1728 then ((Obj.magic ((((((((((v_auditCheckAt dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1720) dtb_u_u1704)) dtb_u_u1709) else (let dtb_u_u1736 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1720) dtb_u_u1704) dtb_u_u1709) in (let dtb_u_u1744 = (((((((v_cleanForWrite_u_udirect dtb_u_u1691) dtb_u_u1693) dtb_u_u1694) dtb_u_u1702) dtb_u_u1703) dtb_u_u1720) dtb_u_u1709) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1703) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1720))) dtb_u_u1744) (let dtb_u_u1746 = dtb_u_u1736 in (Obj.repr ((fun (dtb_u_u1747 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1746)))))) dtb_u_u1709))))))))))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1748 : string) (dtb_u_u1749 : string) (dtb_u_u1750 : string) (dtb_u_u1751 : string) (dtb_u_u1757 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1758 : int) (dtb_u_u1759 : bool) (dtb_u_u1760 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1761 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1762 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1767 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1770 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1748) dtb_u_u1749) dtb_u_u1750) dtb_u_u1751) dtb_u_u1757) dtb_u_u1758) dtb_u_u1760) dtb_u_u1761) dtb_u_u1767) in (match dtb_u_u1770 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1771 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1748) dtb_u_u1750) dtb_u_u1751) dtb_u_u1760) dtb_u_u1762)) dtb_u_u1767))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1772) -> (let dtb_u_u1780 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1748) dtb_u_u1750) dtb_u_u1751) dtb_u_u1760) dtb_u_u1761) dtb_u_u1767) in (match dtb_u_u1780 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1781) -> (let dtb_u_u1782 = (if dtb_u_u1759 then B_dData_dList.C_List_Nil else dtb_u_u1781) in (let dtb_u_u1783 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1760)))) else 0) in (let dtb_u_u1784 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1782)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1748) dtb_u_u1750) dtb_u_u1751) dtb_u_u1760) dtb_u_u1762) dtb_u_u1772) dtb_u_u1782)) dtb_u_u1767))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1785 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1760)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1748) dtb_u_u1750) dtb_u_u1751) dtb_u_u1760) dtb_u_u1762) dtb_u_u1772)) dtb_u_u1767))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 765 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1786 : string) (dtb_u_u1787 : string) (dtb_u_u1788 : string) (dtb_u_u1789 : string) (dtb_u_u1795 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1796 : int) (dtb_u_u1797 : bool) (dtb_u_u1798 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1799 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1800 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1801 = (Driver_dDt.v_targetSubject dtb_u_u1800) in (let dtb_u_u1802 = (Driver_dDt.v_targetSubjectKind dtb_u_u1800) in (let dtb_u_u1803 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1802; " entry="; dtb_u_u1801])) else 0) in (Obj.repr ((fun (dtb_u_u1808 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1811 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1789) dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) dtb_u_u1808) in (let dtb_u_u1819 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1786) dtb_u_u1788) dtb_u_u1789) dtb_u_u1798) dtb_u_u1800) dtb_u_u1808) in (let dtb_u_u1825 = Obj.obj ((let dtb_u_u1828 = ((((v_auditCompare dtb_u_u1802) dtb_u_u1801) (v_checkSignatureOf dtb_u_u1811)) (v_checkSignatureOf dtb_u_u1819)) in (Obj.repr ((fun (dtb_u_u1829 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1828))))) in (let dtb_u_u1830 = (dtb_u_u1825 dtb_u_u1808) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> (let dtb_u_u1833 = (Base_dDiag.C_Check_ErrC (dtb_u_u1831)) in dtb_u_u1833)
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> (let dtb_u_u1843 = (((((((v_cleanForWrite_u_udirect dtb_u_u1786) dtb_u_u1788) dtb_u_u1789) dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1808) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1786) dtb_u_u1787) dtb_u_u1788) dtb_u_u1789) dtb_u_u1798) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1799))) dtb_u_u1843) (let dtb_u_u1845 = dtb_u_u1811 in (Obj.repr ((fun (dtb_u_u1846 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1845)))))) dtb_u_u1808))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 81 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1446 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1454 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1454 then (let dtb_u_u1462 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) _u_ueffTok) in (let dtb_u_u1463 = dtb_u_u1462 in (match dtb_u_u1463 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1464) -> (match dtb_u_u1464 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1465; B_dData_dPair.f_Pair_second = dtb_u_u1466 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1468 = (Base_dDiag.C_Check_OkC (dtb_u_u1465)) in dtb_u_u1468)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1470) -> (let dtb_u_u1478 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1479 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1470) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1466)) in (if (if (B_dData_dBool.v_not dtb_u_u1478) then dtb_u_u1479 else false) then (let dtb_u_u1480 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1470)))) else 0) in (let dtb_u_u1482 = (Base_dDiag.C_Check_OkC (dtb_u_u1465)) in dtb_u_u1482)) else (let dtb_u_u1491 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1470))) _u_ueffTok) in (let dtb_u_u1492 = dtb_u_u1491 in (match dtb_u_u1492 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1493) -> (match dtb_u_u1493 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1494; B_dData_dPair.f_Pair_second = dtb_u_u1495 } -> (let dtb_u_u1497 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1465) dtb_u_u1494))) in dtb_u_u1497)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1499) -> (let dtb_u_u1501 = (Base_dDiag.C_Check_ErrC (dtb_u_u1499)) in dtb_u_u1501)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1503) -> (let dtb_u_u1505 = (Base_dDiag.C_Check_ErrC (dtb_u_u1503)) in dtb_u_u1505)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1508 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1508)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1510) -> (let dtb_u_u1518 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) dtb_u_u1446) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1510))) _u_ueffTok) in (let dtb_u_u1519 = dtb_u_u1518 in (match dtb_u_u1519 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1520) -> (match dtb_u_u1520 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1521; B_dData_dPair.f_Pair_second = dtb_u_u1522 } -> (let dtb_u_u1524 = (Base_dDiag.C_Check_OkC (dtb_u_u1521)) in dtb_u_u1524)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1526) -> (let dtb_u_u1528 = (Base_dDiag.C_Check_ErrC (dtb_u_u1526)) in dtb_u_u1528)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 547 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1544 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1544)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1546) -> (let dtb_u_u1554 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1554 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1555 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1557 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1557))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1559) -> (let dtb_u_u1561 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1559))) in dtb_u_u1561)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 611 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1577 = false in dtb_u_u1577) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1580 = false in dtb_u_u1580)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1582) -> (let dtb_u_u1583 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1591 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1599 = ((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) raw) (fuel - 1)) false) false) dtb_u_u1582) _u_ueffTok) in (let dtb_u_u1601 = (match dtb_u_u1599 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1603) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1604) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1601))))
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1626 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1626 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1627) -> (let dtb_u_u1629 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1627)) in dtb_u_u1629)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1638 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1638 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1640 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1640)))
  | _ -> failwith "DT: impossible branch"
)))
# 649 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1657, dtb_u_u1658) -> (let dtb_u_u1666 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1657) _u_ueffTok) in (match dtb_u_u1666 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1668 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1668)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1670) -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1658) ((B_dData_dList.v_append mc5) dtb_u_u1670))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1671 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1673 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1673)) else (let dtb_u_u1676 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1676))
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 703 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1712 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1712 then ((Obj.magic (((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) raw) ctx) target)) _u_ueffTok) else (let dtb_u_u1720 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1728 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1728 then ((Obj.magic ((((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1720) target)) _u_ueffTok) else (let dtb_u_u1736 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1720) target) _u_ueffTok) in (let dtb_u_u1744 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1720) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1720))) dtb_u_u1744) (let dtb_u_u1746 = dtb_u_u1736 in (Obj.repr ((fun (dtb_u_u1747 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1746)))))) _u_ueffTok)))))))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1770 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1770 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1771 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1772) -> (let dtb_u_u1780 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1780 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1781) -> (let dtb_u_u1782 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1781) in (let dtb_u_u1783 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1784 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1782)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1772) dtb_u_u1782)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1785 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1772)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 765 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1801 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1802 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1803 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1802; " entry="; dtb_u_u1801])) else 0) in (let dtb_u_u1811 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1819 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1825 = Obj.obj ((let dtb_u_u1828 = ((((v_auditCompare dtb_u_u1802) dtb_u_u1801) (v_checkSignatureOf dtb_u_u1811)) (v_checkSignatureOf dtb_u_u1819)) in (Obj.repr ((fun (dtb_u_u1829 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1828))))) in (let dtb_u_u1830 = (dtb_u_u1825 _u_ueffTok) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> (let dtb_u_u1833 = (Base_dDiag.C_Check_ErrC (dtb_u_u1831)) in dtb_u_u1833)
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> (let dtb_u_u1843 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1843) (let dtb_u_u1845 = dtb_u_u1811 in (Obj.repr ((fun (dtb_u_u1846 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1845)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u1847 : string) (dtb_u_u1848 : string) (dtb_u_u1849 : string) (dtb_u_u1850 : string) (dtb_u_u1856 : bool) (dtb_u_u1857 : bool) (dtb_u_u1858 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1859 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1856) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1858)) in (Obj.repr ((fun (dtb_u_u1864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1867 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1859) dtb_u_u1864) in ((Obj.magic (((((((((v_checkPackageAt dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1867) 64) dtb_u_u1856) dtb_u_u1857) dtb_u_u1858)) dtb_u_u1864)))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1859 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1867 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u1859) _u_ueffTok) in ((Obj.magic (((((((((v_checkPackageAt nFs) nClock) nEnv) nProcess) dtb_u_u1867) 64) release) wantWarnings) pkg)) _u_ueffTok))))

# 541 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1870 : string) (dtb_u_u1871 : string) (dtb_u_u1877 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1878 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1883 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1886 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u1868) dtb_u_u1869) dtb_u_u1870) dtb_u_u1871) dtb_u_u1877) dtb_u_u1883) in ((Obj.magic ((((((((v_depIfacesOfWithAt dtb_u_u1868) dtb_u_u1869) dtb_u_u1870) dtb_u_u1871) dtb_u_u1886) 64) dtb_u_u1877) dtb_u_u1878)) dtb_u_u1883))))))

# 541 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1886 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) dtb_u_u1886) 64) ctx) mods)) _u_ueffTok)))

# 1212 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u1887 : string) (dtb_u_u1888 : string) (dtb_u_u1889 : string) (dtb_u_u1890 : string) (dtb_u_u1896 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1901 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1904 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1887) dtb_u_u1888) dtb_u_u1889) dtb_u_u1890) dtb_u_u1896) dtb_u_u1901) in (let dtb_u_u1912 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u1887) dtb_u_u1888) dtb_u_u1889) dtb_u_u1890) dtb_u_u1896) dtb_u_u1904) dtb_u_u1901) in (let dtb_u_u1914 = { f_SplitInputs_siClosure = dtb_u_u1904; f_SplitInputs_siDepIfaces = dtb_u_u1912 } in dtb_u_u1914)))))))

# 1212 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1904 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1912 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1904) _u_ueffTok) in (let dtb_u_u1914 = { f_SplitInputs_siClosure = dtb_u_u1904; f_SplitInputs_siDepIfaces = dtb_u_u1912 } in dtb_u_u1914))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u1916 : string) (dtb_u_u1917 : string) (dtb_u_u1918 : string) (dtb_u_u1919 : string) (dtb_u_u1920 : string) (dtb_u_u1927 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1928 : string) (dtb_u_u1929 : bool) (dtb_u_u1930 : string) -> (Obj.repr ((fun (dtb_u_u1935 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1938 = ((((((v_splitInputsOf_u_udirect dtb_u_u1916) dtb_u_u1918) dtb_u_u1919) dtb_u_u1920) dtb_u_u1927) dtb_u_u1935) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u1916) dtb_u_u1917) dtb_u_u1918) dtb_u_u1919) dtb_u_u1920) dtb_u_u1938) dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930)) dtb_u_u1935))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1938 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1938) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1208 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__299; f_SplitInputs_siDepIfaces = dtb__300 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 1209 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__301; f_SplitInputs_siDepIfaces = dtb__302 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))
