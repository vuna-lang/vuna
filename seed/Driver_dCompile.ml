open Vuna_runtime
type t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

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

# 492 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u335 : string) (dtb_u_u336 : string) (dtb_u_u340 : string) -> (Obj.repr ((fun (dtb_u_u345 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u346 = Obj.obj ((let dtb_u_u349 = (dtb_u_u340 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u350 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u349))))) in (let dtb_u_u351 = (dtb_u_u346 dtb_u_u345) in (let dtb_u_u359 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u335) dtb_u_u351) dtb_u_u345) in (let dtb_u_u365 = Obj.obj ((if dtb_u_u359 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u335) dtb_u_u351) else (let dtb_u_u368 = "" in (Obj.repr ((fun (dtb_u_u369 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u368)))))) in (let dtb_u_u370 = (dtb_u_u365 dtb_u_u345) in (let dtb_u_u378 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u335) dtb_u_u336) dtb_u_u345) in (let dtb_u_u380 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u370)); "|"; dtb_u_u378; "|"])) in dtb_u_u380)))))))))))

# 492 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u346 = Obj.obj ((let dtb_u_u349 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u350 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u349))))) in (let dtb_u_u351 = (dtb_u_u346 _u_ueffTok) in (let dtb_u_u359 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u351) _u_ueffTok) in (let dtb_u_u365 = Obj.obj ((if dtb_u_u359 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u351) else (let dtb_u_u368 = "" in (Obj.repr ((fun (dtb_u_u369 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u368)))))) in (let dtb_u_u370 = (dtb_u_u365 _u_ueffTok) in (let dtb_u_u378 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u380 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u370)); "|"; dtb_u_u378; "|"])) in dtb_u_u380))))))))

# 501 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u382 : string) (dtb_u_u383 : string) (dtb_u_u387 : Frontend_dPackages_dPkg.t_PackageContext) -> ((Base_dWalk.v_mapEff (fun (dtb_u_u388 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u393 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u396 = ((((v_rootEnvHashOf_u_udirect dtb_u_u382) dtb_u_u383) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u388)) dtb_u_u393) in (let dtb_u_u398 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u388); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u388); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u388)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u396); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u388) } in dtb_u_u398))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u387)))

# 501 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u388 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u393 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u396 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u388)) dtb_u_u393) in (let dtb_u_u398 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u388); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u388); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u388)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u396); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u388) } in dtb_u_u398))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 518 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u400 : string) (dtb_u_u401 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) (dtb_u_u409 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u414 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u417 = ((((v_rootPkgTableEff_u_udirect dtb_u_u400) dtb_u_u402) dtb_u_u409) dtb_u_u414) in (let dtb_u_u425 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u400) dtb_u_u401) dtb_u_u402) dtb_u_u403) dtb_u_u409) dtb_u_u417) dtb_u_u414) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff dtb_u_u400) dtb_u_u402) dtb_u_u409) dtb_u_u425)) dtb_u_u414)))))))

# 518 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u417 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u425 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u417) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u425)) _u_ueffTok))))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 528 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 558 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 568 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 571 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 574 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 577 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((B_dData_dList.v_memName (dtb__68).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__69) mc1) else ((v_distinctPkgs dtb__69) (B_dData_dList.C_List__x58__x58_ ((dtb__68).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u444 : string) (dtb_u_u445 : string) (dtb_u_u449 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u450 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u450 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u451, dtb_u_u452) -> (Obj.repr ((fun (dtb_u_u457 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u460 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u444) dtb_u_u445) dtb_u_u449) dtb_u_u451) dtb_u_u457) in (let dtb_u_u468 = (((((v_probePairs_u_udirect dtb_u_u444) dtb_u_u445) dtb_u_u449) dtb_u_u452) dtb_u_u457) in (match dtb_u_u460 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u476 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u457) in (let dtb_u_u478 = dtb_u_u468 in dtb_u_u478))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u480) -> (let dtb_u_u488 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u457) in (let dtb_u_u490 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u451; B_dData_dPair.f_Pair_second = dtb_u_u480 }, dtb_u_u468)) in dtb_u_u490))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u493 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u494 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u493))))
  | _ -> failwith "DT: impossible branch"
))
# 583 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u451, dtb_u_u452) -> (let dtb_u_u460 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u451) _u_ueffTok) in (let dtb_u_u468 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u452) _u_ueffTok) in (match dtb_u_u460 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u476 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u478 = dtb_u_u468 in dtb_u_u478))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u480) -> (let dtb_u_u488 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u490 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u451; B_dData_dPair.f_Pair_second = dtb_u_u480 }, dtb_u_u468)) in dtb_u_u490))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u493 = B_dData_dList.C_List_Nil in dtb_u_u493)
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__81) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__81)) else ((v_findDepPackage mc0) dtb__82))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (if ((B_dData_dList.v_memName dtb__83) dtb__84) then true else (v_duplicateNamesOf dtb__84))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 680 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__85) = mc0) then (dtb__85).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__86))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__87; Frontend_dAst.f_Import_importIsQualified = dtb__88; Frontend_dAst.f_Import_importAlias = dtb__89; Frontend_dAst.f_Import_importRef = dtb__90 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u513 : string) (dtb_u_u516 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u517 : string) (dtb_u_u518 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u523 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u526 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u513) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u516)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u516)) dtb_u_u517) dtb_u_u518) dtb_u_u523) in (let dtb_u_u528 = (match dtb_u_u526 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u530) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u518)
  | Base_dDiag.C_Check_OkC (dtb_u_u531) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u518) dtb_u_u531))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u528))))))

# 711 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u526 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u528 = (match dtb_u_u526 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u530) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u531) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u531))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u528)))

# 696 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u532 : string) (dtb_u_u533 : string) (dtb_u_u534 : string) (dtb_u_u539 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u540 : string) (dtb_u_u541 : string) -> (Obj.repr ((fun (dtb_u_u546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u549 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u532) dtb_u_u540) dtb_u_u541) dtb_u_u546) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = B_dData_dList.C_List_Nil in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = (B_dData_dPair.v_firstOf dtb_u_u554) in (let dtb_u_u556 = (dtb_u_u555).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u557 = (dtb_u_u555).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u558 = dtb_u_u556 in (match dtb_u_u558 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u532) dtb_u_u539) "") dtb_u_u557)) dtb_u_u546)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u559) -> (match dtb_u_u559 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u560; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u561; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u562; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u563; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u564; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u565; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u566 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u532) dtb_u_u539) dtb_u_u560) dtb_u_u557)) dtb_u_u546)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 696 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u549 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = B_dData_dList.C_List_Nil in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = (B_dData_dPair.v_firstOf dtb_u_u554) in (let dtb_u_u556 = (dtb_u_u555).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u557 = (dtb_u_u555).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u558 = dtb_u_u556 in (match dtb_u_u558 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u557)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u559) -> (match dtb_u_u559 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u560; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u561; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u562; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u563; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u564; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u565; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u566 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u560) dtb_u_u557)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 726 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u567 : string) -> (Obj.repr ((fun (dtb_u_u574 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u577 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u567) "VUNA_IFACE_TOOL") dtb_u_u574) in (let dtb_u_u579 = (dtb_u_u577 <> "0") in dtb_u_u579))))))

# 726 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u577 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u579 = (dtb_u_u577 <> "0") in dtb_u_u579)))

# 737 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 740 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 734 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 743 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 747 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 781 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u590 : string) (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u593 : string) (dtb_u_u599 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u599).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u600) -> (let dtb_u_u602 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u603 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u602))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u590) dtb_u_u591) dtb_u_u592) dtb_u_u593) dtb_u_u599)
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u600) -> (let dtb_u_u602 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u602)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u604 : string) (dtb_u_u607 : string) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u604) dtb_u_u607) dtb_u_u612) in (let dtb_u_u621 = Obj.obj ((((fun dtb_u_u625 dtb_u_u626 -> (Obj.repr ((fun (dtb_u_u627 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u628 = Obj.obj (dtb_u_u626) in (dtb_u_u625 (dtb_u_u628 dtb_u_u627))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u604) dtb_u_u607))) in (let dtb_u_u629 = (dtb_u_u621 dtb_u_u612) in (let dtb_u_u635 = Obj.obj ((((fun dtb_u_u639 dtb_u_u640 -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u642 = Obj.obj (dtb_u_u640) in (dtb_u_u639 (dtb_u_u642 dtb_u_u641))))))) (fun (dtb_u_u643 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u643))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u604) dtb_u_u607))) in (let dtb_u_u644 = (dtb_u_u635 dtb_u_u612) in (let dtb_u_u646 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u607; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u615); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u629; Driver_dIface.f_SourceInfo_siSize = dtb_u_u644 } in dtb_u_u646))))))))))

# 812 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u615 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u621 = Obj.obj ((((fun dtb_u_u625 dtb_u_u626 -> (Obj.repr ((fun (dtb_u_u627 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u628 = Obj.obj (dtb_u_u626) in (dtb_u_u625 (dtb_u_u628 dtb_u_u627))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u629 = (dtb_u_u621 _u_ueffTok) in (let dtb_u_u635 = Obj.obj ((((fun dtb_u_u639 dtb_u_u640 -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u642 = Obj.obj (dtb_u_u640) in (dtb_u_u639 (dtb_u_u642 dtb_u_u641))))))) (fun (dtb_u_u643 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u643))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u644 = (dtb_u_u635 _u_ueffTok) in (let dtb_u_u646 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u615); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u629; Driver_dIface.f_SourceInfo_siSize = dtb_u_u644 } in dtb_u_u646)))))))

# 820 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u648 : string) -> (Obj.repr ((fun (dtb_u_u655 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u658 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u648) dtb_u_u655) in (let dtb_u_u660 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u658 / 1000000) in dtb_u_u660))))))

# 820 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u658 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u660 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u658 / 1000000) in dtb_u_u660)))

