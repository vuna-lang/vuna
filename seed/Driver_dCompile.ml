open Vuna_runtime
type t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 132 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 132 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 129 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 129 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 171 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 184 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 252 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 293 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 293 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u149 : string) (dtb_u_u150 : string) (dtb_u_u151 : string) (dtb_u_u156 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u157 : string) (dtb_u_u158 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect dtb_u_u149) dtb_u_u151) dtb_u_u157) dtb_u_u163) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u149) dtb_u_u150) dtb_u_u151) dtb_u_u156) dtb_u_u163) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect dtb_u_u149) (String.concat "" [dtb_u_u157; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) dtb_u_u163) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u149) dtb_u_u157) dtb_u_u158) dtb_u_u163) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (Driver_dSplit.v_splitGraph dtb_u_u158) in (let dtb_u_u199 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u207 = (((((v_copyFfiFiles_u_udirect dtb_u_u149) dtb_u_u151) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u156)) dtb_u_u157) dtb_u_u163) in (let dtb_u_u215 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u149) (dtb_u_u157 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u198) dtb_u_u207)) dtb_u_u163) in (let dtb_u_u216 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u218 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u218)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 265 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) _u_ueffTok) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u199 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u207 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u215 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u198) dtb_u_u207)) _u_ueffTok) in (let dtb_u_u216 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u218 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u218)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u220 : string) (dtb_u_u223 : string) (dtb_u_u224 : string) (dtb_u_u225 : string) -> (Obj.repr ((fun (dtb_u_u230 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u233 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u220) dtb_u_u223) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u224, B_dData_dList.C_List_Nil))))))) dtb_u_u230) in (let dtb_u_u235 = (if (dtb_u_u233 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u225; ": sh build.sh "; dtb_u_u224; " failed in "; dtb_u_u223; " (exit "; (string_of_int dtb_u_u233); ")"]))) in dtb_u_u235))))))

# 321 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u233 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u235 = (if (dtb_u_u233 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u233); ")"]))) in dtb_u_u235)))

# 333 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 353 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__37)
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 367 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> dtb__38
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 388 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 391 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 403 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> dtb__39
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 410 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 417 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 422 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 442 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u259 : string) (dtb_u_u260 : string) (dtb_u_u261 : string) (dtb_u_u262 : string) (dtb_u_u268 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u269 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u274) in (let dtb_u_u285 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u260) dtb_u_u274) in (let dtb_u_u293 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u259) dtb_u_u268) dtb_u_u269) dtb_u_u274) in (let dtb_u_u301 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u260) dtb_u_u274) in (let dtb_u_u302 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u293)) in (let dtb_u_u303 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u269)) in (let dtb_u_u304 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u303) dtb_u_u302)) dtb_u_u293) in (let dtb_u_u305 = (v_srcTblOf dtb_u_u304) in (let dtb_u_u306 = ((B_dData_dList.v_map (v_withAddr dtb_u_u305)) dtb_u_u304) in (let dtb_u_u312 = Obj.obj ((let dtb_u_u315 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u304)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u301 - dtb_u_u285) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u316 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u315))))) in (let dtb_u_u317 = (dtb_u_u312 dtb_u_u274) in (let dtb_u_u325 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u274) in (let dtb_u_u326 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u306) in (let dtb_u_u327 = (Driver_dGraph.v_graphStats dtb_u_u326) in (let dtb_u_u328 = (match (Driver_dGraph.v_graphLayers dtb_u_u326) with
  | Base_dDiag.C_Check_OkC (dtb_u_u333) -> (string_of_int (B_dData_dList.v_length dtb_u_u333))
  | Base_dDiag.C_Check_ErrC (dtb_u_u334) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u329 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u328])) else 0) in (let dtb_u_u331 = dtb_u_u306 in dtb_u_u331)))))))))))))))))))))

# 442 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u277 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u285 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u293 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u301 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u302 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u293)) in (let dtb_u_u303 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u304 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u303) dtb_u_u302)) dtb_u_u293) in (let dtb_u_u305 = (v_srcTblOf dtb_u_u304) in (let dtb_u_u306 = ((B_dData_dList.v_map (v_withAddr dtb_u_u305)) dtb_u_u304) in (let dtb_u_u312 = Obj.obj ((let dtb_u_u315 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u304)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u301 - dtb_u_u285) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u316 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u315))))) in (let dtb_u_u317 = (dtb_u_u312 _u_ueffTok) in (let dtb_u_u325 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u326 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u306) in (let dtb_u_u327 = (Driver_dGraph.v_graphStats dtb_u_u326) in (let dtb_u_u328 = (match (Driver_dGraph.v_graphLayers dtb_u_u326) with
  | Base_dDiag.C_Check_OkC (dtb_u_u333) -> (string_of_int (B_dData_dList.v_length dtb_u_u333))
  | Base_dDiag.C_Check_ErrC (dtb_u_u334) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u329 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u327).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u328])) else 0) in (let dtb_u_u331 = dtb_u_u306 in dtb_u_u331))))))))))))))))))

# 497 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 500 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 530 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 533 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 540 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 543 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 546 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 549 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if ((B_dData_dList.v_memName (dtb__54).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__55) mc1) else ((v_distinctPkgs dtb__55) (B_dData_dList.C_List__x58__x58_ ((dtb__54).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u353 : string) (dtb_u_u354 : string) (dtb_u_u358 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u359 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u359 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u360, dtb_u_u361) -> (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u369 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u353) dtb_u_u354) dtb_u_u358) dtb_u_u360) dtb_u_u366) in (let dtb_u_u377 = (((((v_probePairs_u_udirect dtb_u_u353) dtb_u_u354) dtb_u_u358) dtb_u_u361) dtb_u_u366) in (match dtb_u_u369 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u385 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u366) in (let dtb_u_u387 = dtb_u_u377 in dtb_u_u387))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u389) -> (let dtb_u_u397 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u366) in (let dtb_u_u399 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u360; B_dData_dPair.f_Pair_second = dtb_u_u389 }, dtb_u_u377)) in dtb_u_u399))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u402 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u403 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u402))))
  | _ -> failwith "DT: impossible branch"
))
# 555 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u360, dtb_u_u361) -> (let dtb_u_u369 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u360) _u_ueffTok) in (let dtb_u_u377 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u361) _u_ueffTok) in (match dtb_u_u369 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u385 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u387 = dtb_u_u377 in dtb_u_u387))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u389) -> (let dtb_u_u397 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u399 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u360; B_dData_dPair.f_Pair_second = dtb_u_u389 }, dtb_u_u377)) in dtb_u_u399))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u402 = B_dData_dList.C_List_Nil in dtb_u_u402)
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__67) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__67)) else ((v_findDepPackage mc0) dtb__68))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if ((B_dData_dList.v_memName dtb__69) dtb__70) then true else (v_duplicateNamesOf dtb__70))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 652 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__71) = mc0) then (dtb__71).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__72))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u418 : string) -> (Obj.repr ((fun (dtb_u_u425 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u428 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u418) "VUNA_ELAB_FULL") dtb_u_u425) in (let dtb_u_u430 = (dtb_u_u428 = "1") in dtb_u_u430))))))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u428 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u430 = (dtb_u_u428 = "1") in dtb_u_u430)))