# 828 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u662 : string) (dtb_u_u665 : int) (dtb_u_u666 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u667 = (Driver_dIface.v_siPathOf dtb_u_u666) in (Obj.repr ((fun (dtb_u_u672 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u675 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u662) dtb_u_u667) dtb_u_u672) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u675) false) then (let dtb_u_u677 = false in dtb_u_u677) else (let dtb_u_u684 = Obj.obj ((((fun dtb_u_u688 dtb_u_u689 -> (Obj.repr ((fun (dtb_u_u690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u691 = Obj.obj (dtb_u_u689) in (dtb_u_u688 (dtb_u_u691 dtb_u_u690))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u662) dtb_u_u667))) in (let dtb_u_u692 = (dtb_u_u684 dtb_u_u672) in (let dtb_u_u698 = Obj.obj ((((fun dtb_u_u702 dtb_u_u703 -> (Obj.repr ((fun (dtb_u_u704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u705 = Obj.obj (dtb_u_u703) in (dtb_u_u702 (dtb_u_u705 dtb_u_u704))))))) (fun (dtb_u_u706 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u706))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u662) dtb_u_u667))) in (let dtb_u_u707 = (dtb_u_u698 dtb_u_u672) in (if (if (if (dtb_u_u692 = (Driver_dIface.v_siMtimeOf dtb_u_u666)) then (dtb_u_u707 = (Driver_dIface.v_siSizeOf dtb_u_u666)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u666) + v_mtimeSafetyWindowSec) <= dtb_u_u665) else false) then (let dtb_u_u709 = true in dtb_u_u709) else (let dtb_u_u718 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u662) dtb_u_u667) dtb_u_u672) in (let dtb_u_u720 = ((Driver_dIface.v_payloadDigest dtb_u_u718) = (Driver_dIface.v_siHashOf dtb_u_u666)) in dtb_u_u720))))))))))))))

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u667 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u675 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u667) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u675) false) then (let dtb_u_u677 = false in dtb_u_u677) else (let dtb_u_u684 = Obj.obj ((((fun dtb_u_u688 dtb_u_u689 -> (Obj.repr ((fun (dtb_u_u690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u691 = Obj.obj (dtb_u_u689) in (dtb_u_u688 (dtb_u_u691 dtb_u_u690))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u667))) in (let dtb_u_u692 = (dtb_u_u684 _u_ueffTok) in (let dtb_u_u698 = Obj.obj ((((fun dtb_u_u702 dtb_u_u703 -> (Obj.repr ((fun (dtb_u_u704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u705 = Obj.obj (dtb_u_u703) in (dtb_u_u702 (dtb_u_u705 dtb_u_u704))))))) (fun (dtb_u_u706 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u706))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u667))) in (let dtb_u_u707 = (dtb_u_u698 _u_ueffTok) in (if (if (if (dtb_u_u692 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u707 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u709 = true in dtb_u_u709) else (let dtb_u_u718 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u667) _u_ueffTok) in (let dtb_u_u720 = ((Driver_dIface.v_payloadDigest dtb_u_u718) = (Driver_dIface.v_siHashOf si)) in dtb_u_u720)))))))))))

# 853 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u722 : string) (dtb_u_u725 : int) (dtb_u_u726 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u726 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u727, dtb_u_u728) -> (Obj.repr ((fun (dtb_u_u733 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u736 = ((((v_sourceFresh_u_udirect dtb_u_u722) dtb_u_u725) dtb_u_u727) dtb_u_u733) in (if dtb_u_u736 then ((Obj.magic (((v_toolSessionFresh dtb_u_u722) dtb_u_u725) dtb_u_u728)) dtb_u_u733) else (let dtb_u_u738 = false in dtb_u_u738))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u741 = true in (Obj.repr ((fun (dtb_u_u742 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u741))))
  | _ -> failwith "DT: impossible branch"
))
# 853 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u727, dtb_u_u728) -> (let dtb_u_u736 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u727) _u_ueffTok) in (if dtb_u_u736 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u728)) _u_ueffTok) else (let dtb_u_u738 = false in dtb_u_u738)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u741 = true in dtb_u_u741)
  | _ -> failwith "DT: impossible branch"
))

# 902 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u743 : string) (dtb_u_u746 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u751 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u752 = Obj.obj ((((fun dtb_u_u756 dtb_u_u757 -> (Obj.repr ((fun (dtb_u_u758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u759 = Obj.obj (dtb_u_u757) in (dtb_u_u756 (dtb_u_u759 dtb_u_u758))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u743) (dtb_u_u746).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u760 = (dtb_u_u752 dtb_u_u751) in (let dtb_u_u766 = Obj.obj ((((fun dtb_u_u770 dtb_u_u771 -> (Obj.repr ((fun (dtb_u_u772 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u773 = Obj.obj (dtb_u_u771) in (dtb_u_u770 (dtb_u_u773 dtb_u_u772))))))) (fun (dtb_u_u774 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u774))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u743) (dtb_u_u746).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u775 = (dtb_u_u766 dtb_u_u751) in (let dtb_u_u777 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u746).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u746).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u760; Driver_dIface.f_SourceInfo_siSize = dtb_u_u775 } in dtb_u_u777)))))))))

# 902 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u752 = Obj.obj ((((fun dtb_u_u756 dtb_u_u757 -> (Obj.repr ((fun (dtb_u_u758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u759 = Obj.obj (dtb_u_u757) in (dtb_u_u756 (dtb_u_u759 dtb_u_u758))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u760 = (dtb_u_u752 _u_ueffTok) in (let dtb_u_u766 = Obj.obj ((((fun dtb_u_u770 dtb_u_u771 -> (Obj.repr ((fun (dtb_u_u772 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u773 = Obj.obj (dtb_u_u771) in (dtb_u_u770 (dtb_u_u773 dtb_u_u772))))))) (fun (dtb_u_u774 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u774))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u775 = (dtb_u_u766 _u_ueffTok) in (let dtb_u_u777 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u760; Driver_dIface.f_SourceInfo_siSize = dtb_u_u775 } in dtb_u_u777))))))

# 927 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__140)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1132 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u784 : string) -> (Obj.repr ((fun (dtb_u_u791 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u794 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u784) "VUNA_ELAB_FULL") dtb_u_u791) in (let dtb_u_u796 = (dtb_u_u794 = "1") in dtb_u_u796))))))

# 1132 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u794 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u796 = (dtb_u_u794 = "1") in dtb_u_u796)))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u798 : string) -> (Obj.repr ((fun (dtb_u_u805 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u808 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u798) "VUNA_IFACE_AUDIT") dtb_u_u805) in (let dtb_u_u810 = (dtb_u_u808 = "1") in dtb_u_u810))))))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u808 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u810 = (dtb_u_u808 = "1") in dtb_u_u810)))

# 1152 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__145) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__145))
  | Base_dDiag.C_Check_OkC (dtb__146) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1158 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__147) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__147))
  | Base_dDiag.C_Check_OkC (dtb__148) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__148)))
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__150) B_dData_dList.C_List_Nil) then dtb__149 else (String.concat "" [dtb__149; "\n"; (v_joinLines dtb__150)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1189 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u825 : string) (dtb_u_u826 : string) (dtb_u_u827 : string) (dtb_u_u832 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u833 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u832).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u838 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u841 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u825) dtb_u_u826) dtb_u_u827) dtb_u_u832) dtb_u_u838) in (let dtb_u_u849 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u825) dtb_u_u826) dtb_u_u838) in (let dtb_u_u851 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u833); "|"; dtb_u_u849; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u841))])) in dtb_u_u851))))))))

# 1189 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u833 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u841 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u849 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u851 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u833); "|"; dtb_u_u849; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u841))])) in dtb_u_u851)))))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u853 : string) (dtb_u_u854 : string) (dtb_u_u855 : string) (dtb_u_u860 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u865 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u868 = (((((v_packageEnvHash_u_udirect dtb_u_u853) dtb_u_u854) dtb_u_u855) dtb_u_u860) dtb_u_u865) in (let dtb_u_u869 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u860); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u860); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u860)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u868); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u860) } in (let dtb_u_u889 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u877 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u885 = (((((v_packageEnvHash_u_udirect dtb_u_u853) dtb_u_u854) dtb_u_u855) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u877)) dtb_u_u882) in (let dtb_u_u887 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u877); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u877); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u877)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u885); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u877) } in dtb_u_u887))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u860)) dtb_u_u865) in (let dtb_u_u891 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u869, dtb_u_u889)) in dtb_u_u891))))))))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u868 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u869 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u868); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u889 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u877 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u885 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u877)) dtb_u_u882) in (let dtb_u_u887 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u877); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u877); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u877)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u885); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u877) } in dtb_u_u887))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u891 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u869, dtb_u_u889)) in dtb_u_u891)))))

# 436 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u893 : string) (dtb_u_u894 : string) (dtb_u_u895 : string) (dtb_u_u896 : string) (dtb_u_u902 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u907 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u910 = (((((v_pkgTableEff_u_udirect dtb_u_u893) dtb_u_u895) dtb_u_u896) dtb_u_u902) dtb_u_u907) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u893) dtb_u_u894) dtb_u_u895) dtb_u_u896) dtb_u_u902) dtb_u_u910)) dtb_u_u907))))))

# 436 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u910 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u910)) _u_ueffTok)))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u911 : string) (dtb_u_u912 : string) (dtb_u_u913 : string) (dtb_u_u914 : string) (dtb_u_u920 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u920).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u922 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u923 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u922))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u924) -> (((((v_ifaceModsEff dtb_u_u911) dtb_u_u912) dtb_u_u913) dtb_u_u914) dtb_u_u920)
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u922 = B_dData_dList.C_List_Nil in dtb_u_u922)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u924) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u925 : string) (dtb_u_u926 : string) (dtb_u_u927 : string) (dtb_u_u928 : string) (dtb_u_u934 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u939 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u942 = ((((((v_ifaceModsEff_u_udirect dtb_u_u925) dtb_u_u926) dtb_u_u927) dtb_u_u928) dtb_u_u934) dtb_u_u939) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff dtb_u_u925) dtb_u_u927) dtb_u_u934) dtb_u_u942)) dtb_u_u939))))))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u942 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u942)) _u_ueffTok)))

# 750 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u943 : string) (dtb_u_u944 : string) (dtb_u_u945 : string) (dtb_u_u946 : string) (dtb_u_u952 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u953 : string) (dtb_u_u954 : string) -> (Obj.repr ((fun (dtb_u_u959 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u962 = ((v_toolEnabled_u_udirect dtb_u_u945) dtb_u_u959) in (if dtb_u_u962 then (let dtb_u_u970 = ((((((v_ifaceModsEff_u_udirect dtb_u_u943) dtb_u_u944) dtb_u_u945) dtb_u_u946) dtb_u_u952) dtb_u_u959) in (let dtb_u_u978 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u943) dtb_u_u945) dtb_u_u946) dtb_u_u952) dtb_u_u953) dtb_u_u954) dtb_u_u959) in (let dtb_u_u979 = ((v_importClosureOf dtb_u_u970) dtb_u_u978) in (let dtb_u_u980 = (((v_toolDepModsOf dtb_u_u952) dtb_u_u970) dtb_u_u979) in (let dtb_u_u981 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u980)))) else 0) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff dtb_u_u943) dtb_u_u945) dtb_u_u952) dtb_u_u980)) dtb_u_u959)))))) else (let dtb_u_u983 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u983)))))))

# 750 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u962 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u962 then (let dtb_u_u970 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u978 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u979 = ((v_importClosureOf dtb_u_u970) dtb_u_u978) in (let dtb_u_u980 = (((v_toolDepModsOf ctx) dtb_u_u970) dtb_u_u979) in (let dtb_u_u981 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u980)))) else 0) in ((Obj.magic ((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u980)) _u_ueffTok)))))) else (let dtb_u_u983 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u983))))

# 768 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 768 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 861 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u996 : string) (dtb_u_u997 : string) (dtb_u_u998 : string) (dtb_u_u999 : string) (dtb_u_u1005 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1006 : t_ToolContext) (dtb_u_u1007 : string) (dtb_u_u1008 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1013 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1016 = ((((((v_ifaceModsEff_u_udirect dtb_u_u996) dtb_u_u997) dtb_u_u998) dtb_u_u999) dtb_u_u1005) dtb_u_u1013) in (let dtb_u_u1024 = (((((v_toolImportNamesOf_u_udirect dtb_u_u996) dtb_u_u1005) dtb_u_u1007) dtb_u_u1008) dtb_u_u1013) in (let dtb_u_u1026 = ((v_importClosureOf dtb_u_u1016) dtb_u_u1024) in dtb_u_u1026)))))))

# 861 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1016 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1024 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1026 = ((v_importClosureOf dtb_u_u1016) dtb_u_u1024) in dtb_u_u1026))))

# 870 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1028 : string) (dtb_u_u1029 : string) (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1037 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1038 : string) (dtb_u_u1039 : string) -> (Obj.repr ((fun (dtb_u_u1044 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1047 = ((v_toolEnabled_u_udirect dtb_u_u1030) dtb_u_u1044) in (if dtb_u_u1047 then (let dtb_u_u1055 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1044) in (let dtb_u_u1063 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1028) dtb_u_u1029) dtb_u_u1030) dtb_u_u1031) dtb_u_u1037) dtb_u_u1044) in (let dtb_u_u1071 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1028) dtb_u_u1030) dtb_u_u1031) dtb_u_u1037) dtb_u_u1038) dtb_u_u1039) dtb_u_u1044) in (let dtb_u_u1072 = ((v_importClosureOf dtb_u_u1063) dtb_u_u1071) in (let dtb_u_u1073 = (((v_toolDepModsOf dtb_u_u1037) dtb_u_u1063) dtb_u_u1072) in (let dtb_u_u1074 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1073) in (let dtb_u_u1075 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u1037) dtb_u_u1063)) in (let dtb_u_u1076 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1073)))) else 0) in (let dtb_u_u1084 = (((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff_u_udirect dtb_u_u1028) dtb_u_u1030) dtb_u_u1037) dtb_u_u1073) dtb_u_u1044) in (match dtb_u_u1084 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1092 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1044) in (let dtb_u_u1094 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1094))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1096) -> (let dtb_u_u1104 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1044) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1028)) dtb_u_u1073) dtb_u_u1044) in (let dtb_u_u1114 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1096; f_ToolContext_tcDepHashes = dtb_u_u1074; f_ToolContext_tcNeeded = dtb_u_u1072; f_ToolContext_tcOwnNames = dtb_u_u1075; f_ToolContext_tcStats = dtb_u_u1112 })) in dtb_u_u1114)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1123 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1044) in (let dtb_u_u1125 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1125))))))))