# 762 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u432 : string) -> (Obj.repr ((fun (dtb_u_u439 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u442 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u432) "VUNA_IFACE_AUDIT") dtb_u_u439) in (let dtb_u_u444 = (dtb_u_u442 = "1") in dtb_u_u444))))))

# 762 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u442 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u444 = (dtb_u_u442 = "1") in dtb_u_u444)))

# 772 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__77) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__77))
  | Base_dDiag.C_Check_OkC (dtb__78) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__79) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__79))
  | Base_dDiag.C_Check_OkC (dtb__80) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__80)))
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__82) B_dData_dList.C_List_Nil) then dtb__81 else (String.concat "" [dtb__81; "\n"; (v_joinLines dtb__82)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 809 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u459 : string) (dtb_u_u460 : string) (dtb_u_u461 : string) (dtb_u_u466 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u467 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u466).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u472 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u475 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u459) dtb_u_u460) dtb_u_u461) dtb_u_u466) dtb_u_u472) in (let dtb_u_u483 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u459) dtb_u_u460) dtb_u_u472) in (let dtb_u_u485 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u467); "|"; dtb_u_u483; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u475))])) in dtb_u_u485))))))))

# 809 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u467 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u475 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u483 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u485 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u467); "|"; dtb_u_u483; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u475))])) in dtb_u_u485)))))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u489 : string) (dtb_u_u494 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u499 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u502 = (((((v_packageEnvHash_u_udirect dtb_u_u487) dtb_u_u488) dtb_u_u489) dtb_u_u494) dtb_u_u499) in (let dtb_u_u503 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u494); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u494); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u494)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u502); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u494) } in (let dtb_u_u523 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u511 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u516 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u519 = (((((v_packageEnvHash_u_udirect dtb_u_u487) dtb_u_u488) dtb_u_u489) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u511)) dtb_u_u516) in (let dtb_u_u521 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u511); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u511); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u511)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u519); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u511) } in dtb_u_u521))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u494)) dtb_u_u499) in (let dtb_u_u525 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u503, dtb_u_u523)) in dtb_u_u525))))))))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u502 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u503 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u502); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u523 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u511 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u516 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u519 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u511)) dtb_u_u516) in (let dtb_u_u521 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u511); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u511); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u511)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u519); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u511) } in dtb_u_u521))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u525 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u503, dtb_u_u523)) in dtb_u_u525)))))

# 436 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u527 : string) (dtb_u_u528 : string) (dtb_u_u529 : string) (dtb_u_u530 : string) (dtb_u_u536 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u541 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u544 = (((((v_pkgTableEff_u_udirect dtb_u_u527) dtb_u_u529) dtb_u_u530) dtb_u_u536) dtb_u_u541) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u527) dtb_u_u528) dtb_u_u529) dtb_u_u530) dtb_u_u536) dtb_u_u544)) dtb_u_u541))))))

# 436 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u544 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u544)) _u_ueffTok)))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u545 : string) (dtb_u_u546 : string) (dtb_u_u547 : string) (dtb_u_u548 : string) (dtb_u_u554 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u554).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u556 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u556))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u558) -> (((((v_ifaceModsEff dtb_u_u545) dtb_u_u546) dtb_u_u547) dtb_u_u548) dtb_u_u554)
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u556 = B_dData_dList.C_List_Nil in dtb_u_u556)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u558) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u559 : string) (dtb_u_u560 : string) (dtb_u_u561 : string) (dtb_u_u562 : string) (dtb_u_u568 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u573 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u576 = ((((((v_ifaceModsEff_u_udirect dtb_u_u559) dtb_u_u560) dtb_u_u561) dtb_u_u562) dtb_u_u568) dtb_u_u573) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff dtb_u_u559) dtb_u_u561) dtb_u_u568) dtb_u_u576)) dtb_u_u573))))))

# 491 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u576 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u576)) _u_ueffTok)))

# 798 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u577 : string) (dtb_u_u578 : string) (dtb_u_u579 : string) (dtb_u_u580 : string) (dtb_u_u586 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u591 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u594 = ((((((v_ifaceModsEff_u_udirect dtb_u_u577) dtb_u_u578) dtb_u_u579) dtb_u_u580) dtb_u_u586) dtb_u_u591) in (let dtb_u_u596 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u586) dtb_u_u594)) in dtb_u_u596))))))

# 798 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u594 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u596 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u594)) in dtb_u_u596)))

# 835 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u598 : string) (dtb_u_u599 : string) (dtb_u_u600 : string) (dtb_u_u605 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u606 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u611 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u614 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u598) dtb_u_u599) dtb_u_u605) dtb_u_u606) dtb_u_u611) in (let dtb_u_u616 = { B_dData_dPair.f_Pair_first = dtb_u_u606; B_dData_dPair.f_Pair_second = dtb_u_u614 } in dtb_u_u616))))))

# 835 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u614 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u616 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u614 } in dtb_u_u616)))

# 861 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (match (B_dData_dPair.v_secondOf dtb__102) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__103)
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (B_dData_dList.C_List__x58__x58_ (dtb__104, (v_readIfaces dtb__103)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (if ((B_dData_dString.v_startsWith (dtb__105 ^ ".")) mc1) then true else ((v_fromDirty dtb__106) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 874 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((v_fromDirty mc0) (dtb__107).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__108))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 871 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 886 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 895 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 848 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u641 : string) (dtb_u_u642 : string) (dtb_u_u643 : string) (dtb_u_u648 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u649 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u654 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u657 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u641) dtb_u_u642) dtb_u_u643) dtb_u_u648)) ((v_selfModsOf dtb_u_u648) dtb_u_u649)) dtb_u_u654) in (let dtb_u_u658 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u648) dtb_u_u649)) in (let dtb_u_u659 = (v_readIfaces dtb_u_u657) in (let dtb_u_u660 = ((B_dData_dList.v_filter (fun (dtb_u_u665 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u665) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u659))))) dtb_u_u658) in (let dtb_u_u661 = ((v_collectClean dtb_u_u660) dtb_u_u659) in (let dtb_u_u663 = (if ((B_dData_dList.v_length dtb_u_u661) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u661))) in dtb_u_u663))))))))))

# 848 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u657 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u658 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u659 = (v_readIfaces dtb_u_u657) in (let dtb_u_u660 = ((B_dData_dList.v_filter (fun (dtb_u_u665 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u665) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u659))))) dtb_u_u658) in (let dtb_u_u661 = ((v_collectClean dtb_u_u660) dtb_u_u659) in (let dtb_u_u663 = (if ((B_dData_dList.v_length dtb_u_u661) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u661))) in dtb_u_u663)))))))

# 224 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u675 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u676 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u681 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u684 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u666) dtb_u_u668) dtb_u_u669) dtb_u_u675) (dtb_u_u676).f_SplitInputs_siClosure) dtb_u_u681) in (let dtb_u_u686 = (match dtb_u_u684 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u688) -> dtb_u_u688
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u686))))))

# 224 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u684 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u686 = (match dtb_u_u684 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u688) -> dtb_u_u688
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u686)))

# 841 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u689 : string) (dtb_u_u690 : string) (dtb_u_u691 : string) (dtb_u_u692 : string) (dtb_u_u698 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u706 = ((((((v_ifaceModsEff_u_udirect dtb_u_u689) dtb_u_u690) dtb_u_u691) dtb_u_u692) dtb_u_u698) dtb_u_u703) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u689) dtb_u_u691) dtb_u_u692) dtb_u_u698) dtb_u_u706)) dtb_u_u703))))))