# 870 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1047 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1047 then (let dtb_u_u1055 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1063 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1071 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1072 = ((v_importClosureOf dtb_u_u1063) dtb_u_u1071) in (let dtb_u_u1073 = (((v_toolDepModsOf ctx) dtb_u_u1063) dtb_u_u1072) in (let dtb_u_u1074 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1073) in (let dtb_u_u1075 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1063)) in (let dtb_u_u1076 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1073)))) else 0) in (let dtb_u_u1084 = (((((Driver_dCompile_dIfaceStore.v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1073) _u_ueffTok) in (match dtb_u_u1084 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1092 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1094 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1094))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1096) -> (let dtb_u_u1104 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1073) _u_ueffTok) in (let dtb_u_u1114 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1096; f_ToolContext_tcDepHashes = dtb_u_u1074; f_ToolContext_tcNeeded = dtb_u_u1072; f_ToolContext_tcOwnNames = dtb_u_u1075; f_ToolContext_tcStats = dtb_u_u1112 })) in dtb_u_u1114)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1123 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1125 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1125)))))

# 1016 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1127 : string) (dtb_u_u1128 : string) (dtb_u_u1129 : string) (dtb_u_u1130 : string) (dtb_u_u1136 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1137 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1136) = "") then (let dtb_u_u1139 = 0 in (Obj.repr ((fun (dtb_u_u1140 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1139)))) else (Obj.repr ((fun (dtb_u_u1145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1148 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1127) dtb_u_u1128) dtb_u_u1129) dtb_u_u1130) dtb_u_u1136) dtb_u_u1145) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1137)) dtb_u_u1148) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1150 = 0 in dtb_u_u1150)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1152) -> (let dtb_u_u1160 = ((((Driver_dCompile_dIfaceStore.v_ownIfaceDirEff_u_udirect dtb_u_u1127) dtb_u_u1129) dtb_u_u1136) dtb_u_u1145) in (let dtb_u_u1168 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1127) (Base_dStore.v_storeObjectTag "module-iface")) Driver_dCompile_dIfaceStore.v_ifaceObjectCodec) (String.concat "" [dtb_u_u1160; "/"; (dtb_u_u1152).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1137))) dtb_u_u1145) in (let dtb_u_u1176 = ((((((Driver_dCompile_dIfaceStore.v_writeCoreObjectEff_u_udirect dtb_u_u1127) dtb_u_u1129) dtb_u_u1136) dtb_u_u1152) dtb_u_u1137) dtb_u_u1145) in (let dtb_u_u1178 = 0 in dtb_u_u1178))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1016 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1139 = 0 in dtb_u_u1139) else (let dtb_u_u1148 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1148) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1150 = 0 in dtb_u_u1150)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1152) -> (let dtb_u_u1160 = ((((Driver_dCompile_dIfaceStore.v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1168 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) Driver_dCompile_dIfaceStore.v_ifaceObjectCodec) (String.concat "" [dtb_u_u1160; "/"; (dtb_u_u1152).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u1176 = ((((((Driver_dCompile_dIfaceStore.v_writeCoreObjectEff_u_udirect nFs) nEnv) ctx) dtb_u_u1152) mi) _u_ueffTok) in (let dtb_u_u1178 = 0 in dtb_u_u1178))))
  | _ -> failwith "DT: impossible branch"
))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u1180 : string) (dtb_u_u1181 : string) (dtb_u_u1182 : string) (dtb_u_u1183 : string) (dtb_u_u1189 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1190 : t_ToolContext) (dtb_u_u1191 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1192 : Driver_dDt.t_CheckedPackage) (dtb_u_u1193 : string) (dtb_u_u1194 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1195 = (v_ifaceLocNorm dtb_u_u1189) in (let dtb_u_u1196 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1189)) dtb_u_u1194) (dtb_u_u1190).f_ToolContext_tcDepHashes) (dtb_u_u1192).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1191) (dtb_u_u1192).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1192).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1195) dtb_u_u1193) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (let dtb_u_u1199 = (Base_dDiag.C_Check_ErrC (dtb_u_u1197)) in (Obj.repr ((fun (dtb_u_u1200 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1199))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1201) -> (Obj.repr ((fun (dtb_u_u1206 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1209 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1180) dtb_u_u1181) dtb_u_u1182) dtb_u_u1183) dtb_u_u1189) dtb_u_u1201) dtb_u_u1206) in (let dtb_u_u1211 = (Base_dDiag.C_Check_OkC (dtb_u_u1201)) in dtb_u_u1211)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1195 = (v_ifaceLocNorm ctx) in (let dtb_u_u1196 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1195) name) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (let dtb_u_u1199 = (Base_dDiag.C_Check_ErrC (dtb_u_u1197)) in dtb_u_u1199)
  | Base_dDiag.C_Check_OkC (dtb_u_u1201) -> (let dtb_u_u1209 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1201) _u_ueffTok) in (let dtb_u_u1211 = (Base_dDiag.C_Check_OkC (dtb_u_u1201)) in dtb_u_u1211))
  | _ -> failwith "DT: impossible branch"
))))

# 1178 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u1213 : string) (dtb_u_u1214 : string) (dtb_u_u1215 : string) (dtb_u_u1216 : string) (dtb_u_u1222 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1230 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1213) dtb_u_u1214) dtb_u_u1215) dtb_u_u1216) dtb_u_u1222) dtb_u_u1227) in (let dtb_u_u1232 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1222) dtb_u_u1230)) in dtb_u_u1232))))))

# 1178 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1230 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1232 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1230)) in dtb_u_u1232)))

# 1215 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1234 : string) (dtb_u_u1235 : string) (dtb_u_u1236 : string) (dtb_u_u1241 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1242 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1247 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1250 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect dtb_u_u1234) dtb_u_u1235) dtb_u_u1241) dtb_u_u1242) dtb_u_u1247) in (let dtb_u_u1252 = { B_dData_dPair.f_Pair_first = dtb_u_u1242; B_dData_dPair.f_Pair_second = dtb_u_u1250 } in dtb_u_u1252))))))

# 1215 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1250 = (((((Driver_dCompile_dIfaceStore.v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1252 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1250 } in dtb_u_u1252)))

# 1241 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (match (B_dData_dPair.v_secondOf dtb__212) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__213)
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (B_dData_dList.C_List__x58__x58_ (dtb__214, (v_readIfaces dtb__213)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1259 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__215, dtb__216) -> (if ((B_dData_dString.v_startsWith (dtb__215 ^ ".")) mc1) then true else ((v_fromDirty dtb__216) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1254 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (if ((v_fromDirty mc0) (dtb__217).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__218))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1251 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1266 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1275 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1228 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1277 : string) (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1285 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1290 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1293 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1277) dtb_u_u1278) dtb_u_u1279) dtb_u_u1284)) ((v_selfModsOf dtb_u_u1284) dtb_u_u1285)) dtb_u_u1290) in (let dtb_u_u1294 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u1284) dtb_u_u1285)) in (let dtb_u_u1295 = (v_readIfaces dtb_u_u1293) in (let dtb_u_u1296 = ((B_dData_dList.v_filter (fun (dtb_u_u1301 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1301) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1295))))) dtb_u_u1294) in (let dtb_u_u1297 = ((v_collectClean dtb_u_u1296) dtb_u_u1295) in (let dtb_u_u1299 = (if ((B_dData_dList.v_length dtb_u_u1297) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1297))) in dtb_u_u1299))))))))))

# 1228 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1293 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1294 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1295 = (v_readIfaces dtb_u_u1293) in (let dtb_u_u1296 = ((B_dData_dList.v_filter (fun (dtb_u_u1301 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1301) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1295))))) dtb_u_u1294) in (let dtb_u_u1297 = ((v_collectClean dtb_u_u1296) dtb_u_u1295) in (let dtb_u_u1299 = (if ((B_dData_dList.v_length dtb_u_u1297) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1297))) in dtb_u_u1299)))))))

# 224 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1302 : string) (dtb_u_u1303 : string) (dtb_u_u1304 : string) (dtb_u_u1305 : string) (dtb_u_u1311 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1312 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1317 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1320 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1302) dtb_u_u1304) dtb_u_u1305) dtb_u_u1311) (dtb_u_u1312).f_SplitInputs_siClosure) dtb_u_u1317) in (let dtb_u_u1322 = (match dtb_u_u1320 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1324) -> dtb_u_u1324
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1322))))))

# 224 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1320 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1322 = (match dtb_u_u1320 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1324) -> dtb_u_u1324
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1322)))

# 1221 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u1325 : string) (dtb_u_u1326 : string) (dtb_u_u1327 : string) (dtb_u_u1328 : string) (dtb_u_u1334 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1342 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1325) dtb_u_u1326) dtb_u_u1327) dtb_u_u1328) dtb_u_u1334) dtb_u_u1339) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u1325) dtb_u_u1327) dtb_u_u1328) dtb_u_u1334) dtb_u_u1342)) dtb_u_u1339))))))

# 1221 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1342 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u1342)) _u_ueffTok)))

# 1287 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1346 : string) (dtb_u_u1352 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1357 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1360 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1346) dtb_u_u1352) dtb_u_u1357) in (let dtb_u_u1368 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1343) dtb_u_u1345) dtb_u_u1346) dtb_u_u1352)) ((v_selfModsOf dtb_u_u1352) dtb_u_u1360)) dtb_u_u1357) in (let dtb_u_u1369 = ((v_selfModsOf dtb_u_u1352) dtb_u_u1360) in (let dtb_u_u1370 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1369) in (let dtb_u_u1371 = (v_readIfaces dtb_u_u1368) in (let dtb_u_u1372 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1371) in (let dtb_u_u1373 = ((B_dData_dList.v_filter (fun (dtb_u_u1387 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1387) dtb_u_u1372)))) dtb_u_u1370) in (let dtb_u_u1374 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1371) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1371) in (let dtb_u_u1375 = ((B_dData_dList.v_filter (fun (dtb_u_u1386 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1386) dtb_u_u1373)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1386) dtb_u_u1374)) else false))) dtb_u_u1370) in (let dtb_u_u1376 = ((B_dData_dList.v_filter (fun (dtb_u_u1385 : string) -> ((B_dData_dList.v_memName dtb_u_u1385) dtb_u_u1374))) dtb_u_u1370) in (let dtb_u_u1377 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1352) in (let dtb_u_u1378 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1382 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1382)); " hit"]))) dtb_u_u1375)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1383 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1383)); " stale:no-iface"]))) dtb_u_u1373)) ((B_dData_dList.v_map (fun (dtb_u_u1384 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1384)); " stale:reexport-dirty"]))) dtb_u_u1376))) in (let dtb_u_u1380 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1378) in dtb_u_u1380)))))))))))))))))

# 1287 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1360 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1368 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1360)) _u_ueffTok) in (let dtb_u_u1369 = ((v_selfModsOf ctx) dtb_u_u1360) in (let dtb_u_u1370 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1369) in (let dtb_u_u1371 = (v_readIfaces dtb_u_u1368) in (let dtb_u_u1372 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1371) in (let dtb_u_u1373 = ((B_dData_dList.v_filter (fun (dtb_u_u1387 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1387) dtb_u_u1372)))) dtb_u_u1370) in (let dtb_u_u1374 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1371) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1371) in (let dtb_u_u1375 = ((B_dData_dList.v_filter (fun (dtb_u_u1386 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1386) dtb_u_u1373)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1386) dtb_u_u1374)) else false))) dtb_u_u1370) in (let dtb_u_u1376 = ((B_dData_dList.v_filter (fun (dtb_u_u1385 : string) -> ((B_dData_dList.v_memName dtb_u_u1385) dtb_u_u1374))) dtb_u_u1370) in (let dtb_u_u1377 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1378 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1382 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1382)); " hit"]))) dtb_u_u1375)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1383 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1383)); " stale:no-iface"]))) dtb_u_u1373)) ((B_dData_dList.v_map (fun (dtb_u_u1384 : string) -> (String.concat "" ["explain "; dtb_u_u1377; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1384)); " stale:reexport-dirty"]))) dtb_u_u1376))) in (let dtb_u_u1380 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1378) in dtb_u_u1380))))))))))))))

# 1305 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1305 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1309 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1309 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1315 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u1407 : string) (dtb_u_u1408 : string) (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1416 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1421 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1424 = ((((((v_ownCleanInfo_u_udirect dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) dtb_u_u1410) dtb_u_u1416) dtb_u_u1421) in (let dtb_u_u1426 = (match dtb_u_u1424 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1428) -> dtb_u_u1428
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1426))))))

# 1315 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1424 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1426 = (match dtb_u_u1424 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1428) -> dtb_u_u1428
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1426)))

# 1034 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u1429 : string) (dtb_u_u1430 : string) (dtb_u_u1431 : string) (dtb_u_u1432 : string) (dtb_u_u1438 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1439 : Driver_dDt.t_CheckedPackage) (dtb_u_u1440 : string) (dtb_u_u1441 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u1446 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1449 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u1429) dtb_u_u1430) dtb_u_u1431) dtb_u_u1432) dtb_u_u1438) dtb_u_u1446) in (let dtb_u_u1457 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u1429) dtb_u_u1430) dtb_u_u1431) dtb_u_u1432) dtb_u_u1438) dtb_u_u1446) in (let dtb_u_u1458 = (v_ifaceLocNorm dtb_u_u1438) in (let dtb_u_u1459 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1438)) dtb_u_u1441) dtb_u_u1457) (dtb_u_u1439).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1449) (dtb_u_u1439).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1439).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1458) dtb_u_u1440) in (match dtb_u_u1459 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1460) -> (let dtb_u_u1462 = (Base_dDiag.C_Check_ErrC (dtb_u_u1460)) in dtb_u_u1462)
  | Base_dDiag.C_Check_OkC (dtb_u_u1464) -> (let dtb_u_u1472 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1429) dtb_u_u1430) dtb_u_u1431) dtb_u_u1432) dtb_u_u1438) dtb_u_u1464) dtb_u_u1446) in (let dtb_u_u1474 = (Base_dDiag.C_Check_OkC (dtb_u_u1464)) in dtb_u_u1474))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1034 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1449 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1457 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1458 = (v_ifaceLocNorm ctx) in (let dtb_u_u1459 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u1457) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1449) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1458) name) in (match dtb_u_u1459 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1460) -> (let dtb_u_u1462 = (Base_dDiag.C_Check_ErrC (dtb_u_u1460)) in dtb_u_u1462)
  | Base_dDiag.C_Check_OkC (dtb_u_u1464) -> (let dtb_u_u1472 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1464) _u_ueffTok) in (let dtb_u_u1474 = (Base_dDiag.C_Check_OkC (dtb_u_u1464)) in dtb_u_u1474))
  | _ -> failwith "DT: impossible branch"
))))))

# 1347 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (if ((Driver_dIface.v_miNameOf dtb__241) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__241))) else ((v_cleanHashOf dtb__242) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1334 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__243, dtb__244) -> (match dtb__243 with
  | { B_dData_dPair.f_Pair_first = dtb__245; B_dData_dPair.f_Pair_second = dtb__246 } -> (if (dtb__246 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__244) else (match ((B_dData_dList.v_lookupPair dtb__245) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (if (dtb__247 = dtb__246) then (((v_moduleDepsOk mc0) mc1) dtb__244) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__245) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (if (dtb__248 = dtb__246) then (((v_moduleDepsOk mc0) mc1) dtb__244) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 983 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__249, dtb__250) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__249)) then ((((v_cleanPass mc0) dtb__250) (B_dData_dList.C_List__x58__x58_ (dtb__249, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__249, mc3))) else (let p = ((((v_cleanPass mc0) dtb__250) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__249, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__251; B_dData_dPair.f_Pair_second = dtb__252 } -> (match dtb__251 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__252)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__252) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__252)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__251) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__252)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1367 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1509 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1517 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1505) (dtb_u_u1509).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u1514) in (let dtb_u_u1523 = Obj.obj ((((fun dtb_u_u1527 dtb_u_u1528 -> (Obj.repr ((fun (dtb_u_u1529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1530 = Obj.obj (dtb_u_u1528) in (dtb_u_u1527 (dtb_u_u1530 dtb_u_u1529))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1504) dtb_u_u1517))) in (let dtb_u_u1531 = (dtb_u_u1523 dtb_u_u1514) in (let dtb_u_u1537 = Obj.obj ((((fun dtb_u_u1541 dtb_u_u1542 -> (Obj.repr ((fun (dtb_u_u1543 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1544 = Obj.obj (dtb_u_u1542) in (dtb_u_u1541 (dtb_u_u1544 dtb_u_u1543))))))) (fun (dtb_u_u1545 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1545))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1504) dtb_u_u1517))) in (let dtb_u_u1546 = (dtb_u_u1537 dtb_u_u1514) in (let dtb_u_u1548 = { B_dData_dPair.f_Pair_first = (dtb_u_u1509).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1517; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1509).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1531; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1546 } } in dtb_u_u1548))))))))))

# 1367 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1517 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1523 = Obj.obj ((((fun dtb_u_u1527 dtb_u_u1528 -> (Obj.repr ((fun (dtb_u_u1529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1530 = Obj.obj (dtb_u_u1528) in (dtb_u_u1527 (dtb_u_u1530 dtb_u_u1529))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1517))) in (let dtb_u_u1531 = (dtb_u_u1523 _u_ueffTok) in (let dtb_u_u1537 = Obj.obj ((((fun dtb_u_u1541 dtb_u_u1542 -> (Obj.repr ((fun (dtb_u_u1543 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1544 = Obj.obj (dtb_u_u1542) in (dtb_u_u1541 (dtb_u_u1544 dtb_u_u1543))))))) (fun (dtb_u_u1545 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1545))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1517))) in (let dtb_u_u1546 = (dtb_u_u1537 _u_ueffTok) in (let dtb_u_u1548 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1517; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1531; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1546 } } in dtb_u_u1548)))))))

# 1364 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1364 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1382 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> true
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1559 : string) (dtb_u_u1560 : string) (dtb_u_u1561 : string) (dtb_u_u1562 : string) (dtb_u_u1568 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1568) = "") then (let dtb_u_u1570 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1571 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1570)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1568)) then (let dtb_u_u1573 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1574 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1573)))) else (Obj.repr ((fun (dtb_u_u1579 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1582 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1559) dtb_u_u1560) dtb_u_u1561) dtb_u_u1562) dtb_u_u1568) dtb_u_u1579) in (let dtb_u_u1584 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1582)) in dtb_u_u1584))))))))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1570 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1570) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1573 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1573) else (let dtb_u_u1582 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1584 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1582)) in dtb_u_u1584)))))

# 1389 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 671 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__264)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 635 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1593 : string) (dtb_u_u1594 : string) (dtb_u_u1598 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1599 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1600 : string) -> (Obj.repr ((fun (dtb_u_u1605 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1608 = (((((v_probePairs_u_udirect dtb_u_u1593) dtb_u_u1594) dtb_u_u1598) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1600)) dtb_u_u1599)) dtb_u_u1605) in (let dtb_u_u1609 = ((B_dData_dList.v_map (fun (dtb_u_u1614 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u1614))))) dtb_u_u1608) in (let dtb_u_u1610 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1598) dtb_u_u1600) dtb_u_u1599)) in (let dtb_u_u1612 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1610) dtb_u_u1609) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1608))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1612))))))))

# 635 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1608 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1609 = ((B_dData_dList.v_map (fun (dtb_u_u1614 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u1614))))) dtb_u_u1608) in (let dtb_u_u1610 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1612 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1610) dtb_u_u1609) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1608))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1612)))))

# 1398 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__267) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__268)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1412 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1619 : string) -> (Obj.repr ((fun (dtb_u_u1626 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1629 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1619) "VUNA_IFACE_WRITE") dtb_u_u1626) in (let dtb_u_u1631 = (dtb_u_u1629 <> "0") in dtb_u_u1631))))))

# 1412 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1629 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1631 = (dtb_u_u1629 <> "0") in dtb_u_u1631)))

# 1516 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> (if ((B_dData_dList.v_memName (dtb__271).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__272) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__271).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__272) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1533 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__273) in (let h2 = (Driver_dIface.v_hashOfIface dtb__273) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__273); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__274) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1553 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1644 : string) -> (Obj.repr ((fun (dtb_u_u1651 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1654 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1644) "VUNA_IFACE_SELFTEST") dtb_u_u1651) in (let dtb_u_u1656 = (dtb_u_u1654 = "1") in dtb_u_u1656))))))

# 1553 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1654 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1656 = (dtb_u_u1654 = "1") in dtb_u_u1656)))

# 1328 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1658 : string) (dtb_u_u1661 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u1666 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1669 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1658) dtb_u_u1666) in (let dtb_u_u1671 = (if dtb_u_u1669 then ((Driver_dIface.v_hashOfIface dtb_u_u1661) = (Driver_dIface.v_miIfaceHashOf dtb_u_u1661)) else true) in dtb_u_u1671))))))

# 1328 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u1669 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1671 = (if dtb_u_u1669 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u1671)))

# 946 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u1673 : string) (dtb_u_u1674 : string) (dtb_u_u1678 : int) (dtb_u_u1679 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1680 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u1679 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1681, dtb_u_u1682) -> (Obj.repr ((fun (dtb_u_u1687 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1690 = (((v_payloadSelfOk_u_udirect dtb_u_u1674) dtb_u_u1681) dtb_u_u1687) in (let dtb_u_u1691 = (if dtb_u_u1690 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u1681))) else 0)) in (let dtb_u_u1699 = ((((v_sourceFresh_u_udirect dtb_u_u1673) dtb_u_u1678) (Driver_dIface.v_miSourceOf dtb_u_u1681)) dtb_u_u1687) in (let dtb_u_u1700 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u1681)) in (let dtb_u_u1701 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u1681)) in (let dtb_u_u1702 = (if (if (if dtb_u_u1699 then dtb_u_u1700 else false) then dtb_u_u1690 else false) then (B_dData_dBool.v_not dtb_u_u1701) else false) in (let dtb_u_u1703 = (if dtb_u_u1690 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u1704 = (if dtb_u_u1699 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u1705 = (if dtb_u_u1700 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u1706 = (if dtb_u_u1701 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u1673) dtb_u_u1674) dtb_u_u1678) dtb_u_u1682) (if dtb_u_u1702 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u1681, dtb_u_u1680)) else dtb_u_u1680))) dtb_u_u1687))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1708 = (B_dData_dList.v_reverse dtb_u_u1680) in (Obj.repr ((fun (dtb_u_u1709 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1708))))
  | _ -> failwith "DT: impossible branch"
))
# 946 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1681, dtb_u_u1682) -> (let dtb_u_u1690 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u1681) _u_ueffTok) in (let dtb_u_u1691 = (if dtb_u_u1690 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u1681))) else 0)) in (let dtb_u_u1699 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u1681)) _u_ueffTok) in (let dtb_u_u1700 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u1681)) in (let dtb_u_u1701 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u1681)) in (let dtb_u_u1702 = (if (if (if dtb_u_u1699 then dtb_u_u1700 else false) then dtb_u_u1690 else false) then (B_dData_dBool.v_not dtb_u_u1701) else false) in (let dtb_u_u1703 = (if dtb_u_u1690 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u1704 = (if dtb_u_u1699 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u1705 = (if dtb_u_u1700 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u1706 = (if dtb_u_u1701 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u1682) (if dtb_u_u1702 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u1681, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1708 = (B_dData_dList.v_reverse mc2) in dtb_u_u1708)
  | _ -> failwith "DT: impossible branch"
))