# 841 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u706 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u706)) _u_ueffTok)))

# 907 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u707 : string) (dtb_u_u708 : string) (dtb_u_u709 : string) (dtb_u_u710 : string) (dtb_u_u716 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u721 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u724 = ((((((v_ifaceModsEff_u_udirect dtb_u_u707) dtb_u_u708) dtb_u_u709) dtb_u_u710) dtb_u_u716) dtb_u_u721) in (let dtb_u_u732 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u707) dtb_u_u709) dtb_u_u710) dtb_u_u716)) ((v_selfModsOf dtb_u_u716) dtb_u_u724)) dtb_u_u721) in (let dtb_u_u733 = ((v_selfModsOf dtb_u_u716) dtb_u_u724) in (let dtb_u_u734 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u733) in (let dtb_u_u735 = (v_readIfaces dtb_u_u732) in (let dtb_u_u736 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u735) in (let dtb_u_u737 = ((B_dData_dList.v_filter (fun (dtb_u_u751 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u751) dtb_u_u736)))) dtb_u_u734) in (let dtb_u_u738 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u735) + 1)) B_dData_dList.C_List_Nil) dtb_u_u735) in (let dtb_u_u739 = ((B_dData_dList.v_filter (fun (dtb_u_u750 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u750) dtb_u_u737)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u750) dtb_u_u738)) else false))) dtb_u_u734) in (let dtb_u_u740 = ((B_dData_dList.v_filter (fun (dtb_u_u749 : string) -> ((B_dData_dList.v_memName dtb_u_u749) dtb_u_u738))) dtb_u_u734) in (let dtb_u_u741 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u716) in (let dtb_u_u742 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u746 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u746)); " hit"]))) dtb_u_u739)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u747 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u747)); " stale:no-iface"]))) dtb_u_u737)) ((B_dData_dList.v_map (fun (dtb_u_u748 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u748)); " stale:reexport-dirty"]))) dtb_u_u740))) in (let dtb_u_u744 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u742) in dtb_u_u744)))))))))))))))))

# 907 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u724 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u732 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u724)) _u_ueffTok) in (let dtb_u_u733 = ((v_selfModsOf ctx) dtb_u_u724) in (let dtb_u_u734 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u733) in (let dtb_u_u735 = (v_readIfaces dtb_u_u732) in (let dtb_u_u736 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u735) in (let dtb_u_u737 = ((B_dData_dList.v_filter (fun (dtb_u_u751 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u751) dtb_u_u736)))) dtb_u_u734) in (let dtb_u_u738 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u735) + 1)) B_dData_dList.C_List_Nil) dtb_u_u735) in (let dtb_u_u739 = ((B_dData_dList.v_filter (fun (dtb_u_u750 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u750) dtb_u_u737)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u750) dtb_u_u738)) else false))) dtb_u_u734) in (let dtb_u_u740 = ((B_dData_dList.v_filter (fun (dtb_u_u749 : string) -> ((B_dData_dList.v_memName dtb_u_u749) dtb_u_u738))) dtb_u_u734) in (let dtb_u_u741 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u742 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u746 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u746)); " hit"]))) dtb_u_u739)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u747 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u747)); " stale:no-iface"]))) dtb_u_u737)) ((B_dData_dList.v_map (fun (dtb_u_u748 : string) -> (String.concat "" ["explain "; dtb_u_u741; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u748)); " stale:reexport-dirty"]))) dtb_u_u740))) in (let dtb_u_u744 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u742) in dtb_u_u744))))))))))))))

# 925 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 925 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 929 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 929 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 956 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u771 : string) (dtb_u_u772 : string) (dtb_u_u776 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u781 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u784 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u772) (dtb_u_u776).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u781) in (let dtb_u_u790 = Obj.obj ((((fun dtb_u_u794 dtb_u_u795 -> (Obj.repr ((fun (dtb_u_u796 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u797 = Obj.obj (dtb_u_u795) in (dtb_u_u794 (dtb_u_u797 dtb_u_u796))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u771) dtb_u_u784))) in (let dtb_u_u798 = (dtb_u_u790 dtb_u_u781) in (let dtb_u_u804 = Obj.obj ((((fun dtb_u_u808 dtb_u_u809 -> (Obj.repr ((fun (dtb_u_u810 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u811 = Obj.obj (dtb_u_u809) in (dtb_u_u808 (dtb_u_u811 dtb_u_u810))))))) (fun (dtb_u_u812 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u812))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u771) dtb_u_u784))) in (let dtb_u_u813 = (dtb_u_u804 dtb_u_u781) in (let dtb_u_u815 = { B_dData_dPair.f_Pair_first = (dtb_u_u776).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u784; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u776).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u798; Driver_dIface.f_SourceInfo_siSize = dtb_u_u813 } } in dtb_u_u815))))))))))

# 956 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u784 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u790 = Obj.obj ((((fun dtb_u_u794 dtb_u_u795 -> (Obj.repr ((fun (dtb_u_u796 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u797 = Obj.obj (dtb_u_u795) in (dtb_u_u794 (dtb_u_u797 dtb_u_u796))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u784))) in (let dtb_u_u798 = (dtb_u_u790 _u_ueffTok) in (let dtb_u_u804 = Obj.obj ((((fun dtb_u_u808 dtb_u_u809 -> (Obj.repr ((fun (dtb_u_u810 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u811 = Obj.obj (dtb_u_u809) in (dtb_u_u808 (dtb_u_u811 dtb_u_u810))))))) (fun (dtb_u_u812 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u812))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u784))) in (let dtb_u_u813 = (dtb_u_u804 _u_ueffTok) in (let dtb_u_u815 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u784; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u798; Driver_dIface.f_SourceInfo_siSize = dtb_u_u813 } } in dtb_u_u815)))))))

# 953 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 953 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 971 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> true
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u826 : string) (dtb_u_u827 : string) (dtb_u_u828 : string) (dtb_u_u829 : string) (dtb_u_u835 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u835) = "") then (let dtb_u_u837 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u838 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u837)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u835)) then (let dtb_u_u840 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u841 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u840)))) else (Obj.repr ((fun (dtb_u_u846 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u849 = ((((((v_ifaceModsEff_u_udirect dtb_u_u826) dtb_u_u827) dtb_u_u828) dtb_u_u829) dtb_u_u835) dtb_u_u846) in (let dtb_u_u851 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u849)) in dtb_u_u851))))))))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u837 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u837) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u840 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u840) else (let dtb_u_u849 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u851 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u849)) in dtb_u_u851)))))

# 978 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 643 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__131)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 607 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u860 : string) (dtb_u_u861 : string) (dtb_u_u865 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u866 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u867 : string) -> (Obj.repr ((fun (dtb_u_u872 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u875 = (((((v_probePairs_u_udirect dtb_u_u860) dtb_u_u861) dtb_u_u865) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u867)) dtb_u_u866)) dtb_u_u872) in (let dtb_u_u876 = ((B_dData_dList.v_map (fun (dtb_u_u881 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u881))))) dtb_u_u875) in (let dtb_u_u877 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u865) dtb_u_u867) dtb_u_u866)) in (let dtb_u_u879 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u877) dtb_u_u876) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u875))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u879))))))))

# 607 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u875 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u876 = ((B_dData_dList.v_map (fun (dtb_u_u881 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u881))))) dtb_u_u875) in (let dtb_u_u877 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u879 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u877) dtb_u_u876) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u875))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u879)))))

# 987 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__134) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__135)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u886 : string) -> (Obj.repr ((fun (dtb_u_u893 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u896 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u886) "VUNA_IFACE_WRITE") dtb_u_u893) in (let dtb_u_u898 = (dtb_u_u896 <> "0") in dtb_u_u898))))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u896 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u898 = (dtb_u_u896 <> "0") in dtb_u_u898)))

# 1105 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__138, dtb__139) -> (if ((B_dData_dList.v_memName (dtb__138).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__139) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__138).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__139) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1122 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__140) in (let h2 = (Driver_dIface.v_hashOfIface dtb__140) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__140); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__141) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u911 : string) -> (Obj.repr ((fun (dtb_u_u918 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u921 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u911) "VUNA_IFACE_SELFTEST") dtb_u_u918) in (let dtb_u_u923 = (dtb_u_u921 = "1") in dtb_u_u923))))))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u921 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u923 = (dtb_u_u921 = "1") in dtb_u_u923)))

# 935 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u925 : string) (dtb_u_u928 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u933 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u936 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u925) dtb_u_u933) in (let dtb_u_u938 = (if dtb_u_u936 then ((Driver_dIface.v_hashOfIface dtb_u_u928) = (Driver_dIface.v_miIfaceHashOf dtb_u_u928)) else true) in dtb_u_u938))))))

# 935 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u936 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u938 = (if dtb_u_u936 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u938)))

# 1116 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u940 : string) (dtb_u_u943 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u948 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u951 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u940) dtb_u_u948) in (let dtb_u_u953 = (if dtb_u_u951 then (v_ifaceSelfCheckGo dtb_u_u943) else true) in dtb_u_u953))))))

# 1116 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u951 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u953 = (if dtb_u_u951 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u953)))

# 1019 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u955 : string) (dtb_u_u956 : string) (dtb_u_u957 : string) (dtb_u_u958 : string) (dtb_u_u964 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u965 : Driver_dDt.t_CheckedPackage) (dtb_u_u966 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u967 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u964) = "") then (let dtb_u_u969 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u970 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u969)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u964)) then (let dtb_u_u972 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u972)))) else (Obj.repr ((fun (dtb_u_u978 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u981 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u955) dtb_u_u957) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u964)) dtb_u_u978) in (let dtb_u_u982 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u990 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u956) dtb_u_u978) in (let dtb_u_u996 = Obj.obj ((match dtb_u_u966 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u998) -> (let dtb_u_u1000 = dtb_u_u998 in (Obj.repr ((fun (dtb_u_u1001 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1000))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u955) dtb_u_u956) dtb_u_u957) dtb_u_u958) dtb_u_u964)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1002 = (dtb_u_u996 dtb_u_u978) in (let dtb_u_u1010 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u956) dtb_u_u978) in (let dtb_u_u1018 = (((((v_ownSourceInfos_u_udirect dtb_u_u955) dtb_u_u957) dtb_u_u964) dtb_u_u1002) dtb_u_u978) in (let dtb_u_u1026 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u956) dtb_u_u978) in (let dtb_u_u1027 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u964) dtb_u_u1002)) in (let dtb_u_u1028 = ((v_selfModsOf dtb_u_u964) dtb_u_u1002) in (let dtb_u_u1029 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u967) in (let dtb_u_u1030 = ((v_exportedOwnOf dtb_u_u964) dtb_u_u1028) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u964)) dtb_u_u1018) dtb_u_u1027) (dtb_u_u965).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u967) (dtb_u_u965).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u965).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u965).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u964)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1031) -> (let dtb_u_u1032 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1031))) else 0) in (let dtb_u_u1034 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1034))
  | Base_dDiag.C_Check_OkC (dtb_u_u1036) -> (let dtb_u_u1044 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u956) dtb_u_u978) in (let dtb_u_u1045 = ((v_missingNamesOf dtb_u_u1030) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1036)) in (let dtb_u_u1046 = ((B_dData_dList.v_filter (fun (dtb_u_u1091 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1091)) dtb_u_u1029)))) dtb_u_u1036) in (if ((B_dData_dList.v_length dtb_u_u1045) > 0) then (let dtb_u_u1047 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1028)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1030)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1036)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1045)])) else 0) in (let dtb_u_u1049 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1049)) else (let dtb_u_u1058 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u957) dtb_u_u1046) dtb_u_u978) in (if (B_dData_dBool.v_not dtb_u_u1058) then (let dtb_u_u1059 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1046)))) else 0) in (let dtb_u_u1061 = (Base_dDiag.C_Check_OkC (dtb_u_u1036)) in dtb_u_u1061)) else (let dtb_u_u1070 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u978) in (let dtb_u_u1078 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect dtb_u_u955) dtb_u_u957) dtb_u_u958) dtb_u_u964) dtb_u_u1028) dtb_u_u1046) dtb_u_u978) in (let dtb_u_u1086 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u956) dtb_u_u978) in (let dtb_u_u1087 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1078); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1036)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1028)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1010 - dtb_u_u990) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1026 - dtb_u_u1010) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1044 - dtb_u_u1026) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1086 - dtb_u_u1044) / 1000)); "ms"])) else 0) in (let dtb_u_u1089 = (Base_dDiag.C_Check_OkC (dtb_u_u1036)) in dtb_u_u1089)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1019 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u969 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u969) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u972 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u972) else (let dtb_u_u981 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u982 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u990 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u996 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u998) -> (let dtb_u_u1000 = dtb_u_u998 in (Obj.repr ((fun (dtb_u_u1001 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1000))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1002 = (dtb_u_u996 _u_ueffTok) in (let dtb_u_u1010 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1018 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1002) _u_ueffTok) in (let dtb_u_u1026 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1027 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1002)) in (let dtb_u_u1028 = ((v_selfModsOf ctx) dtb_u_u1002) in (let dtb_u_u1029 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u1030 = ((v_exportedOwnOf ctx) dtb_u_u1028) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1018) dtb_u_u1027) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1031) -> (let dtb_u_u1032 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1031))) else 0) in (let dtb_u_u1034 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1034))
  | Base_dDiag.C_Check_OkC (dtb_u_u1036) -> (let dtb_u_u1044 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1045 = ((v_missingNamesOf dtb_u_u1030) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1036)) in (let dtb_u_u1046 = ((B_dData_dList.v_filter (fun (dtb_u_u1091 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1091)) dtb_u_u1029)))) dtb_u_u1036) in (if ((B_dData_dList.v_length dtb_u_u1045) > 0) then (let dtb_u_u1047 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1028)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1030)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1036)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1045)])) else 0) in (let dtb_u_u1049 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1049)) else (let dtb_u_u1058 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1046) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1058) then (let dtb_u_u1059 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1046)))) else 0) in (let dtb_u_u1061 = (Base_dDiag.C_Check_OkC (dtb_u_u1036)) in dtb_u_u1061)) else (let dtb_u_u1070 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1078 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u1028) dtb_u_u1046) _u_ueffTok) in (let dtb_u_u1086 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1087 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1078); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1036)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1028)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1010 - dtb_u_u990) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1026 - dtb_u_u1010) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1044 - dtb_u_u1026) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1086 - dtb_u_u1044) / 1000)); "ms"])) else 0) in (let dtb_u_u1089 = (Base_dDiag.C_Check_OkC (dtb_u_u1036)) in dtb_u_u1089)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1013 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1101 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1102 : Driver_dDt.t_CheckedPackage) (dtb_u_u1103 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1104 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1109 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1112 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1094) dtb_u_u1109) in (if (B_dData_dBool.v_not dtb_u_u1112) then (let dtb_u_u1114 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1114) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1101) dtb_u_u1102) dtb_u_u1103) dtb_u_u1104)) dtb_u_u1109)))))))