# 940 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u1710 : string) (dtb_u_u1711 : string) (dtb_u_u1715 : int) (dtb_u_u1716 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u1717 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1718 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1723 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1726 = ((((((v_cleanSelfOk_u_udirect dtb_u_u1710) dtb_u_u1711) dtb_u_u1715) dtb_u_u1717) B_dData_dList.C_List_Nil) dtb_u_u1723) in (let dtb_u_u1728 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u1726) + 1)) dtb_u_u1716) dtb_u_u1726) dtb_u_u1718) in dtb_u_u1728))))))

# 940 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1726 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1728 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u1726) + 1)) depTbl) dtb_u_u1726) cleanRev) in dtb_u_u1728)))

# 912 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u1730 : string) (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1739 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1740 : t_ToolContext) (dtb_u_u1741 : int) (dtb_u_u1742 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1743 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1748 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1751 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1739) dtb_u_u1748) in (let dtb_u_u1752 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u1743) dtb_u_u1742)) ((v_selfModsOf dtb_u_u1739) dtb_u_u1751)) in (let dtb_u_u1753 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u1752)) in (let dtb_u_u1761 = (((((Driver_dCompile_dIfaceStore.v_readIfaceListPartialEff_u_udirect dtb_u_u1730) dtb_u_u1732) dtb_u_u1739) dtb_u_u1752) dtb_u_u1748) in (let dtb_u_u1762 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u1761)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u1730) dtb_u_u1732) dtb_u_u1741) (dtb_u_u1740).f_ToolContext_tcDepHashes) dtb_u_u1761) B_dData_dList.C_List_Nil)) dtb_u_u1748))))))))))

# 912 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1751 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1752 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u1751)) in (let dtb_u_u1753 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u1752)) in (let dtb_u_u1761 = (((((Driver_dCompile_dIfaceStore.v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u1752) _u_ueffTok) in (let dtb_u_u1762 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u1761)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u1761) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 1527 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1763 : string) (dtb_u_u1766 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1771 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1774 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1763) dtb_u_u1771) in (let dtb_u_u1776 = (if dtb_u_u1774 then (v_ifaceSelfCheckGo dtb_u_u1766) else true) in dtb_u_u1776))))))

# 1527 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1774 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1776 = (if dtb_u_u1774 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1776)))

# 1430 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1778 : string) (dtb_u_u1779 : string) (dtb_u_u1780 : string) (dtb_u_u1781 : string) (dtb_u_u1787 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1788 : Driver_dDt.t_CheckedPackage) (dtb_u_u1789 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1790 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1787) = "") then (let dtb_u_u1792 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1793 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1792)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1787)) then (let dtb_u_u1795 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1796 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1795)))) else (Obj.repr ((fun (dtb_u_u1801 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1804 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u1778) dtb_u_u1780) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1787)) dtb_u_u1801) in (let dtb_u_u1805 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1813 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1779) dtb_u_u1801) in (let dtb_u_u1819 = Obj.obj ((match dtb_u_u1789 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1821) -> (let dtb_u_u1823 = dtb_u_u1821 in (Obj.repr ((fun (dtb_u_u1824 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1823))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1778) dtb_u_u1779) dtb_u_u1780) dtb_u_u1781) dtb_u_u1787)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1825 = (dtb_u_u1819 dtb_u_u1801) in (let dtb_u_u1833 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1779) dtb_u_u1801) in (let dtb_u_u1841 = (((((v_ownSourceInfos_u_udirect dtb_u_u1778) dtb_u_u1780) dtb_u_u1787) dtb_u_u1825) dtb_u_u1801) in (let dtb_u_u1849 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1779) dtb_u_u1801) in (let dtb_u_u1850 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1787) dtb_u_u1825)) in (let dtb_u_u1851 = ((v_selfModsOf dtb_u_u1787) dtb_u_u1825) in (let dtb_u_u1852 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1790) in (let dtb_u_u1853 = ((v_exportedOwnOf dtb_u_u1787) dtb_u_u1851) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1787)) dtb_u_u1841) dtb_u_u1850) (dtb_u_u1788).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1790) (dtb_u_u1788).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1788).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1788).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1787)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1854) -> (let dtb_u_u1855 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1854))) else 0) in (let dtb_u_u1857 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1857))
  | Base_dDiag.C_Check_OkC (dtb_u_u1859) -> (let dtb_u_u1867 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1779) dtb_u_u1801) in (let dtb_u_u1868 = ((v_missingNamesOf dtb_u_u1853) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1859)) in (let dtb_u_u1869 = ((B_dData_dList.v_filter (fun (dtb_u_u1914 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1914)) dtb_u_u1852)))) dtb_u_u1859) in (if ((B_dData_dList.v_length dtb_u_u1868) > 0) then (let dtb_u_u1870 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1851)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1853)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1859)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1868)])) else 0) in (let dtb_u_u1872 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1872)) else (let dtb_u_u1881 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1780) dtb_u_u1869) dtb_u_u1801) in (if (B_dData_dBool.v_not dtb_u_u1881) then (let dtb_u_u1882 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1869)))) else 0) in (let dtb_u_u1884 = (Base_dDiag.C_Check_OkC (dtb_u_u1859)) in dtb_u_u1884)) else (let dtb_u_u1893 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1801) in (let dtb_u_u1901 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect dtb_u_u1778) dtb_u_u1780) dtb_u_u1781) dtb_u_u1787) dtb_u_u1851) dtb_u_u1869) dtb_u_u1801) in (let dtb_u_u1909 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1779) dtb_u_u1801) in (let dtb_u_u1910 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1901); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1859)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1851)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1833 - dtb_u_u1813) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1849 - dtb_u_u1833) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1867 - dtb_u_u1849) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1909 - dtb_u_u1867) / 1000)); "ms"])) else 0) in (let dtb_u_u1912 = (Base_dDiag.C_Check_OkC (dtb_u_u1859)) in dtb_u_u1912)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1430 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1792 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1792) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1795 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1795) else (let dtb_u_u1804 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1805 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1813 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1819 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1821) -> (let dtb_u_u1823 = dtb_u_u1821 in (Obj.repr ((fun (dtb_u_u1824 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1823))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1825 = (dtb_u_u1819 _u_ueffTok) in (let dtb_u_u1833 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1841 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1825) _u_ueffTok) in (let dtb_u_u1849 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1850 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1825)) in (let dtb_u_u1851 = ((v_selfModsOf ctx) dtb_u_u1825) in (let dtb_u_u1852 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u1853 = ((v_exportedOwnOf ctx) dtb_u_u1851) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1841) dtb_u_u1850) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1854) -> (let dtb_u_u1855 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u1854))) else 0) in (let dtb_u_u1857 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1857))
  | Base_dDiag.C_Check_OkC (dtb_u_u1859) -> (let dtb_u_u1867 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1868 = ((v_missingNamesOf dtb_u_u1853) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1859)) in (let dtb_u_u1869 = ((B_dData_dList.v_filter (fun (dtb_u_u1914 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u1914)) dtb_u_u1852)))) dtb_u_u1859) in (if ((B_dData_dList.v_length dtb_u_u1868) > 0) then (let dtb_u_u1870 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1851)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1853)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1859)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1868)])) else 0) in (let dtb_u_u1872 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1872)) else (let dtb_u_u1881 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1869) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1881) then (let dtb_u_u1882 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1869)))) else 0) in (let dtb_u_u1884 = (Base_dDiag.C_Check_OkC (dtb_u_u1859)) in dtb_u_u1884)) else (let dtb_u_u1893 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1901 = (((((((Driver_dCompile_dIfaceStore.v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u1851) dtb_u_u1869) _u_ueffTok) in (let dtb_u_u1909 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1910 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1901); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1859)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1851)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1833 - dtb_u_u1813) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1849 - dtb_u_u1833) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1867 - dtb_u_u1849) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1909 - dtb_u_u1867) / 1000)); "ms"])) else 0) in (let dtb_u_u1912 = (Base_dDiag.C_Check_OkC (dtb_u_u1859)) in dtb_u_u1912)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1424 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1915 : string) (dtb_u_u1916 : string) (dtb_u_u1917 : string) (dtb_u_u1918 : string) (dtb_u_u1924 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1925 : Driver_dDt.t_CheckedPackage) (dtb_u_u1926 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1927 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1932 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1935 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1917) dtb_u_u1932) in (if (B_dData_dBool.v_not dtb_u_u1935) then (let dtb_u_u1937 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1937) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u1915) dtb_u_u1916) dtb_u_u1917) dtb_u_u1918) dtb_u_u1924) dtb_u_u1925) dtb_u_u1926) dtb_u_u1927)) dtb_u_u1932)))))))

# 1424 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1935 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1935) then (let dtb_u_u1937 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1937) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1939 : string) (dtb_u_u1940 : string) (dtb_u_u1941 : string) (dtb_u_u1942 : string) (dtb_u_u1948 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1949 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1950 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1951 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u1952 : string) -> (match dtb_u_u1951 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1953) -> (match dtb_u_u1953 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1954; B_dData_dPair.f_Pair_second = dtb_u_u1955 } -> (Obj.repr ((fun (dtb_u_u1960 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1963 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1939) dtb_u_u1940) dtb_u_u1941) dtb_u_u1942) dtb_u_u1948) dtb_u_u1955) dtb_u_u1949) dtb_u_u1950) dtb_u_u1960) in (match dtb_u_u1963 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1964) -> (let dtb_u_u1966 = (Base_dDiag.C_Check_ErrC (dtb_u_u1964)) in dtb_u_u1966)
  | Base_dDiag.C_Check_OkC (dtb_u_u1968) -> (let dtb_u_u1976 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1939) dtb_u_u1941) dtb_u_u1942) dtb_u_u1948) dtb_u_u1952) (Driver_dSplit.v_canonicalTopo dtb_u_u1954)) dtb_u_u1960) in (let dtb_u_u1978 = (match dtb_u_u1976 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1980) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1980))
  | Base_dDiag.C_Check_OkC (dtb_u_u1981) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1981; B_dData_dPair.f_Pair_second = (dtb_u_u1955).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1978))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1982) -> (let dtb_u_u1984 = (Base_dDiag.C_Check_ErrC (dtb_u_u1982)) in (Obj.repr ((fun (dtb_u_u1985 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1984))))
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1953) -> (match dtb_u_u1953 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1954; B_dData_dPair.f_Pair_second = dtb_u_u1955 } -> (let dtb_u_u1963 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1955) mc1) mc2) _u_ueffTok) in (match dtb_u_u1963 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1964) -> (let dtb_u_u1966 = (Base_dDiag.C_Check_ErrC (dtb_u_u1964)) in dtb_u_u1966)
  | Base_dDiag.C_Check_OkC (dtb_u_u1968) -> (let dtb_u_u1976 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1954)) _u_ueffTok) in (let dtb_u_u1978 = (match dtb_u_u1976 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1980) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1980))
  | Base_dDiag.C_Check_OkC (dtb_u_u1981) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1981; B_dData_dPair.f_Pair_second = (dtb_u_u1955).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1978))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1982) -> (let dtb_u_u1984 = (Base_dDiag.C_Check_ErrC (dtb_u_u1982)) in dtb_u_u1984)
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1986 : string) (dtb_u_u1987 : string) (dtb_u_u1988 : string) (dtb_u_u1989 : string) (dtb_u_u1990 : string) (dtb_u_u1997 : t_SplitInputs) (dtb_u_u1998 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1999 : string) (dtb_u_u2000 : bool) (dtb_u_u2001 : string) -> (Obj.repr ((fun (dtb_u_u2006 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2009 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1986) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1998) dtb_u_u1997) dtb_u_u2006) in (let dtb_u_u2017 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1986) dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1998) (dtb_u_u1997).f_SplitInputs_siDepIfaces) dtb_u_u1999) dtb_u_u2000) dtb_u_u2006) in ((Obj.magic (((((((((v_publishChecked dtb_u_u1986) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1998) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1997).f_SplitInputs_siClosure))) dtb_u_u2009) dtb_u_u2017) dtb_u_u2001)) dtb_u_u2006)))))))

# 196 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2009 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2017 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2009) dtb_u_u2017) outDir)) _u_ueffTok))))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 236 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2034 : string) (dtb_u_u2035 : string) (dtb_u_u2036 : string) (dtb_u_u2037 : string) (dtb_u_u2038 : string) (dtb_u_u2045 : t_SplitInputs) (dtb_u_u2046 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2047 : string) (dtb_u_u2048 : bool) (dtb_u_u2049 : string) -> (Obj.repr ((fun (dtb_u_u2054 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2057 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2034) dtb_u_u2035) dtb_u_u2036) dtb_u_u2037) dtb_u_u2038) dtb_u_u2046) (dtb_u_u2045).f_SplitInputs_siDepIfaces) dtb_u_u2047) dtb_u_u2048) dtb_u_u2054) in (let dtb_u_u2065 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2034) dtb_u_u2035) dtb_u_u2037) dtb_u_u2038) dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2054) in (let dtb_u_u2066 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2047)) else 0) in (let dtb_u_u2072 = Obj.obj ((let dtb_u_u2075 = ((((v_auditCompare "compile") dtb_u_u2047) (v_splitSignatureOf dtb_u_u2057)) (v_splitSignatureOf dtb_u_u2065)) in (Obj.repr ((fun (dtb_u_u2076 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2075))))) in (let dtb_u_u2077 = (dtb_u_u2072 dtb_u_u2054) in (match dtb_u_u2077 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2078) -> (let dtb_u_u2080 = (Base_dDiag.C_Check_ErrC (dtb_u_u2078)) in dtb_u_u2080)
  | Base_dDiag.C_Check_OkC (dtb_u_u2082) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2034) dtb_u_u2036) dtb_u_u2037) dtb_u_u2038) dtb_u_u2046) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2045).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2057) dtb_u_u2049)) dtb_u_u2054)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 236 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2057 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2065 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2066 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2072 = Obj.obj ((let dtb_u_u2075 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2057)) (v_splitSignatureOf dtb_u_u2065)) in (Obj.repr ((fun (dtb_u_u2076 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2075))))) in (let dtb_u_u2077 = (dtb_u_u2072 _u_ueffTok) in (match dtb_u_u2077 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2078) -> (let dtb_u_u2080 = (Base_dDiag.C_Check_ErrC (dtb_u_u2078)) in dtb_u_u2080)
  | Base_dDiag.C_Check_OkC (dtb_u_u2082) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2057) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2085 : string) (dtb_u_u2086 : string) (dtb_u_u2087 : string) (dtb_u_u2094 : t_SplitInputs) (dtb_u_u2095 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2096 : string) (dtb_u_u2097 : bool) (dtb_u_u2098 : string) -> (Obj.repr ((fun (dtb_u_u2103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2106 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2086) dtb_u_u2103) in (if dtb_u_u2106 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2098)) dtb_u_u2103) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2098)) dtb_u_u2103)))))))

# 161 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2106 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2106 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1420 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1420 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1407 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1407 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1569 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2130 : string) (dtb_u_u2131 : string) (dtb_u_u2132 : string) (dtb_u_u2133 : string) (dtb_u_u2139 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2140 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2141 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2142 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2147 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2148 = Obj.obj (dtb_u_u2142) in (let dtb_u_u2150 = (dtb_u_u2148 dtb_u_u2147) in (match dtb_u_u2150 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2151) -> (let dtb_u_u2153 = (Base_dDiag.C_Check_ErrC (dtb_u_u2151)) in dtb_u_u2153)
  | Base_dDiag.C_Check_OkC (dtb_u_u2155) -> (let dtb_u_u2163 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2130) dtb_u_u2131) dtb_u_u2132) dtb_u_u2133) dtb_u_u2139) (B_dData_dPair.v_secondOf dtb_u_u2155)) dtb_u_u2140) dtb_u_u2141) dtb_u_u2147) in (match dtb_u_u2163 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2164) -> (let dtb_u_u2166 = (Base_dDiag.C_Check_ErrC (dtb_u_u2164)) in dtb_u_u2166)
  | Base_dDiag.C_Check_OkC (dtb_u_u2168) -> (let dtb_u_u2170 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2155); B_dData_dPair.f_Pair_second = dtb_u_u2168 })) in dtb_u_u2170)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1569 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2148 = Obj.obj (checked) in (let dtb_u_u2150 = (dtb_u_u2148 _u_ueffTok) in (match dtb_u_u2150 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2151) -> (let dtb_u_u2153 = (Base_dDiag.C_Check_ErrC (dtb_u_u2151)) in dtb_u_u2153)
  | Base_dDiag.C_Check_OkC (dtb_u_u2155) -> (let dtb_u_u2163 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2155)) pre) clean) _u_ueffTok) in (match dtb_u_u2163 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2164) -> (let dtb_u_u2166 = (Base_dDiag.C_Check_ErrC (dtb_u_u2164)) in dtb_u_u2166)
  | Base_dDiag.C_Check_OkC (dtb_u_u2168) -> (let dtb_u_u2170 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2155); B_dData_dPair.f_Pair_second = dtb_u_u2168 })) in dtb_u_u2170)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1563 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1563 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2184 : string) (dtb_u_u2185 : string) (dtb_u_u2186 : string) (dtb_u_u2187 : string) (dtb_u_u2193 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2194 : string) -> (let dtb_u_u2195 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2200 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2203 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2184) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2193) dtb_u_u2200) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2184) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2193) dtb_u_u2203) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2184) dtb_u_u2186) dtb_u_u2187) dtb_u_u2193) dtb_u_u2194))) dtb_u_u2200)))))))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2195 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2203 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2203) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 1560 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 1560 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2215 : string) (dtb_u_u2216 : string) (dtb_u_u2217 : string) (dtb_u_u2222 : bool) (dtb_u_u2223 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2224 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2222 then (let dtb_u_u2226 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u2227 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2226)))) else (Obj.repr ((fun (dtb_u_u2232 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2235 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2215) dtb_u_u2216) dtb_u_u2217) dtb_u_u2223) dtb_u_u2224) dtb_u_u2232) in (let dtb_u_u2237 = (match dtb_u_u2235 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2239) -> dtb_u_u2239
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2237)))))))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u2226 = B_dData_dList.C_List_Nil in dtb_u_u2226) else (let dtb_u_u2235 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u2237 = (match dtb_u_u2235 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2239) -> dtb_u_u2239
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2237))))

# 1645 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u2240 : string) (dtb_u_u2241 : string) (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2249 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2250 : string B_dData_dList.t_List) -> (let dtb_u_u2251 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2256 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2259 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2240) dtb_u_u2241) dtb_u_u2242) dtb_u_u2243) dtb_u_u2249) dtb_u_u2256) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2240) dtb_u_u2241) dtb_u_u2242) dtb_u_u2243) dtb_u_u2249) dtb_u_u2259) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2240) dtb_u_u2242) dtb_u_u2243) dtb_u_u2249) dtb_u_u2250))) dtb_u_u2256)))))))