# 1013 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1112 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1112) then (let dtb_u_u1114 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1114) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1119 : string) (dtb_u_u1125 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1126 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1127 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1128 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u1129 : string) -> (match dtb_u_u1128 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1130) -> (match dtb_u_u1130 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1131; B_dData_dPair.f_Pair_second = dtb_u_u1132 } -> (Obj.repr ((fun (dtb_u_u1137 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1140 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1119) dtb_u_u1125) dtb_u_u1132) dtb_u_u1126) dtb_u_u1127) dtb_u_u1137) in (match dtb_u_u1140 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1141) -> (let dtb_u_u1143 = (Base_dDiag.C_Check_ErrC (dtb_u_u1141)) in dtb_u_u1143)
  | Base_dDiag.C_Check_OkC (dtb_u_u1145) -> (let dtb_u_u1153 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1116) dtb_u_u1118) dtb_u_u1119) dtb_u_u1125) dtb_u_u1129) (Driver_dSplit.v_canonicalTopo dtb_u_u1131)) dtb_u_u1137) in (let dtb_u_u1155 = (match dtb_u_u1153 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1157) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1157))
  | Base_dDiag.C_Check_OkC (dtb_u_u1158) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1158; B_dData_dPair.f_Pair_second = (dtb_u_u1132).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1155))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1159) -> (let dtb_u_u1161 = (Base_dDiag.C_Check_ErrC (dtb_u_u1159)) in (Obj.repr ((fun (dtb_u_u1162 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1161))))
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1130) -> (match dtb_u_u1130 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1131; B_dData_dPair.f_Pair_second = dtb_u_u1132 } -> (let dtb_u_u1140 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1132) mc1) mc2) _u_ueffTok) in (match dtb_u_u1140 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1141) -> (let dtb_u_u1143 = (Base_dDiag.C_Check_ErrC (dtb_u_u1141)) in dtb_u_u1143)
  | Base_dDiag.C_Check_OkC (dtb_u_u1145) -> (let dtb_u_u1153 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1131)) _u_ueffTok) in (let dtb_u_u1155 = (match dtb_u_u1153 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1157) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1157))
  | Base_dDiag.C_Check_OkC (dtb_u_u1158) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1158; B_dData_dPair.f_Pair_second = (dtb_u_u1132).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1155))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1159) -> (let dtb_u_u1161 = (Base_dDiag.C_Check_ErrC (dtb_u_u1159)) in dtb_u_u1161)
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1163 : string) (dtb_u_u1164 : string) (dtb_u_u1165 : string) (dtb_u_u1166 : string) (dtb_u_u1167 : string) (dtb_u_u1174 : t_SplitInputs) (dtb_u_u1175 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1176 : string) (dtb_u_u1177 : bool) (dtb_u_u1178 : string) -> (Obj.repr ((fun (dtb_u_u1183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1186 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1163) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1175) dtb_u_u1174) dtb_u_u1183) in (let dtb_u_u1194 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1163) dtb_u_u1164) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1175) (dtb_u_u1174).f_SplitInputs_siDepIfaces) dtb_u_u1176) dtb_u_u1177) dtb_u_u1183) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1163) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1175) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1174).f_SplitInputs_siClosure))) dtb_u_u1186) dtb_u_u1194) dtb_u_u1178)) dtb_u_u1183)))))))

# 196 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1186 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1194 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1186) dtb_u_u1194) outDir)) _u_ueffTok))))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 236 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1211 : string) (dtb_u_u1212 : string) (dtb_u_u1213 : string) (dtb_u_u1214 : string) (dtb_u_u1215 : string) (dtb_u_u1222 : t_SplitInputs) (dtb_u_u1223 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1224 : string) (dtb_u_u1225 : bool) (dtb_u_u1226 : string) -> (Obj.repr ((fun (dtb_u_u1231 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1234 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1211) dtb_u_u1212) dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) (dtb_u_u1222).f_SplitInputs_siDepIfaces) dtb_u_u1224) dtb_u_u1225) dtb_u_u1231) in (let dtb_u_u1242 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u1211) dtb_u_u1212) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) dtb_u_u1224) dtb_u_u1225) dtb_u_u1231) in (let dtb_u_u1243 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1224)) else 0) in (let dtb_u_u1249 = Obj.obj ((let dtb_u_u1252 = ((((v_auditCompare "compile") dtb_u_u1224) (v_splitSignatureOf dtb_u_u1234)) (v_splitSignatureOf dtb_u_u1242)) in (Obj.repr ((fun (dtb_u_u1253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1252))))) in (let dtb_u_u1254 = (dtb_u_u1249 dtb_u_u1231) in (match dtb_u_u1254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1255) -> (let dtb_u_u1257 = (Base_dDiag.C_Check_ErrC (dtb_u_u1255)) in dtb_u_u1257)
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u1211) dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1223) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1222).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1234) dtb_u_u1226)) dtb_u_u1231)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 236 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1234 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1242 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1243 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1249 = Obj.obj ((let dtb_u_u1252 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1234)) (v_splitSignatureOf dtb_u_u1242)) in (Obj.repr ((fun (dtb_u_u1253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1252))))) in (let dtb_u_u1254 = (dtb_u_u1249 _u_ueffTok) in (match dtb_u_u1254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1255) -> (let dtb_u_u1257 = (Base_dDiag.C_Check_ErrC (dtb_u_u1255)) in dtb_u_u1257)
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1234) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1260 : string) (dtb_u_u1261 : string) (dtb_u_u1262 : string) (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1271 : t_SplitInputs) (dtb_u_u1272 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1273 : string) (dtb_u_u1274 : bool) (dtb_u_u1275 : string) -> (Obj.repr ((fun (dtb_u_u1280 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1283 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1263) dtb_u_u1280) in (if dtb_u_u1283 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u1260) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1264) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1275)) dtb_u_u1280) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u1260) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1264) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1275)) dtb_u_u1280)))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1283 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1283 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1009 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1009 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1154 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1307 : string) (dtb_u_u1308 : string) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1316 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1317 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1318 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1319 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1324 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1325 = Obj.obj (dtb_u_u1319) in (let dtb_u_u1327 = (dtb_u_u1325 dtb_u_u1324) in (match dtb_u_u1327 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1328) -> (let dtb_u_u1330 = (Base_dDiag.C_Check_ErrC (dtb_u_u1328)) in dtb_u_u1330)
  | Base_dDiag.C_Check_OkC (dtb_u_u1332) -> (let dtb_u_u1340 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1307) dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1316) (B_dData_dPair.v_secondOf dtb_u_u1332)) dtb_u_u1317) dtb_u_u1318) dtb_u_u1324) in (match dtb_u_u1340 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1341) -> (let dtb_u_u1343 = (Base_dDiag.C_Check_ErrC (dtb_u_u1341)) in dtb_u_u1343)
  | Base_dDiag.C_Check_OkC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1332); B_dData_dPair.f_Pair_second = dtb_u_u1345 })) in dtb_u_u1347)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1154 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1325 = Obj.obj (checked) in (let dtb_u_u1327 = (dtb_u_u1325 _u_ueffTok) in (match dtb_u_u1327 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1328) -> (let dtb_u_u1330 = (Base_dDiag.C_Check_ErrC (dtb_u_u1328)) in dtb_u_u1330)
  | Base_dDiag.C_Check_OkC (dtb_u_u1332) -> (let dtb_u_u1340 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u1332)) pre) clean) _u_ueffTok) in (match dtb_u_u1340 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1341) -> (let dtb_u_u1343 = (Base_dDiag.C_Check_ErrC (dtb_u_u1341)) in dtb_u_u1343)
  | Base_dDiag.C_Check_OkC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1332); B_dData_dPair.f_Pair_second = dtb_u_u1345 })) in dtb_u_u1347)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 721 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1361 : string) (dtb_u_u1362 : string) (dtb_u_u1363 : string) (dtb_u_u1364 : string) (dtb_u_u1370 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1371 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1372 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1380 = ((((((v_shadowClosureMods_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1364) dtb_u_u1370) dtb_u_u1377) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1364) dtb_u_u1370) dtb_u_u1380) (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1361) dtb_u_u1363) dtb_u_u1364) dtb_u_u1370) dtb_u_u1371))) dtb_u_u1377)))))))