# 1645 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2251 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2259 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2259) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 75 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u2260 : string) (dtb_u_u2261 : string) (dtb_u_u2262 : string) (dtb_u_u2263 : string) (dtb_u_u2269 : int) (dtb_u_u2270 : bool) (dtb_u_u2271 : bool) (dtb_u_u2272 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u2273 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2270) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2272)) in (Obj.repr ((fun (dtb_u_u2278 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2260) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2272)) dtb_u_u2278) in (if dtb_u_u2281 then (let dtb_u_u2289 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2263) dtb_u_u2269) dtb_u_u2271) dtb_u_u2273) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2272)) dtb_u_u2278) in (let dtb_u_u2290 = dtb_u_u2289 in (match dtb_u_u2290 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2291) -> (match dtb_u_u2291 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2292; B_dData_dPair.f_Pair_second = dtb_u_u2293 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2272) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2295 = (Base_dDiag.C_Check_OkC (dtb_u_u2292)) in dtb_u_u2295)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2297) -> (let dtb_u_u2305 = ((v_elabFullRequested_u_udirect dtb_u_u2262) dtb_u_u2278) in (let dtb_u_u2306 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2297) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2293)) in (if (if (B_dData_dBool.v_not dtb_u_u2305) then dtb_u_u2306 else false) then (let dtb_u_u2307 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2297)))) else 0) in (let dtb_u_u2309 = (Base_dDiag.C_Check_OkC (dtb_u_u2292)) in dtb_u_u2309)) else (let dtb_u_u2318 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2263) dtb_u_u2269) false) dtb_u_u2273) dtb_u_u2297) dtb_u_u2278) in (let dtb_u_u2319 = dtb_u_u2318 in (match dtb_u_u2319 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2320) -> (match dtb_u_u2320 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2321; B_dData_dPair.f_Pair_second = dtb_u_u2322 } -> (let dtb_u_u2324 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2292) dtb_u_u2321))) in dtb_u_u2324)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2326) -> (let dtb_u_u2328 = (Base_dDiag.C_Check_ErrC (dtb_u_u2326)) in dtb_u_u2328)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2330) -> (let dtb_u_u2332 = (Base_dDiag.C_Check_ErrC (dtb_u_u2330)) in dtb_u_u2332)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2272) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2335 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u2272) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u2272)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u2272)) in dtb_u_u2335)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2337) -> (let dtb_u_u2345 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2263) dtb_u_u2269) dtb_u_u2271) dtb_u_u2273) dtb_u_u2337) dtb_u_u2278) in (let dtb_u_u2346 = dtb_u_u2345 in (match dtb_u_u2346 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2347) -> (match dtb_u_u2347 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2348; B_dData_dPair.f_Pair_second = dtb_u_u2349 } -> (let dtb_u_u2351 = (Base_dDiag.C_Check_OkC (dtb_u_u2348)) in dtb_u_u2351)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2353) -> (let dtb_u_u2355 = (Base_dDiag.C_Check_ErrC (dtb_u_u2353)) in dtb_u_u2355)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 542 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u2357 : string) (dtb_u_u2358 : string) (dtb_u_u2359 : string) (dtb_u_u2360 : string) (dtb_u_u2366 : int) (dtb_u_u2367 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2368 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u2367).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2370 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2371 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2370))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2372) -> (Obj.repr ((fun (dtb_u_u2377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2380 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u2357) dtb_u_u2358) dtb_u_u2359) dtb_u_u2360) dtb_u_u2366) dtb_u_u2367) dtb_u_u2368) dtb_u_u2377) in (match dtb_u_u2380 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2381 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2383 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2383))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2385) -> (let dtb_u_u2387 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2385))) in dtb_u_u2387)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 606 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u2389 : string) (dtb_u_u2390 : string) (dtb_u_u2391 : string) (dtb_u_u2392 : string) (dtb_u_u2398 : int) (dtb_u_u2399 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2400 : string) -> (if (dtb_u_u2398 <= 0) then (let dtb_u_u2402 = false in (Obj.repr ((fun (dtb_u_u2403 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2402)))) else (match ((v_findDepPackage dtb_u_u2400) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u2399)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2405 = false in (Obj.repr ((fun (dtb_u_u2406 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2405))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2407) -> (let dtb_u_u2408 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u2400)) else 0) in (Obj.repr ((fun (dtb_u_u2413 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2416 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u2413) in (let dtb_u_u2424 = (((((((((v_checkPackageAt_u_udirect dtb_u_u2389) dtb_u_u2390) dtb_u_u2391) dtb_u_u2392) (dtb_u_u2398 - 1)) false) false) dtb_u_u2407) dtb_u_u2413) in (let dtb_u_u2426 = (match dtb_u_u2424 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2428) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2429) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2426)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 624 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u2430 : string) (dtb_u_u2431 : string) (dtb_u_u2432 : string) (dtb_u_u2433 : string) (dtb_u_u2439 : int) (dtb_u_u2440 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2441 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2442 : string) -> (Obj.repr ((fun (dtb_u_u2447 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2450 = ((((((v_probeRequired_u_udirect dtb_u_u2430) dtb_u_u2432) dtb_u_u2440) dtb_u_u2441) dtb_u_u2442) dtb_u_u2447) in (match dtb_u_u2450 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2451) -> (let dtb_u_u2453 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2451)) in dtb_u_u2453)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2462 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u2430) dtb_u_u2431) dtb_u_u2432) dtb_u_u2433) dtb_u_u2439) dtb_u_u2440) dtb_u_u2442) dtb_u_u2447) in (if dtb_u_u2462 then ((Obj.magic (((((v_probeRequired dtb_u_u2430) dtb_u_u2432) dtb_u_u2440) dtb_u_u2441) dtb_u_u2442)) dtb_u_u2447) else (let dtb_u_u2464 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2464)))
  | _ -> failwith "DT: impossible branch"
))))))
# 644 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u2466 : string) (dtb_u_u2467 : string) (dtb_u_u2468 : string) (dtb_u_u2469 : string) (dtb_u_u2475 : int) (dtb_u_u2476 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2477 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2478 : string B_dData_dList.t_List) (dtb_u_u2479 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u2478 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2480, dtb_u_u2481) -> (Obj.repr ((fun (dtb_u_u2486 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2489 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u2466) dtb_u_u2467) dtb_u_u2468) dtb_u_u2469) dtb_u_u2475) dtb_u_u2476) dtb_u_u2477) dtb_u_u2480) dtb_u_u2486) in (match dtb_u_u2489 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2491 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2491)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2493) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u2466) dtb_u_u2467) dtb_u_u2468) dtb_u_u2469) dtb_u_u2475) dtb_u_u2476) dtb_u_u2477) dtb_u_u2481) ((B_dData_dList.v_append dtb_u_u2479) dtb_u_u2493))) dtb_u_u2486)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u2479) then (let dtb_u_u2494 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u2496 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2497 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2496))))) else (let dtb_u_u2499 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2479)) in (Obj.repr ((fun (dtb_u_u2500 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2499)))))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1051 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u2513 : string) (dtb_u_u2514 : string) (dtb_u_u2515 : string) (dtb_u_u2516 : string) (dtb_u_u2522 : int) (dtb_u_u2523 : bool) (dtb_u_u2524 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2525 : string) -> (Obj.repr ((fun (dtb_u_u2530 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2533 = ((v_elabFullRequested_u_udirect dtb_u_u2515) dtb_u_u2530) in (if dtb_u_u2533 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2524) dtb_u_u2525)) dtb_u_u2530) else (let dtb_u_u2541 = ((((((v_summaryClosureMods_u_udirect dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2524) dtb_u_u2530) in (let dtb_u_u2549 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2515) dtb_u_u2530) in (if dtb_u_u2549 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2522) dtb_u_u2523) dtb_u_u2524) dtb_u_u2541) dtb_u_u2525)) dtb_u_u2530) else (let dtb_u_u2557 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2522) dtb_u_u2523) dtb_u_u2524) dtb_u_u2541) dtb_u_u2525) dtb_u_u2530) in (let dtb_u_u2565 = (((((((v_cleanForWrite_u_udirect dtb_u_u2513) dtb_u_u2515) dtb_u_u2516) dtb_u_u2523) dtb_u_u2524) dtb_u_u2541) dtb_u_u2530) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2524) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2541))) dtb_u_u2565) (let dtb_u_u2567 = dtb_u_u2557 in (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2567)))))) dtb_u_u2530))))))))))))
# 1071 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u2569 : string) (dtb_u_u2570 : string) (dtb_u_u2571 : string) (dtb_u_u2572 : string) (dtb_u_u2578 : int) (dtb_u_u2579 : bool) (dtb_u_u2580 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2581 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2582 : string) -> (Obj.repr ((fun (dtb_u_u2587 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2590 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2569) dtb_u_u2570) dtb_u_u2571) dtb_u_u2572) dtb_u_u2578) dtb_u_u2580) dtb_u_u2581) dtb_u_u2587) in (match dtb_u_u2590 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2591 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2569) dtb_u_u2571) dtb_u_u2572) dtb_u_u2580) dtb_u_u2582)) dtb_u_u2587))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2592) -> (let dtb_u_u2600 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2569) dtb_u_u2571) dtb_u_u2572) dtb_u_u2580) dtb_u_u2581) dtb_u_u2587) in (match dtb_u_u2600 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2601) -> (let dtb_u_u2602 = (if dtb_u_u2579 then B_dData_dList.C_List_Nil else dtb_u_u2601) in (let dtb_u_u2603 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2580)))) else 0) in (let dtb_u_u2604 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2602)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u2569) dtb_u_u2571) dtb_u_u2572) dtb_u_u2580) dtb_u_u2582) dtb_u_u2592) dtb_u_u2602)) dtb_u_u2587))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2605 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2580)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u2569) dtb_u_u2571) dtb_u_u2572) dtb_u_u2580) dtb_u_u2582) dtb_u_u2592)) dtb_u_u2587))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1113 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u2606 : string) (dtb_u_u2607 : string) (dtb_u_u2608 : string) (dtb_u_u2609 : string) (dtb_u_u2615 : int) (dtb_u_u2616 : bool) (dtb_u_u2617 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2618 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2619 : string) -> (Obj.repr ((fun (dtb_u_u2624 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2627 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2609) dtb_u_u2615) dtb_u_u2616) dtb_u_u2617) dtb_u_u2618) dtb_u_u2619) dtb_u_u2624) in (let dtb_u_u2635 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u2606) dtb_u_u2608) dtb_u_u2609) dtb_u_u2617) dtb_u_u2619) dtb_u_u2624) in (let dtb_u_u2636 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u2619)) else 0) in (let dtb_u_u2642 = Obj.obj ((let dtb_u_u2645 = ((((v_auditCompare "check") dtb_u_u2619) (v_checkSignatureOf dtb_u_u2627)) (v_checkSignatureOf dtb_u_u2635)) in (Obj.repr ((fun (dtb_u_u2646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2645))))) in (let dtb_u_u2647 = (dtb_u_u2642 dtb_u_u2624) in (match dtb_u_u2647 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2648) -> (let dtb_u_u2650 = (Base_dDiag.C_Check_ErrC (dtb_u_u2648)) in dtb_u_u2650)
  | Base_dDiag.C_Check_OkC (dtb_u_u2652) -> (let dtb_u_u2660 = (((((((v_cleanForWrite_u_udirect dtb_u_u2606) dtb_u_u2608) dtb_u_u2609) dtb_u_u2616) dtb_u_u2617) dtb_u_u2618) dtb_u_u2624) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2609) dtb_u_u2617) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2618))) dtb_u_u2660) (let dtb_u_u2662 = dtb_u_u2627 in (Obj.repr ((fun (dtb_u_u2663 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2662)))))) dtb_u_u2624))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 1596 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u2664 : string) (dtb_u_u2665 : string) (dtb_u_u2666 : string) (dtb_u_u2667 : string) (dtb_u_u2673 : int) (dtb_u_u2674 : bool) (dtb_u_u2675 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2676 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2681 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2684 = ((v_elabFullRequested_u_udirect dtb_u_u2666) dtb_u_u2681) in (if dtb_u_u2684 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2667) dtb_u_u2675) dtb_u_u2676)) dtb_u_u2681) else (let dtb_u_u2692 = ((((((v_summaryClosureMods_u_udirect dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2667) dtb_u_u2675) dtb_u_u2681) in (let dtb_u_u2700 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2666) dtb_u_u2681) in (if dtb_u_u2700 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2667) dtb_u_u2673) dtb_u_u2674) dtb_u_u2675) dtb_u_u2692) dtb_u_u2676)) dtb_u_u2681) else (let dtb_u_u2708 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2667) dtb_u_u2673) dtb_u_u2674) dtb_u_u2675) dtb_u_u2692) dtb_u_u2676) dtb_u_u2681) in (let dtb_u_u2716 = (((((((v_cleanForWrite_u_udirect dtb_u_u2664) dtb_u_u2666) dtb_u_u2667) dtb_u_u2674) dtb_u_u2675) dtb_u_u2692) dtb_u_u2681) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2667) dtb_u_u2675) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2692))) dtb_u_u2716) (let dtb_u_u2718 = dtb_u_u2708 in (Obj.repr ((fun (dtb_u_u2719 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2718)))))) dtb_u_u2681))))))))))))
# 1614 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u2720 : string) (dtb_u_u2721 : string) (dtb_u_u2722 : string) (dtb_u_u2723 : string) (dtb_u_u2729 : int) (dtb_u_u2730 : bool) (dtb_u_u2731 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2732 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2733 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2738 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2741 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2720) dtb_u_u2721) dtb_u_u2722) dtb_u_u2723) dtb_u_u2729) dtb_u_u2731) dtb_u_u2732) dtb_u_u2738) in (match dtb_u_u2741 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2742 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2720) dtb_u_u2722) dtb_u_u2723) dtb_u_u2731) dtb_u_u2733)) dtb_u_u2738))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2743) -> (let dtb_u_u2751 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2720) dtb_u_u2722) dtb_u_u2723) dtb_u_u2731) dtb_u_u2732) dtb_u_u2738) in (match dtb_u_u2751 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2752) -> (let dtb_u_u2753 = (if dtb_u_u2730 then B_dData_dList.C_List_Nil else dtb_u_u2752) in (let dtb_u_u2754 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2731)))) else 0) in (let dtb_u_u2755 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2753)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u2720) dtb_u_u2722) dtb_u_u2723) dtb_u_u2731) dtb_u_u2733) dtb_u_u2743) dtb_u_u2753)) dtb_u_u2738))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2756 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2731)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u2720) dtb_u_u2722) dtb_u_u2723) dtb_u_u2731) dtb_u_u2733) dtb_u_u2743)) dtb_u_u2738))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1653 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u2757 : string) (dtb_u_u2758 : string) (dtb_u_u2759 : string) (dtb_u_u2760 : string) (dtb_u_u2766 : int) (dtb_u_u2767 : bool) (dtb_u_u2768 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2769 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2770 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2775 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2778 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u2757) dtb_u_u2758) dtb_u_u2759) dtb_u_u2760) dtb_u_u2766) dtb_u_u2767) dtb_u_u2768) dtb_u_u2769) dtb_u_u2770) dtb_u_u2775) in (let dtb_u_u2786 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u2757) dtb_u_u2759) dtb_u_u2760) dtb_u_u2768) dtb_u_u2770) dtb_u_u2775) in (let dtb_u_u2787 = (v_joinLines dtb_u_u2770) in (let dtb_u_u2788 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u2787)) else 0) in (let dtb_u_u2794 = Obj.obj ((let dtb_u_u2797 = ((((v_auditCompare "check-lib") dtb_u_u2787) (v_checkSignatureOf dtb_u_u2778)) (v_checkSignatureOf dtb_u_u2786)) in (Obj.repr ((fun (dtb_u_u2798 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2797))))) in (let dtb_u_u2799 = (dtb_u_u2794 dtb_u_u2775) in (match dtb_u_u2799 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2800) -> (let dtb_u_u2802 = (Base_dDiag.C_Check_ErrC (dtb_u_u2800)) in dtb_u_u2802)
  | Base_dDiag.C_Check_OkC (dtb_u_u2804) -> (let dtb_u_u2812 = (((((((v_cleanForWrite_u_udirect dtb_u_u2757) dtb_u_u2759) dtb_u_u2760) dtb_u_u2767) dtb_u_u2768) dtb_u_u2769) dtb_u_u2775) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u2757) dtb_u_u2758) dtb_u_u2759) dtb_u_u2760) dtb_u_u2768) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2769))) dtb_u_u2812) (let dtb_u_u2814 = dtb_u_u2778 in (Obj.repr ((fun (dtb_u_u2815 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2814)))))) dtb_u_u2775))
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 75 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u2273 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u2281 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2281 then (let dtb_u_u2289 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2273) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u2290 = dtb_u_u2289 in (match dtb_u_u2290 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2291) -> (match dtb_u_u2291 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2292; B_dData_dPair.f_Pair_second = dtb_u_u2293 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2295 = (Base_dDiag.C_Check_OkC (dtb_u_u2292)) in dtb_u_u2295)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2297) -> (let dtb_u_u2305 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2306 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2297) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2293)) in (if (if (B_dData_dBool.v_not dtb_u_u2305) then dtb_u_u2306 else false) then (let dtb_u_u2307 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2297)))) else 0) in (let dtb_u_u2309 = (Base_dDiag.C_Check_OkC (dtb_u_u2292)) in dtb_u_u2309)) else (let dtb_u_u2318 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u2273) dtb_u_u2297) _u_ueffTok) in (let dtb_u_u2319 = dtb_u_u2318 in (match dtb_u_u2319 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2320) -> (match dtb_u_u2320 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2321; B_dData_dPair.f_Pair_second = dtb_u_u2322 } -> (let dtb_u_u2324 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2292) dtb_u_u2321))) in dtb_u_u2324)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2326) -> (let dtb_u_u2328 = (Base_dDiag.C_Check_ErrC (dtb_u_u2326)) in dtb_u_u2328)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2330) -> (let dtb_u_u2332 = (Base_dDiag.C_Check_ErrC (dtb_u_u2330)) in dtb_u_u2332)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2335 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u2335)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2337) -> (let dtb_u_u2345 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2273) dtb_u_u2337) _u_ueffTok) in (let dtb_u_u2346 = dtb_u_u2345 in (match dtb_u_u2346 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2347) -> (match dtb_u_u2347 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2348; B_dData_dPair.f_Pair_second = dtb_u_u2349 } -> (let dtb_u_u2351 = (Base_dDiag.C_Check_OkC (dtb_u_u2348)) in dtb_u_u2351)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2353) -> (let dtb_u_u2355 = (Base_dDiag.C_Check_ErrC (dtb_u_u2353)) in dtb_u_u2355)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 542 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2370 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2370)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2372) -> (let dtb_u_u2380 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2380 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2381 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2383 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2383))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2385) -> (let dtb_u_u2387 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2385))) in dtb_u_u2387)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 606 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u2402 = false in dtb_u_u2402) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2405 = false in dtb_u_u2405)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2407) -> (let dtb_u_u2408 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u2416 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u2424 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u2407) _u_ueffTok) in (let dtb_u_u2426 = (match dtb_u_u2424 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2428) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2429) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2426))))
  | _ -> failwith "DT: impossible branch"
)))
# 624 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2450 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u2450 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2451) -> (let dtb_u_u2453 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2451)) in dtb_u_u2453)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2462 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u2462 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u2464 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2464)))
  | _ -> failwith "DT: impossible branch"
)))
# 644 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2480, dtb_u_u2481) -> (let dtb_u_u2489 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2480) _u_ueffTok) in (match dtb_u_u2489 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2491 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2491)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2493) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2481) ((B_dData_dList.v_append mc4) dtb_u_u2493))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u2494 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u2496 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2496)) else (let dtb_u_u2499 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u2499))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1051 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2533 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2533 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u2541 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2549 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2549 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2541) entry)) _u_ueffTok) else (let dtb_u_u2557 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2541) entry) _u_ueffTok) in (let dtb_u_u2565 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2541) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2541))) dtb_u_u2565) (let dtb_u_u2567 = dtb_u_u2557 in (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2567)))))) _u_ueffTok)))))))))
# 1071 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u2590 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2590 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2591 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2592) -> (let dtb_u_u2600 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2600 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2601) -> (let dtb_u_u2602 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u2601) in (let dtb_u_u2603 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2604 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2602)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u2592) dtb_u_u2602)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2605 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u2592)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1113 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u2627 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u2635 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u2636 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u2642 = Obj.obj ((let dtb_u_u2645 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u2627)) (v_checkSignatureOf dtb_u_u2635)) in (Obj.repr ((fun (dtb_u_u2646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2645))))) in (let dtb_u_u2647 = (dtb_u_u2642 _u_ueffTok) in (match dtb_u_u2647 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2648) -> (let dtb_u_u2650 = (Base_dDiag.C_Check_ErrC (dtb_u_u2648)) in dtb_u_u2650)
  | Base_dDiag.C_Check_OkC (dtb_u_u2652) -> (let dtb_u_u2660 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2660) (let dtb_u_u2662 = dtb_u_u2627 in (Obj.repr ((fun (dtb_u_u2663 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2662)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))
# 1596 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2684 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2684 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u2692 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2700 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2700 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2692) names)) _u_ueffTok) else (let dtb_u_u2708 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2692) names) _u_ueffTok) in (let dtb_u_u2716 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2692) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2692))) dtb_u_u2716) (let dtb_u_u2718 = dtb_u_u2708 in (Obj.repr ((fun (dtb_u_u2719 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2718)))))) _u_ueffTok)))))))))
# 1614 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2741 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2741 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2742 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2743) -> (let dtb_u_u2751 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2751 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2752) -> (let dtb_u_u2753 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u2752) in (let dtb_u_u2754 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2755 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2753)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u2743) dtb_u_u2753)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2756 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u2743)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1653 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2778 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u2786 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u2787 = (v_joinLines names) in (let dtb_u_u2788 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u2787)) else 0) in (let dtb_u_u2794 = Obj.obj ((let dtb_u_u2797 = ((((v_auditCompare "check-lib") dtb_u_u2787) (v_checkSignatureOf dtb_u_u2778)) (v_checkSignatureOf dtb_u_u2786)) in (Obj.repr ((fun (dtb_u_u2798 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2797))))) in (let dtb_u_u2799 = (dtb_u_u2794 _u_ueffTok) in (match dtb_u_u2799 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2800) -> (let dtb_u_u2802 = (Base_dDiag.C_Check_ErrC (dtb_u_u2800)) in dtb_u_u2802)
  | Base_dDiag.C_Check_OkC (dtb_u_u2804) -> (let dtb_u_u2812 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2812) (let dtb_u_u2814 = dtb_u_u2778 in (Obj.repr ((fun (dtb_u_u2815 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2814)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))))))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 539 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 539 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 531 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u2834 : string) (dtb_u_u2835 : string) (dtb_u_u2836 : string) (dtb_u_u2837 : string) (dtb_u_u2843 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2848 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2851 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2834) dtb_u_u2835) dtb_u_u2836) dtb_u_u2837) dtb_u_u2843) dtb_u_u2848) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u2834) dtb_u_u2835) dtb_u_u2836) dtb_u_u2837) dtb_u_u2843) dtb_u_u2851)) dtb_u_u2848))))))

# 531 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2851 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2851)) _u_ueffTok)))

# 771 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u2852 : string) (dtb_u_u2853 : string) (dtb_u_u2854 : string) (dtb_u_u2855 : string) (dtb_u_u2861 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2866 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2869 = ((v_toolEnabled_u_udirect dtb_u_u2854) dtb_u_u2866) in (if dtb_u_u2869 then ((Obj.magic (((((v_depIfacesOf dtb_u_u2852) dtb_u_u2853) dtb_u_u2854) dtb_u_u2855) dtb_u_u2861)) dtb_u_u2866) else (let dtb_u_u2871 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2871)))))))

# 771 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2869 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2869 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u2871 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2871))))

# 1675 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2873 : string) (dtb_u_u2874 : string) (dtb_u_u2875 : string) (dtb_u_u2876 : string) (dtb_u_u2882 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2887 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2890 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2873) dtb_u_u2874) dtb_u_u2875) dtb_u_u2876) dtb_u_u2882) dtb_u_u2887) in (let dtb_u_u2898 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2873) dtb_u_u2874) dtb_u_u2875) dtb_u_u2876) dtb_u_u2882) dtb_u_u2890) dtb_u_u2887) in (let dtb_u_u2900 = { f_SplitInputs_siClosure = dtb_u_u2890; f_SplitInputs_siDepIfaces = dtb_u_u2898 } in dtb_u_u2900)))))))

# 1675 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2890 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2898 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2890) _u_ueffTok) in (let dtb_u_u2900 = { f_SplitInputs_siClosure = dtb_u_u2890; f_SplitInputs_siDepIfaces = dtb_u_u2898 } in dtb_u_u2900))))

# 153 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2902 : string) (dtb_u_u2903 : string) (dtb_u_u2904 : string) (dtb_u_u2905 : string) (dtb_u_u2906 : string) (dtb_u_u2913 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2914 : string) (dtb_u_u2915 : bool) (dtb_u_u2916 : string) -> (Obj.repr ((fun (dtb_u_u2921 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2924 = ((((((v_splitInputsOf_u_udirect dtb_u_u2902) dtb_u_u2904) dtb_u_u2905) dtb_u_u2906) dtb_u_u2913) dtb_u_u2921) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u2902) dtb_u_u2903) dtb_u_u2904) dtb_u_u2905) dtb_u_u2906) dtb_u_u2924) dtb_u_u2913) dtb_u_u2914) dtb_u_u2915) dtb_u_u2916)) dtb_u_u2921))))))

# 153 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2924 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2924) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 802 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__468; f_ToolContext_tcDepHashes = dtb__469; f_ToolContext_tcNeeded = dtb__470; f_ToolContext_tcOwnNames = dtb__471; f_ToolContext_tcStats = dtb__472 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 803 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__473; f_ToolContext_tcDepHashes = dtb__474; f_ToolContext_tcNeeded = dtb__475; f_ToolContext_tcOwnNames = dtb__476; f_ToolContext_tcStats = dtb__477 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__478; f_ToolContext_tcDepHashes = dtb__479; f_ToolContext_tcNeeded = dtb__480; f_ToolContext_tcOwnNames = dtb__481; f_ToolContext_tcStats = dtb__482 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 807 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__483; f_ToolContext_tcDepHashes = dtb__484; f_ToolContext_tcNeeded = dtb__485; f_ToolContext_tcOwnNames = dtb__486; f_ToolContext_tcStats = dtb__487 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__488; f_ToolContext_tcDepHashes = dtb__489; f_ToolContext_tcNeeded = dtb__490; f_ToolContext_tcOwnNames = dtb__491; f_ToolContext_tcStats = dtb__492 } -> dtb__492
  | _ -> failwith "DT: impossible branch"
))

# 1671 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__493; f_SplitInputs_siDepIfaces = dtb__494 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 1672 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__495; f_SplitInputs_siDepIfaces = dtb__496 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))