# 721 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1372 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1380 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1380) (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target))) _u_ueffTok))))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1381 : string) (dtb_u_u1382 : string) (dtb_u_u1383 : string) (dtb_u_u1388 : bool) (dtb_u_u1389 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1390 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1388 then (let dtb_u_u1392 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1393 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1392)))) else (Obj.repr ((fun (dtb_u_u1398 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1401 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1381) dtb_u_u1382) dtb_u_u1383) dtb_u_u1389) dtb_u_u1390) dtb_u_u1398) in (let dtb_u_u1403 = (match dtb_u_u1401 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1405) -> dtb_u_u1405
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1403)))))))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1392 = B_dData_dList.C_List_Nil in dtb_u_u1392) else (let dtb_u_u1401 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1403 = (match dtb_u_u1401 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1405) -> dtb_u_u1405
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1403))))

# 75 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1406 : string) (dtb_u_u1407 : string) (dtb_u_u1408 : string) (dtb_u_u1409 : string) (dtb_u_u1415 : int) (dtb_u_u1416 : bool) (dtb_u_u1417 : bool) (dtb_u_u1418 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1419 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1416) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1418)) in (Obj.repr ((fun (dtb_u_u1424 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1427 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1406) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1418)) dtb_u_u1424) in (if dtb_u_u1427 then (let dtb_u_u1435 = (((((((((v_checkUncachedAt_u_udirect dtb_u_u1406) dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) dtb_u_u1415) dtb_u_u1417) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1418)))) dtb_u_u1424) in (let dtb_u_u1436 = dtb_u_u1435 in (match dtb_u_u1436 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1437) -> (match dtb_u_u1437 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1438; B_dData_dPair.f_Pair_second = dtb_u_u1439 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1418) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1441 = (Base_dDiag.C_Check_OkC (dtb_u_u1438)) in dtb_u_u1441)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1443) -> (let dtb_u_u1451 = ((v_elabFullRequested_u_udirect dtb_u_u1408) dtb_u_u1424) in (let dtb_u_u1452 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1443) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1439)) in (if (if (B_dData_dBool.v_not dtb_u_u1451) then dtb_u_u1452 else false) then (let dtb_u_u1453 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1443)))) else 0) in (let dtb_u_u1455 = (Base_dDiag.C_Check_OkC (dtb_u_u1438)) in dtb_u_u1455)) else (let dtb_u_u1464 = (((((((((v_checkUncachedAt_u_udirect dtb_u_u1406) dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) dtb_u_u1415) false) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1443))) dtb_u_u1424) in (let dtb_u_u1465 = dtb_u_u1464 in (match dtb_u_u1465 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1466) -> (match dtb_u_u1466 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1467; B_dData_dPair.f_Pair_second = dtb_u_u1468 } -> (let dtb_u_u1470 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1438) dtb_u_u1467))) in dtb_u_u1470)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1472) -> (let dtb_u_u1474 = (Base_dDiag.C_Check_ErrC (dtb_u_u1472)) in dtb_u_u1474)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1476) -> (let dtb_u_u1478 = (Base_dDiag.C_Check_ErrC (dtb_u_u1476)) in dtb_u_u1478)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1418) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1481 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1418) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1418)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1418)) in dtb_u_u1481)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1483) -> (let dtb_u_u1491 = (((((((((v_checkUncachedAt_u_udirect dtb_u_u1406) dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) dtb_u_u1415) dtb_u_u1417) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1483))) dtb_u_u1424) in (let dtb_u_u1492 = dtb_u_u1491 in (match dtb_u_u1492 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1493) -> (match dtb_u_u1493 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1494; B_dData_dPair.f_Pair_second = dtb_u_u1495 } -> (let dtb_u_u1497 = (Base_dDiag.C_Check_OkC (dtb_u_u1494)) in dtb_u_u1497)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1499) -> (let dtb_u_u1501 = (Base_dDiag.C_Check_ErrC (dtb_u_u1499)) in dtb_u_u1501)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 514 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1503 : string) (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1506 : string) (dtb_u_u1512 : int) (dtb_u_u1513 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1514 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1513).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1516 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1517 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1516))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1518) -> (Obj.repr ((fun (dtb_u_u1523 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1526 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1503) dtb_u_u1504) dtb_u_u1505) dtb_u_u1506) dtb_u_u1512) dtb_u_u1513) dtb_u_u1514) dtb_u_u1523) in (match dtb_u_u1526 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1527 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1529 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1529))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> (let dtb_u_u1533 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1531))) in dtb_u_u1533)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 578 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1535 : string) (dtb_u_u1536 : string) (dtb_u_u1537 : string) (dtb_u_u1538 : string) (dtb_u_u1544 : int) (dtb_u_u1545 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1546 : string) -> (if (dtb_u_u1544 <= 0) then (let dtb_u_u1548 = false in (Obj.repr ((fun (dtb_u_u1549 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1548)))) else (match ((v_findDepPackage dtb_u_u1546) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1545)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1551 = false in (Obj.repr ((fun (dtb_u_u1552 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1551))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1553) -> (let dtb_u_u1554 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1546)) else 0) in (Obj.repr ((fun (dtb_u_u1559 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1562 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1559) in (let dtb_u_u1570 = (((((((((v_checkPackageAt_u_udirect dtb_u_u1535) dtb_u_u1536) dtb_u_u1537) dtb_u_u1538) (dtb_u_u1544 - 1)) false) false) dtb_u_u1553) dtb_u_u1559) in (let dtb_u_u1572 = (match dtb_u_u1570 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1574) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1572)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 596 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1576 : string) (dtb_u_u1577 : string) (dtb_u_u1578 : string) (dtb_u_u1579 : string) (dtb_u_u1585 : int) (dtb_u_u1586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1587 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1588 : string) -> (Obj.repr ((fun (dtb_u_u1593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1596 = ((((((v_probeRequired_u_udirect dtb_u_u1576) dtb_u_u1578) dtb_u_u1586) dtb_u_u1587) dtb_u_u1588) dtb_u_u1593) in (match dtb_u_u1596 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1597) -> (let dtb_u_u1599 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1597)) in dtb_u_u1599)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1608 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u1576) dtb_u_u1577) dtb_u_u1578) dtb_u_u1579) dtb_u_u1585) dtb_u_u1586) dtb_u_u1588) dtb_u_u1593) in (if dtb_u_u1608 then ((Obj.magic (((((v_probeRequired dtb_u_u1576) dtb_u_u1578) dtb_u_u1586) dtb_u_u1587) dtb_u_u1588)) dtb_u_u1593) else (let dtb_u_u1610 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1610)))
  | _ -> failwith "DT: impossible branch"
))))))
# 616 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1612 : string) (dtb_u_u1613 : string) (dtb_u_u1614 : string) (dtb_u_u1615 : string) (dtb_u_u1621 : int) (dtb_u_u1622 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1623 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1624 : string B_dData_dList.t_List) (dtb_u_u1625 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u1624 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1626, dtb_u_u1627) -> (Obj.repr ((fun (dtb_u_u1632 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1635 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1612) dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1626) dtb_u_u1632) in (match dtb_u_u1635 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1637 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1637)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1639) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u1612) dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1627) ((B_dData_dList.v_append dtb_u_u1625) dtb_u_u1639))) dtb_u_u1632)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1625) then (let dtb_u_u1640 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1642 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1643 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1642))))) else (let dtb_u_u1645 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1625)) in (Obj.repr ((fun (dtb_u_u1646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1645)))))
  | _ -> failwith "DT: impossible branch"
))
# 657 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 669 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1659 : string) (dtb_u_u1660 : string) (dtb_u_u1661 : string) (dtb_u_u1662 : string) (dtb_u_u1668 : int) (dtb_u_u1669 : bool) (dtb_u_u1670 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1671 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1676 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1679 = ((v_elabFullRequested_u_udirect dtb_u_u1661) dtb_u_u1676) in (if dtb_u_u1679 then ((Obj.magic ((((((v_fullCheckTarget dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1662) dtb_u_u1670) dtb_u_u1671)) dtb_u_u1676) else (let dtb_u_u1687 = ((((((v_summaryClosureMods_u_udirect dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1662) dtb_u_u1670) dtb_u_u1676) in (let dtb_u_u1695 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1661) dtb_u_u1676) in (if dtb_u_u1695 then ((Obj.magic (((((((((v_auditCheckAt dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1662) dtb_u_u1668) dtb_u_u1669) dtb_u_u1670) dtb_u_u1687) dtb_u_u1671)) dtb_u_u1676) else (let dtb_u_u1703 = ((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1662) dtb_u_u1668) dtb_u_u1669) dtb_u_u1670) dtb_u_u1687) dtb_u_u1671) dtb_u_u1676) in (let dtb_u_u1711 = (((((((v_cleanForWrite_u_udirect dtb_u_u1659) dtb_u_u1661) dtb_u_u1662) dtb_u_u1669) dtb_u_u1670) dtb_u_u1687) dtb_u_u1676) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1662) dtb_u_u1670) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1687))) dtb_u_u1711) (let dtb_u_u1713 = dtb_u_u1703 in (Obj.repr ((fun (dtb_u_u1714 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1713)))))) dtb_u_u1676))))))))))))
# 689 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1715 : string) (dtb_u_u1716 : string) (dtb_u_u1717 : string) (dtb_u_u1718 : string) (dtb_u_u1724 : int) (dtb_u_u1725 : bool) (dtb_u_u1726 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1727 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1728 : Driver_dDt.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1733 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1736 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1715) dtb_u_u1716) dtb_u_u1717) dtb_u_u1718) dtb_u_u1724) dtb_u_u1726) dtb_u_u1727) dtb_u_u1733) in (match dtb_u_u1736 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1737 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts dtb_u_u1715) dtb_u_u1717) dtb_u_u1718) dtb_u_u1726) dtb_u_u1728)) dtb_u_u1733))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1738) -> (let dtb_u_u1746 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1715) dtb_u_u1717) dtb_u_u1718) dtb_u_u1726) dtb_u_u1727) dtb_u_u1733) in (match dtb_u_u1746 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1747) -> (let dtb_u_u1748 = (if dtb_u_u1725 then B_dData_dList.C_List_Nil else dtb_u_u1747) in (let dtb_u_u1749 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1726)))) else 0) in (let dtb_u_u1750 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1748)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts dtb_u_u1715) dtb_u_u1717) dtb_u_u1718) dtb_u_u1726) dtb_u_u1728) dtb_u_u1738) dtb_u_u1748)) dtb_u_u1733))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1751 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1726)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts dtb_u_u1715) dtb_u_u1717) dtb_u_u1718) dtb_u_u1726) dtb_u_u1728) dtb_u_u1738)) dtb_u_u1733))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 731 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u1752 : string) (dtb_u_u1753 : string) (dtb_u_u1754 : string) (dtb_u_u1755 : string) (dtb_u_u1761 : int) (dtb_u_u1762 : bool) (dtb_u_u1763 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1764 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1765 : Driver_dDt.t_CheckTarget) -> (let dtb_u_u1766 = (Driver_dDt.v_targetSubject dtb_u_u1765) in (let dtb_u_u1767 = (Driver_dDt.v_targetSubjectKind dtb_u_u1765) in (let dtb_u_u1768 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1767; " entry="; dtb_u_u1766])) else 0) in (Obj.repr ((fun (dtb_u_u1773 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1776 = ((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1752) dtb_u_u1753) dtb_u_u1754) dtb_u_u1755) dtb_u_u1761) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1765) dtb_u_u1773) in (let dtb_u_u1784 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect dtb_u_u1752) dtb_u_u1754) dtb_u_u1755) dtb_u_u1763) dtb_u_u1765) dtb_u_u1773) in (let dtb_u_u1790 = Obj.obj ((let dtb_u_u1793 = ((((v_auditCompare dtb_u_u1767) dtb_u_u1766) (v_checkSignatureOf dtb_u_u1776)) (v_checkSignatureOf dtb_u_u1784)) in (Obj.repr ((fun (dtb_u_u1794 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1793))))) in (let dtb_u_u1795 = (dtb_u_u1790 dtb_u_u1773) in (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (let dtb_u_u1798 = (Base_dDiag.C_Check_ErrC (dtb_u_u1796)) in dtb_u_u1798)
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (let dtb_u_u1808 = (((((((v_cleanForWrite_u_udirect dtb_u_u1752) dtb_u_u1754) dtb_u_u1755) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1773) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u1752) dtb_u_u1753) dtb_u_u1754) dtb_u_u1755) dtb_u_u1763) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1764))) dtb_u_u1808) (let dtb_u_u1810 = dtb_u_u1776 in (Obj.repr ((fun (dtb_u_u1811 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1810)))))) dtb_u_u1773))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 75 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1419 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1427 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1427 then (let dtb_u_u1435 = (((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) _u_ueffTok) in (let dtb_u_u1436 = dtb_u_u1435 in (match dtb_u_u1436 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1437) -> (match dtb_u_u1437 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1438; B_dData_dPair.f_Pair_second = dtb_u_u1439 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1441 = (Base_dDiag.C_Check_OkC (dtb_u_u1438)) in dtb_u_u1441)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1443) -> (let dtb_u_u1451 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1452 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1443) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1439)) in (if (if (B_dData_dBool.v_not dtb_u_u1451) then dtb_u_u1452 else false) then (let dtb_u_u1453 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1443)))) else 0) in (let dtb_u_u1455 = (Base_dDiag.C_Check_OkC (dtb_u_u1438)) in dtb_u_u1455)) else (let dtb_u_u1464 = (((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1443))) _u_ueffTok) in (let dtb_u_u1465 = dtb_u_u1464 in (match dtb_u_u1465 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1466) -> (match dtb_u_u1466 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1467; B_dData_dPair.f_Pair_second = dtb_u_u1468 } -> (let dtb_u_u1470 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u1438) dtb_u_u1467))) in dtb_u_u1470)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1472) -> (let dtb_u_u1474 = (Base_dDiag.C_Check_ErrC (dtb_u_u1472)) in dtb_u_u1474)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1476) -> (let dtb_u_u1478 = (Base_dDiag.C_Check_ErrC (dtb_u_u1476)) in dtb_u_u1478)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1481 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1481)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1483) -> (let dtb_u_u1491 = (((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u1419) (Driver_dDt.C_CheckTarget_TargetModules (dtb_u_u1483))) _u_ueffTok) in (let dtb_u_u1492 = dtb_u_u1491 in (match dtb_u_u1492 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1493) -> (match dtb_u_u1493 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1494; B_dData_dPair.f_Pair_second = dtb_u_u1495 } -> (let dtb_u_u1497 = (Base_dDiag.C_Check_OkC (dtb_u_u1494)) in dtb_u_u1497)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1499) -> (let dtb_u_u1501 = (Base_dDiag.C_Check_ErrC (dtb_u_u1499)) in dtb_u_u1501)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 514 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1516 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1516)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1518) -> (let dtb_u_u1526 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1526 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1527 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1529 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1529))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> (let dtb_u_u1533 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u1531))) in dtb_u_u1533)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 578 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1548 = false in dtb_u_u1548) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1551 = false in dtb_u_u1551)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1553) -> (let dtb_u_u1554 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1562 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1570 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u1553) _u_ueffTok) in (let dtb_u_u1572 = (match dtb_u_u1570 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1574) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1572))))
  | _ -> failwith "DT: impossible branch"
)))
# 596 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1596 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1596 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1597) -> (let dtb_u_u1599 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1597)) in dtb_u_u1599)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1608 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1608 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u1610 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1610)))
  | _ -> failwith "DT: impossible branch"
)))
# 616 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1626, dtb_u_u1627) -> (let dtb_u_u1635 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u1626) _u_ueffTok) in (match dtb_u_u1635 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1637 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1637)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1639) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u1627) ((B_dData_dList.v_append mc4) dtb_u_u1639))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u1640 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1642 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1642)) else (let dtb_u_u1645 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u1645))
  | _ -> failwith "DT: impossible branch"
))
# 657 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 669 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1679 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1679 then ((Obj.magic ((((((v_fullCheckTarget nFs) nClock) nEnv) nProcess) ctx) target)) _u_ueffTok) else (let dtb_u_u1687 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1695 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1695 then ((Obj.magic (((((((((v_auditCheckAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u1687) target)) _u_ueffTok) else (let dtb_u_u1703 = ((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u1687) target) _u_ueffTok) in (let dtb_u_u1711 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u1687) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1687))) dtb_u_u1711) (let dtb_u_u1713 = dtb_u_u1703 in (Obj.repr ((fun (dtb_u_u1714 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1713)))))) _u_ueffTok)))))))))
# 689 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1736 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1736 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1737 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1738) -> (let dtb_u_u1746 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u1746 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1747) -> (let dtb_u_u1748 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u1747) in (let dtb_u_u1749 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u1750 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1748)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckTargetIncrementalParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1738) dtb_u_u1748)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1751 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckTargetWithIfacesParts nFs) nEnv) nProcess) ctx) target) dtb_u_u1738)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 731 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1766 = (Driver_dDt.v_targetSubject target) in (let dtb_u_u1767 = (Driver_dDt.v_targetSubjectKind target) in (let dtb_u_u1768 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u1767; " entry="; dtb_u_u1766])) else 0) in (let dtb_u_u1776 = ((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u1784 = ((((((Driver_dDt.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u1790 = Obj.obj ((let dtb_u_u1793 = ((((v_auditCompare dtb_u_u1767) dtb_u_u1766) (v_checkSignatureOf dtb_u_u1776)) (v_checkSignatureOf dtb_u_u1784)) in (Obj.repr ((fun (dtb_u_u1794 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1793))))) in (let dtb_u_u1795 = (dtb_u_u1790 _u_ueffTok) in (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (let dtb_u_u1798 = (Base_dDiag.C_Check_ErrC (dtb_u_u1796)) in dtb_u_u1798)
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (let dtb_u_u1808 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u1808) (let dtb_u_u1810 = dtb_u_u1776 in (Obj.repr ((fun (dtb_u_u1811 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1810)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 503 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u1830 : string) (dtb_u_u1831 : string) (dtb_u_u1832 : string) (dtb_u_u1833 : string) (dtb_u_u1839 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1844 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1847 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1830) dtb_u_u1831) dtb_u_u1832) dtb_u_u1833) dtb_u_u1839) dtb_u_u1844) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u1830) dtb_u_u1831) dtb_u_u1832) dtb_u_u1833) dtb_u_u1839) dtb_u_u1847)) dtb_u_u1844))))))

# 503 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1847 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1847)) _u_ueffTok)))

# 1186 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u1848 : string) (dtb_u_u1849 : string) (dtb_u_u1850 : string) (dtb_u_u1851 : string) (dtb_u_u1857 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1862 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1865 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1857) dtb_u_u1862) in (let dtb_u_u1873 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1857) dtb_u_u1865) dtb_u_u1862) in (let dtb_u_u1875 = { f_SplitInputs_siClosure = dtb_u_u1865; f_SplitInputs_siDepIfaces = dtb_u_u1873 } in dtb_u_u1875)))))))

# 1186 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1865 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1873 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1865) _u_ueffTok) in (let dtb_u_u1875 = { f_SplitInputs_siClosure = dtb_u_u1865; f_SplitInputs_siDepIfaces = dtb_u_u1873 } in dtb_u_u1875))))

# 153 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u1877 : string) (dtb_u_u1878 : string) (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1888 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1889 : string) (dtb_u_u1890 : bool) (dtb_u_u1891 : string) -> (Obj.repr ((fun (dtb_u_u1896 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1899 = ((((((v_splitInputsOf_u_udirect dtb_u_u1877) dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1888) dtb_u_u1896) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u1877) dtb_u_u1878) dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1899) dtb_u_u1888) dtb_u_u1889) dtb_u_u1890) dtb_u_u1891)) dtb_u_u1896))))))

# 153 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1899 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1899) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1182 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__293; f_SplitInputs_siDepIfaces = dtb__294 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 1183 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__295; f_SplitInputs_siDepIfaces = dtb__296 } -> dtb__296
  | _ -> failwith "DT: impossible branch"
))
