open Vuna_runtime
type t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 131 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 131 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 128 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 128 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 170 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 183 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 251 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 292 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 292 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 264 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u149 : string) (dtb_u_u150 : string) (dtb_u_u151 : string) (dtb_u_u156 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u157 : string) (dtb_u_u158 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect dtb_u_u149) dtb_u_u151) dtb_u_u157) dtb_u_u163) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u149) dtb_u_u150) dtb_u_u151) dtb_u_u156) dtb_u_u163) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect dtb_u_u149) (String.concat "" [dtb_u_u157; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) dtb_u_u163) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u149) dtb_u_u157) dtb_u_u158) dtb_u_u163) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (Driver_dSplit.v_splitGraph dtb_u_u158) in (let dtb_u_u199 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u207 = (((((v_copyFfiFiles_u_udirect dtb_u_u149) dtb_u_u151) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u156)) dtb_u_u157) dtb_u_u163) in (let dtb_u_u215 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u149) (dtb_u_u157 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u198) dtb_u_u207)) dtb_u_u163) in (let dtb_u_u216 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u218 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u218)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 264 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u166 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u174 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u182 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u174 ^ "\n")) _u_ueffTok) in (let dtb_u_u183 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u191 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (let dtb_u_u194 = (Base_dDiag.C_Check_ErrC (dtb_u_u192)) in dtb_u_u194)
  | Base_dDiag.C_Check_OkC (dtb_u_u196) -> (let dtb_u_u197 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u198 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u199 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u207 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u215 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u198) dtb_u_u207)) _u_ueffTok) in (let dtb_u_u216 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u218 = (Base_dDiag.C_Check_OkC (dtb_u_u196)) in dtb_u_u218)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 320 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u220 : string) (dtb_u_u223 : string) (dtb_u_u224 : string) (dtb_u_u225 : string) -> (Obj.repr ((fun (dtb_u_u230 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u233 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u220) dtb_u_u223) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u224, B_dData_dList.C_List_Nil))))))) dtb_u_u230) in (let dtb_u_u235 = (if (dtb_u_u233 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u225; ": sh build.sh "; dtb_u_u224; " failed in "; dtb_u_u223; " (exit "; (string_of_int dtb_u_u233); ")"]))) in dtb_u_u235))))))

# 320 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u233 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u235 = (if (dtb_u_u233 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u233); ")"]))) in dtb_u_u235)))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 344 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 364 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__37)
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 378 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> dtb__38
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 399 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 402 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 417 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> dtb__39
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 424 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 431 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 436 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 456 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u260 : string) (dtb_u_u261 : string) (dtb_u_u262 : string) (dtb_u_u263 : string) (dtb_u_u269 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u270 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u275 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u278 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u275) in (let dtb_u_u286 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u261) dtb_u_u275) in (let dtb_u_u294 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u260) dtb_u_u269) dtb_u_u270) dtb_u_u275) in (let dtb_u_u302 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u261) dtb_u_u275) in (let dtb_u_u303 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u294)) in (let dtb_u_u304 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u270)) in (let dtb_u_u305 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u304) dtb_u_u303)) dtb_u_u294) in (let dtb_u_u306 = (v_srcTblOf dtb_u_u305) in (let dtb_u_u307 = ((B_dData_dList.v_map (v_withAddr dtb_u_u306)) dtb_u_u305) in (let dtb_u_u313 = Obj.obj ((let dtb_u_u316 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u305)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u302 - dtb_u_u286) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u316))))) in (let dtb_u_u318 = (dtb_u_u313 dtb_u_u275) in (let dtb_u_u326 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u275) in (let dtb_u_u327 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u307) in (let dtb_u_u328 = (Driver_dGraph.v_graphStats dtb_u_u327) in (let dtb_u_u329 = (match (Driver_dGraph.v_graphLayers dtb_u_u327) with
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (string_of_int (B_dData_dList.v_length dtb_u_u334))
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u330 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u329])) else 0) in (let dtb_u_u332 = dtb_u_u307 in dtb_u_u332)))))))))))))))))))))

# 456 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u278 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u286 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u294 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u302 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u303 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u294)) in (let dtb_u_u304 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u305 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u304) dtb_u_u303)) dtb_u_u294) in (let dtb_u_u306 = (v_srcTblOf dtb_u_u305) in (let dtb_u_u307 = ((B_dData_dList.v_map (v_withAddr dtb_u_u306)) dtb_u_u305) in (let dtb_u_u313 = Obj.obj ((let dtb_u_u316 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u305)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u302 - dtb_u_u286) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u316))))) in (let dtb_u_u318 = (dtb_u_u313 _u_ueffTok) in (let dtb_u_u326 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u327 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u307) in (let dtb_u_u328 = (Driver_dGraph.v_graphStats dtb_u_u327) in (let dtb_u_u329 = (match (Driver_dGraph.v_graphLayers dtb_u_u327) with
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (string_of_int (B_dData_dList.v_length dtb_u_u334))
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u330 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u328).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u329])) else 0) in (let dtb_u_u332 = dtb_u_u307 in dtb_u_u332))))))))))))))))))

# 506 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u336 : string) (dtb_u_u337 : string) (dtb_u_u341 : string) -> (Obj.repr ((fun (dtb_u_u346 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u347 = Obj.obj ((let dtb_u_u350 = (dtb_u_u341 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u351 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u350))))) in (let dtb_u_u352 = (dtb_u_u347 dtb_u_u346) in (let dtb_u_u360 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u336) dtb_u_u352) dtb_u_u346) in (let dtb_u_u366 = Obj.obj ((if dtb_u_u360 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u336) dtb_u_u352) else (let dtb_u_u369 = "" in (Obj.repr ((fun (dtb_u_u370 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u369)))))) in (let dtb_u_u371 = (dtb_u_u366 dtb_u_u346) in (let dtb_u_u379 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u336) dtb_u_u337) dtb_u_u346) in (let dtb_u_u381 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u371)); "|"; dtb_u_u379; "|"])) in dtb_u_u381)))))))))))

# 506 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u347 = Obj.obj ((let dtb_u_u350 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u351 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u350))))) in (let dtb_u_u352 = (dtb_u_u347 _u_ueffTok) in (let dtb_u_u360 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u352) _u_ueffTok) in (let dtb_u_u366 = Obj.obj ((if dtb_u_u360 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u352) else (let dtb_u_u369 = "" in (Obj.repr ((fun (dtb_u_u370 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u369)))))) in (let dtb_u_u371 = (dtb_u_u366 _u_ueffTok) in (let dtb_u_u379 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u381 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u371)); "|"; dtb_u_u379; "|"])) in dtb_u_u381))))))))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u383 : string) (dtb_u_u384 : string) (dtb_u_u388 : Frontend_dPackages_dPkg.t_PackageContext) -> ((Base_dWalk.v_mapEff (fun (dtb_u_u389 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u397 = ((((v_rootEnvHashOf_u_udirect dtb_u_u383) dtb_u_u384) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u389)) dtb_u_u394) in (let dtb_u_u399 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u389); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u389); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u389)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u397); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u389) } in dtb_u_u399))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u388)))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u389 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u397 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u389)) dtb_u_u394) in (let dtb_u_u399 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u389); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u389); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u389)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u397); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u389) } in dtb_u_u399))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 548 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__64))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u406) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u406))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u407 : string) (dtb_u_u410 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u411 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u416 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u419 = ((((v_moduleStateDirEff_u_udirect dtb_u_u407) dtb_u_u410) dtb_u_u411) dtb_u_u416) in (let dtb_u_u421 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u419) in dtb_u_u421))))))

# 555 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u419 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u421 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u419) in dtb_u_u421)))

# 562 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u423 : string) (dtb_u_u424 : string) (dtb_u_u428 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u433 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u436 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u423) dtb_u_u424) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u428)) dtb_u_u433) in (let dtb_u_u437 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u436) in (let dtb_u_u445 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u423) dtb_u_u437) dtb_u_u433) in (let dtb_u_u447 = dtb_u_u437 in dtb_u_u447))))))))

# 562 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u436 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u437 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u436) in (let dtb_u_u445 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u437) _u_ueffTok) in (let dtb_u_u447 = dtb_u_u437 in dtb_u_u447)))))

# 573 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCoreDirEff = (fun (dtb_u_u449 : string) (dtb_u_u450 : string) (dtb_u_u454 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u459 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u462 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u449) dtb_u_u450) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u454)) dtb_u_u459) in (let dtb_u_u463 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u462) in (let dtb_u_u471 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u449) dtb_u_u463) dtb_u_u459) in (let dtb_u_u473 = dtb_u_u463 in dtb_u_u473))))))))

# 573 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCoreDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u462 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u463 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u462) in (let dtb_u_u471 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u463) _u_ueffTok) in (let dtb_u_u473 = dtb_u_u463 in dtb_u_u473)))))

# 585 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreAddrOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("core", (B_dData_dList.C_List__x58__x58_ (Driver_dCache.v_coreObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmAddr, B_dData_dList.C_List_Nil))))))))

# 589 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreWriteEnabled = (fun (dtb_u_u476 : string) -> (Obj.repr ((fun (dtb_u_u483 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u486 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u476) "VUNA_CORE_WRITE") dtb_u_u483) in (let dtb_u_u488 = (dtb_u_u486 <> "0") in dtb_u_u488))))))

# 589 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u486 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_WRITE") _u_ueffTok) in (let dtb_u_u488 = (dtb_u_u486 <> "0") in dtb_u_u488)))

# 596 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreSelfTestRequested = (fun (dtb_u_u490 : string) -> (Obj.repr ((fun (dtb_u_u497 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u500 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u490) "VUNA_CORE_SELFTEST") dtb_u_u497) in (let dtb_u_u502 = (dtb_u_u500 = "1") in dtb_u_u502))))))

# 596 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u500 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_SELFTEST") _u_ueffTok) in (let dtb_u_u502 = (dtb_u_u500 = "1") in dtb_u_u502)))

# 603 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreRoundtripOk = (fun (payload : string) -> (match (Driver_dCache.v_decCoreObjectComplete payload) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (((Driver_dCache.v_encCoreObject (B_dData_dPair.v_firstOf dtb__79)) (B_dData_dPair.v_secondOf dtb__79)) = payload)
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCoreObjectEff = (fun (dtb_u_u506 : string) (dtb_u_u507 : string) (dtb_u_u511 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u512 : Loader_dClosure.t_ClosureMod) (dtb_u_u513 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u521 = ((v_coreWriteEnabled_u_udirect dtb_u_u507) dtb_u_u518) in (if (B_dData_dBool.v_not dtb_u_u521) then (let dtb_u_u523 = 0 in dtb_u_u523) else (let dtb_u_u532 = ((v_coreSelfTestRequested_u_udirect dtb_u_u507) dtb_u_u518) in (let dtb_u_u533 = ((Driver_dCache.v_encCoreObject (Driver_dIface.v_miCachedOf dtb_u_u513)) (Driver_dIface.v_miDefLocsOf dtb_u_u513)) in (let dtb_u_u534 = (if dtb_u_u532 then (v_coreRoundtripOk dtb_u_u533) else true) in (let dtb_u_u535 = (if dtb_u_u534 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("core-selftest=mismatch " ^ (Driver_dIface.v_miNameOf dtb_u_u513))) else 0)) in (let dtb_u_u536 = (if dtb_u_u534 then 0 else ((Base_dObs.v_obsCounter "vuna.counter.core.selftest.mismatch") 1)) in (if (B_dData_dBool.v_not dtb_u_u534) then (let dtb_u_u538 = 0 in dtb_u_u538) else (let dtb_u_u547 = ((((v_ownCoreDirEff_u_udirect dtb_u_u506) dtb_u_u507) dtb_u_u511) dtb_u_u518) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u506) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u547; "/"; (v_coreAddrOf dtb_u_u512)])) dtb_u_u533))) dtb_u_u518))))))))))))))

# 610 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCoreObjectEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u521 = ((v_coreWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u521) then (let dtb_u_u523 = 0 in dtb_u_u523) else (let dtb_u_u532 = ((v_coreSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u533 = ((Driver_dCache.v_encCoreObject (Driver_dIface.v_miCachedOf mi)) (Driver_dIface.v_miDefLocsOf mi)) in (let dtb_u_u534 = (if dtb_u_u532 then (v_coreRoundtripOk dtb_u_u533) else true) in (let dtb_u_u535 = (if dtb_u_u534 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("core-selftest=mismatch " ^ (Driver_dIface.v_miNameOf mi))) else 0)) in (let dtb_u_u536 = (if dtb_u_u534 then 0 else ((Base_dObs.v_obsCounter "vuna.counter.core.selftest.mismatch") 1)) in (if (B_dData_dBool.v_not dtb_u_u534) then (let dtb_u_u538 = 0 in dtb_u_u538) else (let dtb_u_u547 = ((((v_ownCoreDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u547; "/"; (v_coreAddrOf m)])) dtb_u_u533))) _u_ueffTok)))))))))))

# 632 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u548 : string) (dtb_u_u551 : string) (dtb_u_u552 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u548) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u551; "/"; dtb_u_u552])) dtb_u_u557) in (let dtb_u_u562 = (match dtb_u_u560 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u564) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u564)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u562)))))))

# 632 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u557) in (let dtb_u_u562 = (match dtb_u_u560 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u564) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u564)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u562))))))) _u_ueffTok))

# 644 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u565 : string) (dtb_u_u566 : string) (dtb_u_u570 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u571 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u576 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u579 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u566) dtb_u_u570) dtb_u_u571) dtb_u_u576) in ((Obj.magic (((v_readIfaceInEff dtb_u_u565) dtb_u_u579) (dtb_u_u571).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u576))))))

# 644 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u579 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((v_readIfaceInEff nFs) dtb_u_u579) (m).Loader_dClosure.f_ClosureMod_cmAddr)) _u_ueffTok)))

# 666 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u580 : string) (dtb_u_u581 : string) (dtb_u_u585 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u586 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u586 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u587, dtb_u_u588) -> (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u596 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u580) dtb_u_u581) dtb_u_u585) dtb_u_u587) dtb_u_u593) in (let dtb_u_u604 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u580) dtb_u_u581) dtb_u_u585) dtb_u_u588) dtb_u_u593) in (let dtb_u_u606 = (match dtb_u_u596 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u604
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u608) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u608, dtb_u_u604))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u610 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u611 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u610))))
  | _ -> failwith "DT: impossible branch"
))
# 666 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u587, dtb_u_u588) -> (let dtb_u_u596 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u587) _u_ueffTok) in (let dtb_u_u604 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u588) _u_ueffTok) in (let dtb_u_u606 = (match dtb_u_u596 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u604
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u608) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u608, dtb_u_u604))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u606)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u610 = B_dData_dList.C_List_Nil in dtb_u_u610)
  | _ -> failwith "DT: impossible branch"
))

# 678 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 681 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 684 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u614 : string) (dtb_u_u615 : string) (dtb_u_u619 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u620 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u625 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u628 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u614) dtb_u_u615) dtb_u_u619) dtb_u_u620) dtb_u_u625) in (let dtb_u_u630 = { B_dData_dPair.f_Pair_first = (dtb_u_u620).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u628 } in dtb_u_u630))))))

# 684 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u628 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u630 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u628 } in dtb_u_u630)))

# 694 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__100; B_dData_dPair.f_Pair_second = dtb__101 } -> (match dtb__101 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 690 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> ((v_countIfaceHit dtb__103) + (v_countIfaceHits dtb__104))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__105 with
  | { B_dData_dPair.f_Pair_first = dtb__107; B_dData_dPair.f_Pair_second = dtb__108 } -> (if (dtb__107 = mc0) then dtb__108 else ((v_lookupPlanned mc0) dtb__106))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__109, dtb__110) -> (match ((v_lookupPlanned (dtb__109).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> (B_dData_dList.C_List__x58__x58_ (dtb__111, ((v_collectPlanned dtb__110) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__110) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u650 : string) (dtb_u_u651 : string) (dtb_u_u655 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u656 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u656) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u657) -> ((((v_readIfaceListPartialSeq dtb_u_u650) dtb_u_u651) dtb_u_u655) dtb_u_u656)
  | Base_dDiag.C_Check_OkC (dtb_u_u658) -> (let dtb_u_u659 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u658) in (Obj.repr ((fun (dtb_u_u664 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u668 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u667 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u650) dtb_u_u651) dtb_u_u655) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u667))))) dtb_u_u659) dtb_u_u664) in (let dtb_u_u674 = Obj.obj ((let dtb_u_u677 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u656)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u668)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u668) - (v_countIfaceHits dtb_u_u668)))])) else 0) in (Obj.repr ((fun (dtb_u_u678 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u677))))) in (let dtb_u_u679 = (dtb_u_u674 dtb_u_u664) in (let dtb_u_u681 = ((v_collectPlanned dtb_u_u656) dtb_u_u668) in dtb_u_u681))))))))
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u657) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u658) -> (let dtb_u_u659 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u658) in (let dtb_u_u668 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u667 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u667))))) dtb_u_u659) _u_ueffTok) in (let dtb_u_u674 = Obj.obj ((let dtb_u_u677 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u668)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u668) - (v_countIfaceHits dtb_u_u668)))])) else 0) in (Obj.repr ((fun (dtb_u_u678 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u677))))) in (let dtb_u_u679 = (dtb_u_u674 _u_ueffTok) in (let dtb_u_u681 = ((v_collectPlanned mods) dtb_u_u668) in dtb_u_u681)))))
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u683 : string) (dtb_u_u684 : string) (dtb_u_u688 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u689 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u689 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u690, dtb_u_u691) -> (Obj.repr ((fun (dtb_u_u696 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u699 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u683) dtb_u_u684) dtb_u_u688) dtb_u_u690) dtb_u_u696) in (match dtb_u_u699 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u700 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u701 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u709 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u696) in (let dtb_u_u711 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u711))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u713) -> (let dtb_u_u721 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u696) in (let dtb_u_u729 = (((((v_readIfaceListInEff_u_udirect dtb_u_u683) dtb_u_u684) dtb_u_u688) dtb_u_u691) dtb_u_u696) in (let dtb_u_u731 = (match dtb_u_u729 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u733) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u713, dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u731)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u735 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u736 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u735))))
  | _ -> failwith "DT: impossible branch"
))
# 709 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u690, dtb_u_u691) -> (let dtb_u_u699 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u690) _u_ueffTok) in (match dtb_u_u699 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u700 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u701 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u690).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u709 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u711 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u711))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u713) -> (let dtb_u_u721 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u729 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u691) _u_ueffTok) in (let dtb_u_u731 = (match dtb_u_u729 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u733) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u713, dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u731)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u735 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u735)
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u737 : string) (dtb_u_u738 : string) (dtb_u_u739 : string) (dtb_u_u740 : string) (dtb_u_u746 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u751 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u754 = ((((v_rootPkgTableEff_u_udirect dtb_u_u737) dtb_u_u739) dtb_u_u746) dtb_u_u751) in (let dtb_u_u762 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u737) dtb_u_u738) dtb_u_u739) dtb_u_u740) dtb_u_u746) dtb_u_u754) dtb_u_u751) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u737) dtb_u_u739) dtb_u_u746) dtb_u_u762)) dtb_u_u751)))))))

# 532 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u754 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u762 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u754) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u762)) _u_ueffTok))))

# 733 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 736 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 766 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 769 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 776 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 779 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 782 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 785 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (if ((B_dData_dList.v_memName (dtb__134).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__135) mc1) else ((v_distinctPkgs dtb__135) (B_dData_dList.C_List__x58__x58_ ((dtb__134).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 791 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u781 : string) (dtb_u_u782 : string) (dtb_u_u786 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u787 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u787 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u788, dtb_u_u789) -> (Obj.repr ((fun (dtb_u_u794 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u797 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u781) dtb_u_u782) dtb_u_u786) dtb_u_u788) dtb_u_u794) in (let dtb_u_u805 = (((((v_probePairs_u_udirect dtb_u_u781) dtb_u_u782) dtb_u_u786) dtb_u_u789) dtb_u_u794) in (match dtb_u_u797 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u813 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u794) in (let dtb_u_u815 = dtb_u_u805 in dtb_u_u815))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u817) -> (let dtb_u_u825 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u794) in (let dtb_u_u827 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u788; B_dData_dPair.f_Pair_second = dtb_u_u817 }, dtb_u_u805)) in dtb_u_u827))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u830 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u831 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u830))))
  | _ -> failwith "DT: impossible branch"
))
# 791 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u788, dtb_u_u789) -> (let dtb_u_u797 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u788) _u_ueffTok) in (let dtb_u_u805 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u789) _u_ueffTok) in (match dtb_u_u797 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u813 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u815 = dtb_u_u805 in dtb_u_u815))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u817) -> (let dtb_u_u825 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u827 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u788; B_dData_dPair.f_Pair_second = dtb_u_u817 }, dtb_u_u805)) in dtb_u_u827))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u830 = B_dData_dList.C_List_Nil in dtb_u_u830)
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__147) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__147)) else ((v_findDepPackage mc0) dtb__148))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 874 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if ((B_dData_dList.v_memName dtb__149) dtb__150) then true else (v_duplicateNamesOf dtb__150))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 871 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 888 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__151) = mc0) then (dtb__151).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__152))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__153; Frontend_dAst.f_Import_importIsQualified = dtb__154; Frontend_dAst.f_Import_importAlias = dtb__155; Frontend_dAst.f_Import_importRef = dtb__156 } -> dtb__153
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u850 : string) (dtb_u_u853 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u854 : string) (dtb_u_u855 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u860 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u863 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u850) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u853)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u853)) dtb_u_u854) dtb_u_u855) dtb_u_u860) in (let dtb_u_u865 = (match dtb_u_u863 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u855)
  | Base_dDiag.C_Check_OkC (dtb_u_u868) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u855) dtb_u_u868))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u865))))))

# 919 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u863 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u865 = (match dtb_u_u863 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u868) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u868))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u865)))

# 904 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u869 : string) (dtb_u_u870 : string) (dtb_u_u871 : string) (dtb_u_u876 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u877 : string) (dtb_u_u878 : string) -> (Obj.repr ((fun (dtb_u_u883 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u886 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u869) dtb_u_u877) dtb_u_u878) dtb_u_u883) in (match dtb_u_u886 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u887) -> (let dtb_u_u889 = B_dData_dList.C_List_Nil in dtb_u_u889)
  | Base_dDiag.C_Check_OkC (dtb_u_u891) -> (let dtb_u_u892 = (B_dData_dPair.v_firstOf dtb_u_u891) in (let dtb_u_u893 = (dtb_u_u892).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u894 = (dtb_u_u892).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u895 = dtb_u_u893 in (match dtb_u_u895 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u869) dtb_u_u876) "") dtb_u_u894)) dtb_u_u883)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u896) -> (match dtb_u_u896 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u897; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u898; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u899; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u900; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u901; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u902; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u903 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u869) dtb_u_u876) dtb_u_u897) dtb_u_u894)) dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 904 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u886 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u886 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u887) -> (let dtb_u_u889 = B_dData_dList.C_List_Nil in dtb_u_u889)
  | Base_dDiag.C_Check_OkC (dtb_u_u891) -> (let dtb_u_u892 = (B_dData_dPair.v_firstOf dtb_u_u891) in (let dtb_u_u893 = (dtb_u_u892).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u894 = (dtb_u_u892).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u895 = dtb_u_u893 in (match dtb_u_u895 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u894)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u896) -> (match dtb_u_u896 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u897; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u898; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u899; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u900; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u901; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u902; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u903 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u897) dtb_u_u894)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 934 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u904 : string) -> (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u914 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u904) "VUNA_IFACE_TOOL") dtb_u_u911) in (let dtb_u_u916 = (dtb_u_u914 <> "0") in dtb_u_u916))))))

# 934 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u914 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u916 = (dtb_u_u914 <> "0") in dtb_u_u916)))

# 945 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 948 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 942 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 951 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 955 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 989 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u927 : string) (dtb_u_u928 : string) (dtb_u_u929 : string) (dtb_u_u930 : string) (dtb_u_u936 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u936).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u937) -> (let dtb_u_u939 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u940 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u939))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u927) dtb_u_u928) dtb_u_u929) dtb_u_u930) dtb_u_u936)
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u937) -> (let dtb_u_u939 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u939)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1020 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u941 : string) (dtb_u_u944 : string) -> (Obj.repr ((fun (dtb_u_u949 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u952 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u941) dtb_u_u944) dtb_u_u949) in (let dtb_u_u958 = Obj.obj ((((fun dtb_u_u962 dtb_u_u963 -> (Obj.repr ((fun (dtb_u_u964 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u965 = Obj.obj (dtb_u_u963) in (dtb_u_u962 (dtb_u_u965 dtb_u_u964))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u941) dtb_u_u944))) in (let dtb_u_u966 = (dtb_u_u958 dtb_u_u949) in (let dtb_u_u972 = Obj.obj ((((fun dtb_u_u976 dtb_u_u977 -> (Obj.repr ((fun (dtb_u_u978 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u979 = Obj.obj (dtb_u_u977) in (dtb_u_u976 (dtb_u_u979 dtb_u_u978))))))) (fun (dtb_u_u980 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u980))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u941) dtb_u_u944))) in (let dtb_u_u981 = (dtb_u_u972 dtb_u_u949) in (let dtb_u_u983 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u944; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u952); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u966; Driver_dIface.f_SourceInfo_siSize = dtb_u_u981 } in dtb_u_u983))))))))))

# 1020 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u952 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u958 = Obj.obj ((((fun dtb_u_u962 dtb_u_u963 -> (Obj.repr ((fun (dtb_u_u964 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u965 = Obj.obj (dtb_u_u963) in (dtb_u_u962 (dtb_u_u965 dtb_u_u964))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u966 = (dtb_u_u958 _u_ueffTok) in (let dtb_u_u972 = Obj.obj ((((fun dtb_u_u976 dtb_u_u977 -> (Obj.repr ((fun (dtb_u_u978 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u979 = Obj.obj (dtb_u_u977) in (dtb_u_u976 (dtb_u_u979 dtb_u_u978))))))) (fun (dtb_u_u980 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u980))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u981 = (dtb_u_u972 _u_ueffTok) in (let dtb_u_u983 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u952); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u966; Driver_dIface.f_SourceInfo_siSize = dtb_u_u981 } in dtb_u_u983)))))))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u985 : string) -> (Obj.repr ((fun (dtb_u_u992 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u995 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u985) dtb_u_u992) in (let dtb_u_u997 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u995 / 1000000) in dtb_u_u997))))))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u995 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u997 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u995 / 1000000) in dtb_u_u997)))

# 1036 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1041 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u999 : string) (dtb_u_u1002 : int) (dtb_u_u1003 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1004 = (Driver_dIface.v_siPathOf dtb_u_u1003) in (Obj.repr ((fun (dtb_u_u1009 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1012 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u999) dtb_u_u1004) dtb_u_u1009) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1012) false) then (let dtb_u_u1014 = false in dtb_u_u1014) else (let dtb_u_u1021 = Obj.obj ((((fun dtb_u_u1025 dtb_u_u1026 -> (Obj.repr ((fun (dtb_u_u1027 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1028 = Obj.obj (dtb_u_u1026) in (dtb_u_u1025 (dtb_u_u1028 dtb_u_u1027))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u999) dtb_u_u1004))) in (let dtb_u_u1029 = (dtb_u_u1021 dtb_u_u1009) in (let dtb_u_u1035 = Obj.obj ((((fun dtb_u_u1039 dtb_u_u1040 -> (Obj.repr ((fun (dtb_u_u1041 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1042 = Obj.obj (dtb_u_u1040) in (dtb_u_u1039 (dtb_u_u1042 dtb_u_u1041))))))) (fun (dtb_u_u1043 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1043))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u999) dtb_u_u1004))) in (let dtb_u_u1044 = (dtb_u_u1035 dtb_u_u1009) in (if (if (if (dtb_u_u1029 = (Driver_dIface.v_siMtimeOf dtb_u_u1003)) then (dtb_u_u1044 = (Driver_dIface.v_siSizeOf dtb_u_u1003)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1003) + v_mtimeSafetyWindowSec) <= dtb_u_u1002) else false) then (let dtb_u_u1046 = true in dtb_u_u1046) else (let dtb_u_u1055 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u999) dtb_u_u1004) dtb_u_u1009) in (let dtb_u_u1057 = ((Driver_dIface.v_payloadDigest dtb_u_u1055) = (Driver_dIface.v_siHashOf dtb_u_u1003)) in dtb_u_u1057))))))))))))))

# 1041 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1004 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1012 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1004) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1012) false) then (let dtb_u_u1014 = false in dtb_u_u1014) else (let dtb_u_u1021 = Obj.obj ((((fun dtb_u_u1025 dtb_u_u1026 -> (Obj.repr ((fun (dtb_u_u1027 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1028 = Obj.obj (dtb_u_u1026) in (dtb_u_u1025 (dtb_u_u1028 dtb_u_u1027))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1004))) in (let dtb_u_u1029 = (dtb_u_u1021 _u_ueffTok) in (let dtb_u_u1035 = Obj.obj ((((fun dtb_u_u1039 dtb_u_u1040 -> (Obj.repr ((fun (dtb_u_u1041 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1042 = Obj.obj (dtb_u_u1040) in (dtb_u_u1039 (dtb_u_u1042 dtb_u_u1041))))))) (fun (dtb_u_u1043 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1043))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1004))) in (let dtb_u_u1044 = (dtb_u_u1035 _u_ueffTok) in (if (if (if (dtb_u_u1029 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1044 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1046 = true in dtb_u_u1046) else (let dtb_u_u1055 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1004) _u_ueffTok) in (let dtb_u_u1057 = ((Driver_dIface.v_payloadDigest dtb_u_u1055) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1057)))))))))))

# 1061 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1059 : string) (dtb_u_u1062 : int) (dtb_u_u1063 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1063 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1064, dtb_u_u1065) -> (Obj.repr ((fun (dtb_u_u1070 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1073 = ((((v_sourceFresh_u_udirect dtb_u_u1059) dtb_u_u1062) dtb_u_u1064) dtb_u_u1070) in (if dtb_u_u1073 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1059) dtb_u_u1062) dtb_u_u1065)) dtb_u_u1070) else (let dtb_u_u1075 = false in dtb_u_u1075))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1078 = true in (Obj.repr ((fun (dtb_u_u1079 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1078))))
  | _ -> failwith "DT: impossible branch"
))
# 1061 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1064, dtb_u_u1065) -> (let dtb_u_u1073 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1064) _u_ueffTok) in (if dtb_u_u1073 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1065)) _u_ueffTok) else (let dtb_u_u1075 = false in dtb_u_u1075)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1078 = true in dtb_u_u1078)
  | _ -> failwith "DT: impossible branch"
))

# 1110 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1080 : string) (dtb_u_u1083 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1089 = Obj.obj ((((fun dtb_u_u1093 dtb_u_u1094 -> (Obj.repr ((fun (dtb_u_u1095 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1096 = Obj.obj (dtb_u_u1094) in (dtb_u_u1093 (dtb_u_u1096 dtb_u_u1095))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1080) (dtb_u_u1083).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1097 = (dtb_u_u1089 dtb_u_u1088) in (let dtb_u_u1103 = Obj.obj ((((fun dtb_u_u1107 dtb_u_u1108 -> (Obj.repr ((fun (dtb_u_u1109 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1110 = Obj.obj (dtb_u_u1108) in (dtb_u_u1107 (dtb_u_u1110 dtb_u_u1109))))))) (fun (dtb_u_u1111 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1111))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1080) (dtb_u_u1083).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1112 = (dtb_u_u1103 dtb_u_u1088) in (let dtb_u_u1114 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1083).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1083).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1097; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1112 } in dtb_u_u1114)))))))))

# 1110 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1089 = Obj.obj ((((fun dtb_u_u1093 dtb_u_u1094 -> (Obj.repr ((fun (dtb_u_u1095 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1096 = Obj.obj (dtb_u_u1094) in (dtb_u_u1093 (dtb_u_u1096 dtb_u_u1095))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1097 = (dtb_u_u1089 _u_ueffTok) in (let dtb_u_u1103 = Obj.obj ((((fun dtb_u_u1107 dtb_u_u1108 -> (Obj.repr ((fun (dtb_u_u1109 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1110 = Obj.obj (dtb_u_u1108) in (dtb_u_u1107 (dtb_u_u1110 dtb_u_u1109))))))) (fun (dtb_u_u1111 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1111))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1112 = (dtb_u_u1103 _u_ueffTok) in (let dtb_u_u1114 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1097; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1112 } in dtb_u_u1114))))))

# 1135 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__206)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1204 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1335 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1121 : string) -> (Obj.repr ((fun (dtb_u_u1128 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1121) "VUNA_ELAB_FULL") dtb_u_u1128) in (let dtb_u_u1133 = (dtb_u_u1131 = "1") in dtb_u_u1133))))))

# 1335 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1133 = (dtb_u_u1131 = "1") in dtb_u_u1133)))

# 1343 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1135 : string) -> (Obj.repr ((fun (dtb_u_u1142 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1145 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1135) "VUNA_IFACE_AUDIT") dtb_u_u1142) in (let dtb_u_u1147 = (dtb_u_u1145 = "1") in dtb_u_u1147))))))

# 1343 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1145 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1147 = (dtb_u_u1145 = "1") in dtb_u_u1147)))

# 1353 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__211) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__211))
  | Base_dDiag.C_Check_OkC (dtb__212) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1359 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__213) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__213))
  | Base_dDiag.C_Check_OkC (dtb__214) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__214)))
  | _ -> failwith "DT: impossible branch"
))

# 1363 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__215, dtb__216) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__216) B_dData_dList.C_List_Nil) then dtb__215 else (String.concat "" [dtb__215; "\n"; (v_joinLines dtb__216)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1369 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1390 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1162 : string) (dtb_u_u1163 : string) (dtb_u_u1164 : string) (dtb_u_u1169 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1170 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u1169).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1175 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1178 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u1162) dtb_u_u1163) dtb_u_u1164) dtb_u_u1169) dtb_u_u1175) in (let dtb_u_u1186 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u1162) dtb_u_u1163) dtb_u_u1175) in (let dtb_u_u1188 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1170); "|"; dtb_u_u1186; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u1178))])) in dtb_u_u1188))))))))

# 1390 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1170 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1178 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1186 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1188 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1170); "|"; dtb_u_u1186; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u1178))])) in dtb_u_u1188)))))

# 347 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1190 : string) (dtb_u_u1191 : string) (dtb_u_u1192 : string) (dtb_u_u1197 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1202 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1205 = (((((v_packageEnvHash_u_udirect dtb_u_u1190) dtb_u_u1191) dtb_u_u1192) dtb_u_u1197) dtb_u_u1202) in (let dtb_u_u1206 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1197); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1197); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1197)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1205); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1197) } in (let dtb_u_u1226 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1214 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1219 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1222 = (((((v_packageEnvHash_u_udirect dtb_u_u1190) dtb_u_u1191) dtb_u_u1192) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1214)) dtb_u_u1219) in (let dtb_u_u1224 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1214); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1214); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1214)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1222); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1214) } in dtb_u_u1224))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1197)) dtb_u_u1202) in (let dtb_u_u1228 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1206, dtb_u_u1226)) in dtb_u_u1228))))))))

# 347 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1205 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1206 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1205); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1226 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1214 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1219 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1222 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1214)) dtb_u_u1219) in (let dtb_u_u1224 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1214); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1214); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1214)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1222); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1214) } in dtb_u_u1224))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1228 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1206, dtb_u_u1226)) in dtb_u_u1228)))))

# 450 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1230 : string) (dtb_u_u1231 : string) (dtb_u_u1232 : string) (dtb_u_u1233 : string) (dtb_u_u1239 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1244 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1247 = (((((v_pkgTableEff_u_udirect dtb_u_u1230) dtb_u_u1232) dtb_u_u1233) dtb_u_u1239) dtb_u_u1244) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1230) dtb_u_u1231) dtb_u_u1232) dtb_u_u1233) dtb_u_u1239) dtb_u_u1247)) dtb_u_u1244))))))

# 450 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1247 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1247)) _u_ueffTok)))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1250 : string) (dtb_u_u1251 : string) (dtb_u_u1257 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1257).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1259 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1260 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1259))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1261) -> (((((v_ifaceModsEff dtb_u_u1248) dtb_u_u1249) dtb_u_u1250) dtb_u_u1251) dtb_u_u1257)
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1259 = B_dData_dList.C_List_Nil in dtb_u_u1259)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1261) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1262 : string) (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1265 : string) (dtb_u_u1271 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1276 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1279 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1262) dtb_u_u1263) dtb_u_u1264) dtb_u_u1265) dtb_u_u1271) dtb_u_u1276) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1262) dtb_u_u1264) dtb_u_u1271) dtb_u_u1279)) dtb_u_u1276))))))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1279 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1279)) _u_ueffTok)))

# 958 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : string) (dtb_u_u1289 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1290 : string) (dtb_u_u1291 : string) -> (Obj.repr ((fun (dtb_u_u1296 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1299 = ((v_toolEnabled_u_udirect dtb_u_u1282) dtb_u_u1296) in (if dtb_u_u1299 then (let dtb_u_u1307 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1280) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1289) dtb_u_u1296) in (let dtb_u_u1315 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1280) dtb_u_u1282) dtb_u_u1283) dtb_u_u1289) dtb_u_u1290) dtb_u_u1291) dtb_u_u1296) in (let dtb_u_u1316 = ((v_importClosureOf dtb_u_u1307) dtb_u_u1315) in (let dtb_u_u1317 = (((v_toolDepModsOf dtb_u_u1289) dtb_u_u1307) dtb_u_u1316) in (let dtb_u_u1318 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1317)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1280) dtb_u_u1282) dtb_u_u1289) dtb_u_u1317)) dtb_u_u1296)))))) else (let dtb_u_u1320 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1320)))))))

# 958 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1299 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1299 then (let dtb_u_u1307 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1315 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1316 = ((v_importClosureOf dtb_u_u1307) dtb_u_u1315) in (let dtb_u_u1317 = (((v_toolDepModsOf ctx) dtb_u_u1307) dtb_u_u1316) in (let dtb_u_u1318 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1317)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1317)) _u_ueffTok)))))) else (let dtb_u_u1320 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1320))))

# 976 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 976 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1333 : string) (dtb_u_u1334 : string) (dtb_u_u1335 : string) (dtb_u_u1336 : string) (dtb_u_u1342 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1343 : t_ToolContext) (dtb_u_u1344 : string) (dtb_u_u1345 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1350 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1353 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1333) dtb_u_u1334) dtb_u_u1335) dtb_u_u1336) dtb_u_u1342) dtb_u_u1350) in (let dtb_u_u1361 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1333) dtb_u_u1342) dtb_u_u1344) dtb_u_u1345) dtb_u_u1350) in (let dtb_u_u1363 = ((v_importClosureOf dtb_u_u1353) dtb_u_u1361) in dtb_u_u1363)))))))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1353 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1361 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1363 = ((v_importClosureOf dtb_u_u1353) dtb_u_u1361) in dtb_u_u1363))))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1365 : string) (dtb_u_u1366 : string) (dtb_u_u1367 : string) (dtb_u_u1368 : string) (dtb_u_u1374 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1375 : string) (dtb_u_u1376 : string) -> (Obj.repr ((fun (dtb_u_u1381 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1384 = ((v_toolEnabled_u_udirect dtb_u_u1367) dtb_u_u1381) in (if dtb_u_u1384 then (let dtb_u_u1392 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1381) in (let dtb_u_u1400 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) dtb_u_u1368) dtb_u_u1374) dtb_u_u1381) in (let dtb_u_u1408 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1365) dtb_u_u1367) dtb_u_u1368) dtb_u_u1374) dtb_u_u1375) dtb_u_u1376) dtb_u_u1381) in (let dtb_u_u1409 = ((v_importClosureOf dtb_u_u1400) dtb_u_u1408) in (let dtb_u_u1410 = (((v_toolDepModsOf dtb_u_u1374) dtb_u_u1400) dtb_u_u1409) in (let dtb_u_u1411 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1410) in (let dtb_u_u1412 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1374) dtb_u_u1400)) in (let dtb_u_u1413 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1410)))) else 0) in (let dtb_u_u1421 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1365) dtb_u_u1367) dtb_u_u1374) dtb_u_u1410) dtb_u_u1381) in (match dtb_u_u1421 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1429 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1381) in (let dtb_u_u1431 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1431))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1433) -> (let dtb_u_u1441 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1381) in (let dtb_u_u1449 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1365)) dtb_u_u1410) dtb_u_u1381) in (let dtb_u_u1451 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1433; f_ToolContext_tcDepHashes = dtb_u_u1411; f_ToolContext_tcNeeded = dtb_u_u1409; f_ToolContext_tcOwnNames = dtb_u_u1412; f_ToolContext_tcStats = dtb_u_u1449 })) in dtb_u_u1451)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1460 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1381) in (let dtb_u_u1462 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1462))))))))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1384 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1384 then (let dtb_u_u1392 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1400 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1408 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1409 = ((v_importClosureOf dtb_u_u1400) dtb_u_u1408) in (let dtb_u_u1410 = (((v_toolDepModsOf ctx) dtb_u_u1400) dtb_u_u1409) in (let dtb_u_u1411 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1410) in (let dtb_u_u1412 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1400)) in (let dtb_u_u1413 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1410)))) else 0) in (let dtb_u_u1421 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1410) _u_ueffTok) in (match dtb_u_u1421 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1429 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1431 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1431))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1433) -> (let dtb_u_u1441 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1449 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1410) _u_ueffTok) in (let dtb_u_u1451 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1433; f_ToolContext_tcDepHashes = dtb_u_u1411; f_ToolContext_tcNeeded = dtb_u_u1409; f_ToolContext_tcOwnNames = dtb_u_u1412; f_ToolContext_tcStats = dtb_u_u1449 })) in dtb_u_u1451)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1460 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1462 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1462)))))

# 1224 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1464 : string) (dtb_u_u1465 : string) (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1473 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1474 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1473) = "") then (let dtb_u_u1476 = 0 in (Obj.repr ((fun (dtb_u_u1477 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1476)))) else (Obj.repr ((fun (dtb_u_u1482 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1485 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1464) dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) dtb_u_u1473) dtb_u_u1482) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1474)) dtb_u_u1485) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1487 = 0 in dtb_u_u1487)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1489) -> (let dtb_u_u1497 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1464) dtb_u_u1466) dtb_u_u1473) dtb_u_u1482) in (let dtb_u_u1505 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1464) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1497; "/"; (dtb_u_u1489).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1474))) dtb_u_u1482) in (let dtb_u_u1513 = ((((((v_writeCoreObjectEff_u_udirect dtb_u_u1464) dtb_u_u1466) dtb_u_u1473) dtb_u_u1489) dtb_u_u1474) dtb_u_u1482) in (let dtb_u_u1515 = 0 in dtb_u_u1515))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1224 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1476 = 0 in dtb_u_u1476) else (let dtb_u_u1485 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1485) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1487 = 0 in dtb_u_u1487)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1489) -> (let dtb_u_u1497 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1505 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1497; "/"; (dtb_u_u1489).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u1513 = ((((((v_writeCoreObjectEff_u_udirect nFs) nEnv) ctx) dtb_u_u1489) mi) _u_ueffTok) in (let dtb_u_u1515 = 0 in dtb_u_u1515))))
  | _ -> failwith "DT: impossible branch"
))))

# 1209 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u1517 : string) (dtb_u_u1518 : string) (dtb_u_u1519 : string) (dtb_u_u1520 : string) (dtb_u_u1526 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1527 : t_ToolContext) (dtb_u_u1528 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1529 : Driver_dDt.t_CheckedPackage) (dtb_u_u1530 : string) (dtb_u_u1531 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1532 = (v_ifaceLocNorm dtb_u_u1526) in (let dtb_u_u1533 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526)) dtb_u_u1531) (dtb_u_u1527).f_ToolContext_tcDepHashes) (dtb_u_u1529).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1528) (dtb_u_u1529).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1529).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1532) dtb_u_u1530) in (match dtb_u_u1533 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1534) -> (let dtb_u_u1536 = (Base_dDiag.C_Check_ErrC (dtb_u_u1534)) in (Obj.repr ((fun (dtb_u_u1537 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1536))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1538) -> (Obj.repr ((fun (dtb_u_u1543 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1546 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1517) dtb_u_u1518) dtb_u_u1519) dtb_u_u1520) dtb_u_u1526) dtb_u_u1538) dtb_u_u1543) in (let dtb_u_u1548 = (Base_dDiag.C_Check_OkC (dtb_u_u1538)) in dtb_u_u1548)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1209 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1532 = (v_ifaceLocNorm ctx) in (let dtb_u_u1533 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1532) name) in (match dtb_u_u1533 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1534) -> (let dtb_u_u1536 = (Base_dDiag.C_Check_ErrC (dtb_u_u1534)) in dtb_u_u1536)
  | Base_dDiag.C_Check_OkC (dtb_u_u1538) -> (let dtb_u_u1546 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1538) _u_ueffTok) in (let dtb_u_u1548 = (Base_dDiag.C_Check_OkC (dtb_u_u1538)) in dtb_u_u1548))
  | _ -> failwith "DT: impossible branch"
))))

# 1379 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u1550 : string) (dtb_u_u1551 : string) (dtb_u_u1552 : string) (dtb_u_u1553 : string) (dtb_u_u1559 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1564 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1567 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1550) dtb_u_u1551) dtb_u_u1552) dtb_u_u1553) dtb_u_u1559) dtb_u_u1564) in (let dtb_u_u1569 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1559) dtb_u_u1567)) in dtb_u_u1569))))))

# 1379 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1567 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1569 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1567)) in dtb_u_u1569)))

# 1416 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1571 : string) (dtb_u_u1572 : string) (dtb_u_u1573 : string) (dtb_u_u1578 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1579 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1584 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1587 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1571) dtb_u_u1572) dtb_u_u1578) dtb_u_u1579) dtb_u_u1584) in (let dtb_u_u1589 = { B_dData_dPair.f_Pair_first = dtb_u_u1579; B_dData_dPair.f_Pair_second = dtb_u_u1587 } in dtb_u_u1589))))))

# 1416 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1587 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1589 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1587 } in dtb_u_u1589)))

# 1442 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match (B_dData_dPair.v_secondOf dtb__278) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__279)
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (B_dData_dList.C_List__x58__x58_ (dtb__280, (v_readIfaces dtb__279)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1460 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (if ((B_dData_dString.v_startsWith (dtb__281 ^ ".")) mc1) then true else ((v_fromDirty dtb__282) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1455 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (if ((v_fromDirty mc0) (dtb__283).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__284))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1452 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1467 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1476 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1429 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1614 : string) (dtb_u_u1615 : string) (dtb_u_u1616 : string) (dtb_u_u1621 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1622 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1627 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1630 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1614) dtb_u_u1615) dtb_u_u1616) dtb_u_u1621)) ((v_selfModsOf dtb_u_u1621) dtb_u_u1622)) dtb_u_u1627) in (let dtb_u_u1631 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1621) dtb_u_u1622)) in (let dtb_u_u1632 = (v_readIfaces dtb_u_u1630) in (let dtb_u_u1633 = ((B_dData_dList.v_filter (fun (dtb_u_u1638 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1638) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1632))))) dtb_u_u1631) in (let dtb_u_u1634 = ((v_collectClean dtb_u_u1633) dtb_u_u1632) in (let dtb_u_u1636 = (if ((B_dData_dList.v_length dtb_u_u1634) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1634))) in dtb_u_u1636))))))))))

# 1429 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1630 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1631 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1632 = (v_readIfaces dtb_u_u1630) in (let dtb_u_u1633 = ((B_dData_dList.v_filter (fun (dtb_u_u1638 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1638) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1632))))) dtb_u_u1631) in (let dtb_u_u1634 = ((v_collectClean dtb_u_u1633) dtb_u_u1632) in (let dtb_u_u1636 = (if ((B_dData_dList.v_length dtb_u_u1634) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1634))) in dtb_u_u1636)))))))

# 223 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1639 : string) (dtb_u_u1640 : string) (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1648 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1649 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1654 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1657 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1639) dtb_u_u1641) dtb_u_u1642) dtb_u_u1648) (dtb_u_u1649).f_SplitInputs_siClosure) dtb_u_u1654) in (let dtb_u_u1659 = (match dtb_u_u1657 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1661) -> dtb_u_u1661
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1659))))))

# 223 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1657 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1659 = (match dtb_u_u1657 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1661) -> dtb_u_u1661
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1659)))

# 1422 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u1662 : string) (dtb_u_u1663 : string) (dtb_u_u1664 : string) (dtb_u_u1665 : string) (dtb_u_u1671 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1676 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1679 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1671) dtb_u_u1676) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u1662) dtb_u_u1664) dtb_u_u1665) dtb_u_u1671) dtb_u_u1679)) dtb_u_u1676))))))

# 1422 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1679 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u1679)) _u_ueffTok)))

# 1488 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u1680 : string) (dtb_u_u1681 : string) (dtb_u_u1682 : string) (dtb_u_u1683 : string) (dtb_u_u1689 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1694 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1697 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1680) dtb_u_u1681) dtb_u_u1682) dtb_u_u1683) dtb_u_u1689) dtb_u_u1694) in (let dtb_u_u1705 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1680) dtb_u_u1682) dtb_u_u1683) dtb_u_u1689)) ((v_selfModsOf dtb_u_u1689) dtb_u_u1697)) dtb_u_u1694) in (let dtb_u_u1706 = ((v_selfModsOf dtb_u_u1689) dtb_u_u1697) in (let dtb_u_u1707 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1706) in (let dtb_u_u1708 = (v_readIfaces dtb_u_u1705) in (let dtb_u_u1709 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1708) in (let dtb_u_u1710 = ((B_dData_dList.v_filter (fun (dtb_u_u1724 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1724) dtb_u_u1709)))) dtb_u_u1707) in (let dtb_u_u1711 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1708) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1708) in (let dtb_u_u1712 = ((B_dData_dList.v_filter (fun (dtb_u_u1723 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1723) dtb_u_u1710)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1723) dtb_u_u1711)) else false))) dtb_u_u1707) in (let dtb_u_u1713 = ((B_dData_dList.v_filter (fun (dtb_u_u1722 : string) -> ((B_dData_dList.v_memName dtb_u_u1722) dtb_u_u1711))) dtb_u_u1707) in (let dtb_u_u1714 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1689) in (let dtb_u_u1715 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1719 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1719)); " hit"]))) dtb_u_u1712)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1720 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1720)); " stale:no-iface"]))) dtb_u_u1710)) ((B_dData_dList.v_map (fun (dtb_u_u1721 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1721)); " stale:reexport-dirty"]))) dtb_u_u1713))) in (let dtb_u_u1717 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1715) in dtb_u_u1717)))))))))))))))))

# 1488 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1697 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1705 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1697)) _u_ueffTok) in (let dtb_u_u1706 = ((v_selfModsOf ctx) dtb_u_u1697) in (let dtb_u_u1707 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1706) in (let dtb_u_u1708 = (v_readIfaces dtb_u_u1705) in (let dtb_u_u1709 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1708) in (let dtb_u_u1710 = ((B_dData_dList.v_filter (fun (dtb_u_u1724 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1724) dtb_u_u1709)))) dtb_u_u1707) in (let dtb_u_u1711 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1708) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1708) in (let dtb_u_u1712 = ((B_dData_dList.v_filter (fun (dtb_u_u1723 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1723) dtb_u_u1710)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1723) dtb_u_u1711)) else false))) dtb_u_u1707) in (let dtb_u_u1713 = ((B_dData_dList.v_filter (fun (dtb_u_u1722 : string) -> ((B_dData_dList.v_memName dtb_u_u1722) dtb_u_u1711))) dtb_u_u1707) in (let dtb_u_u1714 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1715 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1719 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1719)); " hit"]))) dtb_u_u1712)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1720 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1720)); " stale:no-iface"]))) dtb_u_u1710)) ((B_dData_dList.v_map (fun (dtb_u_u1721 : string) -> (String.concat "" ["explain "; dtb_u_u1714; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1721)); " stale:reexport-dirty"]))) dtb_u_u1713))) in (let dtb_u_u1717 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1715) in dtb_u_u1717))))))))))))))

# 1506 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1506 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1510 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1510 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1516 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u1744 : string) (dtb_u_u1745 : string) (dtb_u_u1746 : string) (dtb_u_u1747 : string) (dtb_u_u1753 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1761 = ((((((v_ownCleanInfo_u_udirect dtb_u_u1744) dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1753) dtb_u_u1758) in (let dtb_u_u1763 = (match dtb_u_u1761 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1765) -> dtb_u_u1765
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1763))))))

# 1516 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1761 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1763 = (match dtb_u_u1761 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1765) -> dtb_u_u1765
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1763)))

# 1242 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u1766 : string) (dtb_u_u1767 : string) (dtb_u_u1768 : string) (dtb_u_u1769 : string) (dtb_u_u1775 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1776 : Driver_dDt.t_CheckedPackage) (dtb_u_u1777 : string) (dtb_u_u1778 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u1783 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1786 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u1766) dtb_u_u1767) dtb_u_u1768) dtb_u_u1769) dtb_u_u1775) dtb_u_u1783) in (let dtb_u_u1794 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u1766) dtb_u_u1767) dtb_u_u1768) dtb_u_u1769) dtb_u_u1775) dtb_u_u1783) in (let dtb_u_u1795 = (v_ifaceLocNorm dtb_u_u1775) in (let dtb_u_u1796 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1775)) dtb_u_u1778) dtb_u_u1794) (dtb_u_u1776).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1786) (dtb_u_u1776).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1776).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1795) dtb_u_u1777) in (match dtb_u_u1796 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1797) -> (let dtb_u_u1799 = (Base_dDiag.C_Check_ErrC (dtb_u_u1797)) in dtb_u_u1799)
  | Base_dDiag.C_Check_OkC (dtb_u_u1801) -> (let dtb_u_u1809 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1766) dtb_u_u1767) dtb_u_u1768) dtb_u_u1769) dtb_u_u1775) dtb_u_u1801) dtb_u_u1783) in (let dtb_u_u1811 = (Base_dDiag.C_Check_OkC (dtb_u_u1801)) in dtb_u_u1811))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1242 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1786 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1794 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1795 = (v_ifaceLocNorm ctx) in (let dtb_u_u1796 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u1794) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1786) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1795) name) in (match dtb_u_u1796 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1797) -> (let dtb_u_u1799 = (Base_dDiag.C_Check_ErrC (dtb_u_u1797)) in dtb_u_u1799)
  | Base_dDiag.C_Check_OkC (dtb_u_u1801) -> (let dtb_u_u1809 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1801) _u_ueffTok) in (let dtb_u_u1811 = (Base_dDiag.C_Check_OkC (dtb_u_u1801)) in dtb_u_u1811))
  | _ -> failwith "DT: impossible branch"
))))))

# 1548 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (if ((Driver_dIface.v_miNameOf dtb__307) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__307))) else ((v_cleanHashOf dtb__308) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1535 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (match dtb__309 with
  | { B_dData_dPair.f_Pair_first = dtb__311; B_dData_dPair.f_Pair_second = dtb__312 } -> (if (dtb__312 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__310) else (match ((B_dData_dList.v_lookupPair dtb__311) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (if (dtb__313 = dtb__312) then (((v_moduleDepsOk mc0) mc1) dtb__310) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__311) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (if (dtb__314 = dtb__312) then (((v_moduleDepsOk mc0) mc1) dtb__310) else false)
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

# 1191 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__315, dtb__316) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__315)) then ((((v_cleanPass mc0) dtb__316) (B_dData_dList.C_List__x58__x58_ (dtb__315, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__315, mc3))) else (let p = ((((v_cleanPass mc0) dtb__316) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__315, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1176 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__317; B_dData_dPair.f_Pair_second = dtb__318 } -> (match dtb__317 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__318)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__318) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__318)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__317) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__318)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1568 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1841 : string) (dtb_u_u1842 : string) (dtb_u_u1846 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1851 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1854 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1842) (dtb_u_u1846).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u1851) in (let dtb_u_u1860 = Obj.obj ((((fun dtb_u_u1864 dtb_u_u1865 -> (Obj.repr ((fun (dtb_u_u1866 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1867 = Obj.obj (dtb_u_u1865) in (dtb_u_u1864 (dtb_u_u1867 dtb_u_u1866))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1841) dtb_u_u1854))) in (let dtb_u_u1868 = (dtb_u_u1860 dtb_u_u1851) in (let dtb_u_u1874 = Obj.obj ((((fun dtb_u_u1878 dtb_u_u1879 -> (Obj.repr ((fun (dtb_u_u1880 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1881 = Obj.obj (dtb_u_u1879) in (dtb_u_u1878 (dtb_u_u1881 dtb_u_u1880))))))) (fun (dtb_u_u1882 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1882))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1841) dtb_u_u1854))) in (let dtb_u_u1883 = (dtb_u_u1874 dtb_u_u1851) in (let dtb_u_u1885 = { B_dData_dPair.f_Pair_first = (dtb_u_u1846).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1854; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1846).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1868; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1883 } } in dtb_u_u1885))))))))))

# 1568 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1854 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1860 = Obj.obj ((((fun dtb_u_u1864 dtb_u_u1865 -> (Obj.repr ((fun (dtb_u_u1866 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1867 = Obj.obj (dtb_u_u1865) in (dtb_u_u1864 (dtb_u_u1867 dtb_u_u1866))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1854))) in (let dtb_u_u1868 = (dtb_u_u1860 _u_ueffTok) in (let dtb_u_u1874 = Obj.obj ((((fun dtb_u_u1878 dtb_u_u1879 -> (Obj.repr ((fun (dtb_u_u1880 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1881 = Obj.obj (dtb_u_u1879) in (dtb_u_u1878 (dtb_u_u1881 dtb_u_u1880))))))) (fun (dtb_u_u1882 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1882))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1854))) in (let dtb_u_u1883 = (dtb_u_u1874 _u_ueffTok) in (let dtb_u_u1885 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1854; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1868; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1883 } } in dtb_u_u1885)))))))

# 1565 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1565 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> true
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1905 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1905) = "") then (let dtb_u_u1907 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1908 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1907)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1905)) then (let dtb_u_u1910 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1911 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1910)))) else (Obj.repr ((fun (dtb_u_u1916 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1919 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1905) dtb_u_u1916) in (let dtb_u_u1921 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1919)) in dtb_u_u1921))))))))

# 493 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1907 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1907) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1910 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1910) else (let dtb_u_u1919 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1921 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1919)) in dtb_u_u1921)))))

# 1590 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__330)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1935 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1936 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1937 : string) -> (Obj.repr ((fun (dtb_u_u1942 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1945 = (((((v_probePairs_u_udirect dtb_u_u1930) dtb_u_u1931) dtb_u_u1935) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1937)) dtb_u_u1936)) dtb_u_u1942) in (let dtb_u_u1946 = ((B_dData_dList.v_map (fun (dtb_u_u1951 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u1951))))) dtb_u_u1945) in (let dtb_u_u1947 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u1935) dtb_u_u1937) dtb_u_u1936)) in (let dtb_u_u1949 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1947) dtb_u_u1946) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1945))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1949))))))))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1945 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1946 = ((B_dData_dList.v_map (fun (dtb_u_u1951 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u1951))))) dtb_u_u1945) in (let dtb_u_u1947 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1949 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1947) dtb_u_u1946) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1945))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1949)))))

# 1599 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__333) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__334)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1956 : string) -> (Obj.repr ((fun (dtb_u_u1963 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1966 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1956) "VUNA_IFACE_WRITE") dtb_u_u1963) in (let dtb_u_u1968 = (dtb_u_u1966 <> "0") in dtb_u_u1968))))))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1966 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1968 = (dtb_u_u1966 <> "0") in dtb_u_u1968)))

# 1717 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> (if ((B_dData_dList.v_memName (dtb__337).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__338) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__337).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__338) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1734 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__339) in (let h2 = (Driver_dIface.v_hashOfIface dtb__339) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__339); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__340) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1751 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u1981 : string) (dtb_u_u1982 : string) (dtb_u_u1983 : string) (dtb_u_u1988 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1989 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1990 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u1990 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1991, dtb_u_u1992) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1991)) dtb_u_u1989) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u1981) dtb_u_u1982) dtb_u_u1983) dtb_u_u1988) dtb_u_u1989) dtb_u_u1992)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1993) -> (Obj.repr ((fun (dtb_u_u1998 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2001 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1981) dtb_u_u1982) dtb_u_u1988) dtb_u_u1998) in (let dtb_u_u2009 = ((((v_readIfaceInEff_u_udirect dtb_u_u1981) dtb_u_u2001) (dtb_u_u1993).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u1998) in (let dtb_u_u2010 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2009) dtb_u_u1991) in (let dtb_u_u2018 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1981) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2001; "/"; (dtb_u_u1993).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2010))) dtb_u_u1998) in (let dtb_u_u2026 = ((((((v_writeCoreObjectEff_u_udirect dtb_u_u1981) dtb_u_u1982) dtb_u_u1988) dtb_u_u1993) dtb_u_u2010) dtb_u_u1998) in (let dtb_u_u2034 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u1981) dtb_u_u1982) dtb_u_u1983) dtb_u_u1988) dtb_u_u1989) dtb_u_u1992) dtb_u_u1998) in (let dtb_u_u2036 = (if (dtb_u_u2018 > 0) then (dtb_u_u2034 + 1) else dtb_u_u2034) in dtb_u_u2036))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2039 = 0 in (Obj.repr ((fun (dtb_u_u2040 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2039))))
  | _ -> failwith "DT: impossible branch"
))
# 1751 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1991, dtb_u_u1992) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1991)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u1992)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1993) -> (let dtb_u_u2001 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2009 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2001) (dtb_u_u1993).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2010 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2009) dtb_u_u1991) in (let dtb_u_u2018 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2001; "/"; (dtb_u_u1993).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2010))) _u_ueffTok) in (let dtb_u_u2026 = ((((((v_writeCoreObjectEff_u_udirect nFs) nEnv) mc0) dtb_u_u1993) dtb_u_u2010) _u_ueffTok) in (let dtb_u_u2034 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u1992) _u_ueffTok) in (let dtb_u_u2036 = (if (dtb_u_u2018 > 0) then (dtb_u_u2034 + 1) else dtb_u_u2034) in dtb_u_u2036)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2039 = 0 in dtb_u_u2039)
  | _ -> failwith "DT: impossible branch"
))

# 1776 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2041 : string) -> (Obj.repr ((fun (dtb_u_u2048 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2051 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2041) "VUNA_IFACE_SELFTEST") dtb_u_u2048) in (let dtb_u_u2053 = (dtb_u_u2051 = "1") in dtb_u_u2053))))))

# 1776 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2051 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2053 = (dtb_u_u2051 = "1") in dtb_u_u2053)))

# 1529 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2055 : string) (dtb_u_u2058 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2063 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2066 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2055) dtb_u_u2063) in (let dtb_u_u2068 = (if dtb_u_u2066 then ((Driver_dIface.v_hashOfIface dtb_u_u2058) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2058)) else true) in dtb_u_u2068))))))

# 1529 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2066 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2068 = (if dtb_u_u2066 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2068)))

# 1154 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2070 : string) (dtb_u_u2071 : string) (dtb_u_u2075 : int) (dtb_u_u2076 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2077 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2076 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2078, dtb_u_u2079) -> (Obj.repr ((fun (dtb_u_u2084 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2087 = (((v_payloadSelfOk_u_udirect dtb_u_u2071) dtb_u_u2078) dtb_u_u2084) in (let dtb_u_u2088 = (if dtb_u_u2087 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2078))) else 0)) in (let dtb_u_u2096 = ((((v_sourceFresh_u_udirect dtb_u_u2070) dtb_u_u2075) (Driver_dIface.v_miSourceOf dtb_u_u2078)) dtb_u_u2084) in (let dtb_u_u2097 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2078)) in (let dtb_u_u2098 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2078)) in (let dtb_u_u2099 = (if (if (if dtb_u_u2096 then dtb_u_u2097 else false) then dtb_u_u2087 else false) then (B_dData_dBool.v_not dtb_u_u2098) else false) in (let dtb_u_u2100 = (if dtb_u_u2087 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2101 = (if dtb_u_u2096 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2102 = (if dtb_u_u2097 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2103 = (if dtb_u_u2098 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2070) dtb_u_u2071) dtb_u_u2075) dtb_u_u2079) (if dtb_u_u2099 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2078, dtb_u_u2077)) else dtb_u_u2077))) dtb_u_u2084))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2105 = (B_dData_dList.v_reverse dtb_u_u2077) in (Obj.repr ((fun (dtb_u_u2106 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2105))))
  | _ -> failwith "DT: impossible branch"
))
# 1154 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2078, dtb_u_u2079) -> (let dtb_u_u2087 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2078) _u_ueffTok) in (let dtb_u_u2088 = (if dtb_u_u2087 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2078))) else 0)) in (let dtb_u_u2096 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2078)) _u_ueffTok) in (let dtb_u_u2097 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2078)) in (let dtb_u_u2098 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2078)) in (let dtb_u_u2099 = (if (if (if dtb_u_u2096 then dtb_u_u2097 else false) then dtb_u_u2087 else false) then (B_dData_dBool.v_not dtb_u_u2098) else false) in (let dtb_u_u2100 = (if dtb_u_u2087 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2101 = (if dtb_u_u2096 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2102 = (if dtb_u_u2097 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2103 = (if dtb_u_u2098 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2079) (if dtb_u_u2099 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2078, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2105 = (B_dData_dList.v_reverse mc2) in dtb_u_u2105)
  | _ -> failwith "DT: impossible branch"
))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2107 : string) (dtb_u_u2108 : string) (dtb_u_u2112 : int) (dtb_u_u2113 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2114 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2115 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2123 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2107) dtb_u_u2108) dtb_u_u2112) dtb_u_u2114) B_dData_dList.C_List_Nil) dtb_u_u2120) in (let dtb_u_u2125 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2123) + 1)) dtb_u_u2113) dtb_u_u2123) dtb_u_u2115) in dtb_u_u2125))))))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2123 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2125 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2123) + 1)) depTbl) dtb_u_u2123) cleanRev) in dtb_u_u2125)))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2127 : string) (dtb_u_u2128 : string) (dtb_u_u2129 : string) (dtb_u_u2130 : string) (dtb_u_u2136 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2137 : t_ToolContext) (dtb_u_u2138 : int) (dtb_u_u2139 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2140 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2148 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2127) dtb_u_u2128) dtb_u_u2129) dtb_u_u2130) dtb_u_u2136) dtb_u_u2145) in (let dtb_u_u2149 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2140) dtb_u_u2139)) ((v_selfModsOf dtb_u_u2136) dtb_u_u2148)) in (let dtb_u_u2150 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2149)) in (let dtb_u_u2158 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2127) dtb_u_u2129) dtb_u_u2136) dtb_u_u2149) dtb_u_u2145) in (let dtb_u_u2159 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2158)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2127) dtb_u_u2129) dtb_u_u2138) (dtb_u_u2137).f_ToolContext_tcDepHashes) dtb_u_u2158) B_dData_dList.C_List_Nil)) dtb_u_u2145))))))))))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2148 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2149 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2148)) in (let dtb_u_u2150 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2149)) in (let dtb_u_u2158 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2149) _u_ueffTok) in (let dtb_u_u2159 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2158)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2158) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 1728 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2160 : string) (dtb_u_u2163 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2171 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2160) dtb_u_u2168) in (let dtb_u_u2173 = (if dtb_u_u2171 then (v_ifaceSelfCheckGo dtb_u_u2163) else true) in dtb_u_u2173))))))

# 1728 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2171 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2173 = (if dtb_u_u2171 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2173)))

# 1631 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2175 : string) (dtb_u_u2176 : string) (dtb_u_u2177 : string) (dtb_u_u2178 : string) (dtb_u_u2184 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2185 : Driver_dDt.t_CheckedPackage) (dtb_u_u2186 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2187 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2184) = "") then (let dtb_u_u2189 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2190 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2189)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2184)) then (let dtb_u_u2192 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2193 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2192)))) else (Obj.repr ((fun (dtb_u_u2198 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2201 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2175) dtb_u_u2177) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2184)) dtb_u_u2198) in (let dtb_u_u2202 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2210 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2176) dtb_u_u2198) in (let dtb_u_u2216 = Obj.obj ((match dtb_u_u2186 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2218) -> (let dtb_u_u2220 = dtb_u_u2218 in (Obj.repr ((fun (dtb_u_u2221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2220))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2175) dtb_u_u2176) dtb_u_u2177) dtb_u_u2178) dtb_u_u2184)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2222 = (dtb_u_u2216 dtb_u_u2198) in (let dtb_u_u2230 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2176) dtb_u_u2198) in (let dtb_u_u2238 = (((((v_ownSourceInfos_u_udirect dtb_u_u2175) dtb_u_u2177) dtb_u_u2184) dtb_u_u2222) dtb_u_u2198) in (let dtb_u_u2246 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2176) dtb_u_u2198) in (let dtb_u_u2247 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2184) dtb_u_u2222)) in (let dtb_u_u2248 = ((v_selfModsOf dtb_u_u2184) dtb_u_u2222) in (let dtb_u_u2249 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2187) in (let dtb_u_u2250 = ((v_exportedOwnOf dtb_u_u2184) dtb_u_u2248) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2184)) dtb_u_u2238) dtb_u_u2247) (dtb_u_u2185).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2187) (dtb_u_u2185).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2185).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2185).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2184)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2251) -> (let dtb_u_u2252 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2251))) else 0) in (let dtb_u_u2254 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2254))
  | Base_dDiag.C_Check_OkC (dtb_u_u2256) -> (let dtb_u_u2264 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2176) dtb_u_u2198) in (let dtb_u_u2265 = ((v_missingNamesOf dtb_u_u2250) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2256)) in (let dtb_u_u2266 = ((B_dData_dList.v_filter (fun (dtb_u_u2311 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2311)) dtb_u_u2249)))) dtb_u_u2256) in (if ((B_dData_dList.v_length dtb_u_u2265) > 0) then (let dtb_u_u2267 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2248)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2250)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2256)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2265)])) else 0) in (let dtb_u_u2269 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2269)) else (let dtb_u_u2278 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2177) dtb_u_u2266) dtb_u_u2198) in (if (B_dData_dBool.v_not dtb_u_u2278) then (let dtb_u_u2279 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2266)))) else 0) in (let dtb_u_u2281 = (Base_dDiag.C_Check_OkC (dtb_u_u2256)) in dtb_u_u2281)) else (let dtb_u_u2290 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2198) in (let dtb_u_u2298 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2175) dtb_u_u2177) dtb_u_u2178) dtb_u_u2184) dtb_u_u2248) dtb_u_u2266) dtb_u_u2198) in (let dtb_u_u2306 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2176) dtb_u_u2198) in (let dtb_u_u2307 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2298); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2256)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2248)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2230 - dtb_u_u2210) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2246 - dtb_u_u2230) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2264 - dtb_u_u2246) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2306 - dtb_u_u2264) / 1000)); "ms"])) else 0) in (let dtb_u_u2309 = (Base_dDiag.C_Check_OkC (dtb_u_u2256)) in dtb_u_u2309)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1631 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2189 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2189) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2192 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2192) else (let dtb_u_u2201 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2202 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2210 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2216 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2218) -> (let dtb_u_u2220 = dtb_u_u2218 in (Obj.repr ((fun (dtb_u_u2221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2220))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2222 = (dtb_u_u2216 _u_ueffTok) in (let dtb_u_u2230 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2238 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2222) _u_ueffTok) in (let dtb_u_u2246 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2247 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2222)) in (let dtb_u_u2248 = ((v_selfModsOf ctx) dtb_u_u2222) in (let dtb_u_u2249 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2250 = ((v_exportedOwnOf ctx) dtb_u_u2248) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2238) dtb_u_u2247) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2251) -> (let dtb_u_u2252 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2251))) else 0) in (let dtb_u_u2254 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2254))
  | Base_dDiag.C_Check_OkC (dtb_u_u2256) -> (let dtb_u_u2264 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2265 = ((v_missingNamesOf dtb_u_u2250) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2256)) in (let dtb_u_u2266 = ((B_dData_dList.v_filter (fun (dtb_u_u2311 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2311)) dtb_u_u2249)))) dtb_u_u2256) in (if ((B_dData_dList.v_length dtb_u_u2265) > 0) then (let dtb_u_u2267 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2248)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2250)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2256)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2265)])) else 0) in (let dtb_u_u2269 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2269)) else (let dtb_u_u2278 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2266) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2278) then (let dtb_u_u2279 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2266)))) else 0) in (let dtb_u_u2281 = (Base_dDiag.C_Check_OkC (dtb_u_u2256)) in dtb_u_u2281)) else (let dtb_u_u2290 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2298 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2248) dtb_u_u2266) _u_ueffTok) in (let dtb_u_u2306 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2307 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2298); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2256)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2248)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2230 - dtb_u_u2210) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2246 - dtb_u_u2230) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2264 - dtb_u_u2246) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2306 - dtb_u_u2264) / 1000)); "ms"])) else 0) in (let dtb_u_u2309 = (Base_dDiag.C_Check_OkC (dtb_u_u2256)) in dtb_u_u2309)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1625 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2312 : string) (dtb_u_u2313 : string) (dtb_u_u2314 : string) (dtb_u_u2315 : string) (dtb_u_u2321 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2322 : Driver_dDt.t_CheckedPackage) (dtb_u_u2323 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2324 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2329 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2332 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2314) dtb_u_u2329) in (if (B_dData_dBool.v_not dtb_u_u2332) then (let dtb_u_u2334 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2334) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2312) dtb_u_u2313) dtb_u_u2314) dtb_u_u2315) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2324)) dtb_u_u2329)))))))

# 1625 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2332 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2332) then (let dtb_u_u2334 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2334) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 206 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2338 : string) (dtb_u_u2339 : string) (dtb_u_u2345 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2346 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2347 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2348 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u2349 : string) -> (match dtb_u_u2348 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2350) -> (match dtb_u_u2350 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2351; B_dData_dPair.f_Pair_second = dtb_u_u2352 } -> (Obj.repr ((fun (dtb_u_u2357 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2360 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) dtb_u_u2345) dtb_u_u2352) dtb_u_u2346) dtb_u_u2347) dtb_u_u2357) in (match dtb_u_u2360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2361) -> (let dtb_u_u2363 = (Base_dDiag.C_Check_ErrC (dtb_u_u2361)) in dtb_u_u2363)
  | Base_dDiag.C_Check_OkC (dtb_u_u2365) -> (let dtb_u_u2373 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2336) dtb_u_u2338) dtb_u_u2339) dtb_u_u2345) dtb_u_u2349) (Driver_dSplit.v_canonicalTopo dtb_u_u2351)) dtb_u_u2357) in (let dtb_u_u2375 = (match dtb_u_u2373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2377))
  | Base_dDiag.C_Check_OkC (dtb_u_u2378) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2378; B_dData_dPair.f_Pair_second = (dtb_u_u2352).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2375))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2379) -> (let dtb_u_u2381 = (Base_dDiag.C_Check_ErrC (dtb_u_u2379)) in (Obj.repr ((fun (dtb_u_u2382 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2381))))
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2350) -> (match dtb_u_u2350 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2351; B_dData_dPair.f_Pair_second = dtb_u_u2352 } -> (let dtb_u_u2360 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u2352) mc1) mc2) _u_ueffTok) in (match dtb_u_u2360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2361) -> (let dtb_u_u2363 = (Base_dDiag.C_Check_ErrC (dtb_u_u2361)) in dtb_u_u2363)
  | Base_dDiag.C_Check_OkC (dtb_u_u2365) -> (let dtb_u_u2373 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u2351)) _u_ueffTok) in (let dtb_u_u2375 = (match dtb_u_u2373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2377))
  | Base_dDiag.C_Check_OkC (dtb_u_u2378) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2378; B_dData_dPair.f_Pair_second = (dtb_u_u2352).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2375))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2379) -> (let dtb_u_u2381 = (Base_dDiag.C_Check_ErrC (dtb_u_u2379)) in dtb_u_u2381)
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2383 : string) (dtb_u_u2384 : string) (dtb_u_u2385 : string) (dtb_u_u2386 : string) (dtb_u_u2387 : string) (dtb_u_u2394 : t_SplitInputs) (dtb_u_u2395 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2396 : string) (dtb_u_u2397 : bool) (dtb_u_u2398 : string) -> (Obj.repr ((fun (dtb_u_u2403 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2406 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u2383) dtb_u_u2385) dtb_u_u2386) dtb_u_u2387) dtb_u_u2395) dtb_u_u2394) dtb_u_u2403) in (let dtb_u_u2414 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2383) dtb_u_u2384) dtb_u_u2385) dtb_u_u2386) dtb_u_u2387) dtb_u_u2395) (dtb_u_u2394).f_SplitInputs_siDepIfaces) dtb_u_u2396) dtb_u_u2397) dtb_u_u2403) in ((Obj.magic (((((((((v_publishChecked dtb_u_u2383) dtb_u_u2385) dtb_u_u2386) dtb_u_u2387) dtb_u_u2395) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2394).f_SplitInputs_siClosure))) dtb_u_u2406) dtb_u_u2414) dtb_u_u2398)) dtb_u_u2403)))))))

# 195 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2406 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2414 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2406) dtb_u_u2414) outDir)) _u_ueffTok))))

# 191 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 191 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 235 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2431 : string) (dtb_u_u2432 : string) (dtb_u_u2433 : string) (dtb_u_u2434 : string) (dtb_u_u2435 : string) (dtb_u_u2442 : t_SplitInputs) (dtb_u_u2443 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2444 : string) (dtb_u_u2445 : bool) (dtb_u_u2446 : string) -> (Obj.repr ((fun (dtb_u_u2451 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2454 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2431) dtb_u_u2432) dtb_u_u2433) dtb_u_u2434) dtb_u_u2435) dtb_u_u2443) (dtb_u_u2442).f_SplitInputs_siDepIfaces) dtb_u_u2444) dtb_u_u2445) dtb_u_u2451) in (let dtb_u_u2462 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2431) dtb_u_u2432) dtb_u_u2434) dtb_u_u2435) dtb_u_u2443) dtb_u_u2444) dtb_u_u2445) dtb_u_u2451) in (let dtb_u_u2463 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2444)) else 0) in (let dtb_u_u2469 = Obj.obj ((let dtb_u_u2472 = ((((v_auditCompare "compile") dtb_u_u2444) (v_splitSignatureOf dtb_u_u2454)) (v_splitSignatureOf dtb_u_u2462)) in (Obj.repr ((fun (dtb_u_u2473 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2472))))) in (let dtb_u_u2474 = (dtb_u_u2469 dtb_u_u2451) in (match dtb_u_u2474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2475) -> (let dtb_u_u2477 = (Base_dDiag.C_Check_ErrC (dtb_u_u2475)) in dtb_u_u2477)
  | Base_dDiag.C_Check_OkC (dtb_u_u2479) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2431) dtb_u_u2433) dtb_u_u2434) dtb_u_u2435) dtb_u_u2443) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2442).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2454) dtb_u_u2446)) dtb_u_u2451)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 235 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2454 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2462 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2463 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2469 = Obj.obj ((let dtb_u_u2472 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2454)) (v_splitSignatureOf dtb_u_u2462)) in (Obj.repr ((fun (dtb_u_u2473 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2472))))) in (let dtb_u_u2474 = (dtb_u_u2469 _u_ueffTok) in (match dtb_u_u2474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2475) -> (let dtb_u_u2477 = (Base_dDiag.C_Check_ErrC (dtb_u_u2475)) in dtb_u_u2477)
  | Base_dDiag.C_Check_OkC (dtb_u_u2479) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2454) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 160 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2480 : string) (dtb_u_u2481 : string) (dtb_u_u2482 : string) (dtb_u_u2483 : string) (dtb_u_u2484 : string) (dtb_u_u2491 : t_SplitInputs) (dtb_u_u2492 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2493 : string) (dtb_u_u2494 : bool) (dtb_u_u2495 : string) -> (Obj.repr ((fun (dtb_u_u2500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2503 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2483) dtb_u_u2500) in (if dtb_u_u2503 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2480) dtb_u_u2481) dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2491) dtb_u_u2492) dtb_u_u2493) dtb_u_u2494) dtb_u_u2495)) dtb_u_u2500) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2480) dtb_u_u2481) dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2491) dtb_u_u2492) dtb_u_u2493) dtb_u_u2494) dtb_u_u2495)) dtb_u_u2500)))))))

# 160 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2503 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2503 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1621 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1621 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1608 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1608 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1792 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2527 : string) (dtb_u_u2528 : string) (dtb_u_u2529 : string) (dtb_u_u2530 : string) (dtb_u_u2536 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2537 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2538 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2539 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2544 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2545 = Obj.obj (dtb_u_u2539) in (let dtb_u_u2547 = (dtb_u_u2545 dtb_u_u2544) in (match dtb_u_u2547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2548) -> (let dtb_u_u2550 = (Base_dDiag.C_Check_ErrC (dtb_u_u2548)) in dtb_u_u2550)
  | Base_dDiag.C_Check_OkC (dtb_u_u2552) -> (let dtb_u_u2560 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2527) dtb_u_u2528) dtb_u_u2529) dtb_u_u2530) dtb_u_u2536) (B_dData_dPair.v_secondOf dtb_u_u2552)) dtb_u_u2537) dtb_u_u2538) dtb_u_u2544) in (match dtb_u_u2560 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2561) -> (let dtb_u_u2563 = (Base_dDiag.C_Check_ErrC (dtb_u_u2561)) in dtb_u_u2563)
  | Base_dDiag.C_Check_OkC (dtb_u_u2565) -> (let dtb_u_u2567 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2552); B_dData_dPair.f_Pair_second = dtb_u_u2565 })) in dtb_u_u2567)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1792 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2545 = Obj.obj (checked) in (let dtb_u_u2547 = (dtb_u_u2545 _u_ueffTok) in (match dtb_u_u2547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2548) -> (let dtb_u_u2550 = (Base_dDiag.C_Check_ErrC (dtb_u_u2548)) in dtb_u_u2550)
  | Base_dDiag.C_Check_OkC (dtb_u_u2552) -> (let dtb_u_u2560 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2552)) pre) clean) _u_ueffTok) in (match dtb_u_u2560 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2561) -> (let dtb_u_u2563 = (Base_dDiag.C_Check_ErrC (dtb_u_u2561)) in dtb_u_u2563)
  | Base_dDiag.C_Check_OkC (dtb_u_u2565) -> (let dtb_u_u2567 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2552); B_dData_dPair.f_Pair_second = dtb_u_u2565 })) in dtb_u_u2567)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1786 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1786 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1311 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2581 : string) (dtb_u_u2582 : string) (dtb_u_u2583 : string) (dtb_u_u2584 : string) (dtb_u_u2590 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2591 : string) -> (let dtb_u_u2592 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2597 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2600 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2581) dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2590) dtb_u_u2597) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2581) dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2590) dtb_u_u2600) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2581) dtb_u_u2583) dtb_u_u2584) dtb_u_u2590) dtb_u_u2591))) dtb_u_u2597)))))))

# 1311 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2592 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2600 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2600) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 1783 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 1783 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 1806 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2612 : string) (dtb_u_u2613 : string) (dtb_u_u2614 : string) (dtb_u_u2619 : bool) (dtb_u_u2620 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2621 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2619 then (let dtb_u_u2623 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u2624 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2623)))) else (Obj.repr ((fun (dtb_u_u2629 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2632 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2612) dtb_u_u2613) dtb_u_u2614) dtb_u_u2620) dtb_u_u2621) dtb_u_u2629) in (let dtb_u_u2634 = (match dtb_u_u2632 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2636) -> dtb_u_u2636
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2634)))))))

# 1806 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u2623 = B_dData_dList.C_List_Nil in dtb_u_u2623) else (let dtb_u_u2632 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u2634 = (match dtb_u_u2632 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2636) -> dtb_u_u2636
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2634))))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u2637 : string) (dtb_u_u2638 : string) (dtb_u_u2639 : string) (dtb_u_u2640 : string) (dtb_u_u2646 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2647 : string B_dData_dList.t_List) -> (let dtb_u_u2648 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2656 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2637) dtb_u_u2638) dtb_u_u2639) dtb_u_u2640) dtb_u_u2646) dtb_u_u2653) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2637) dtb_u_u2638) dtb_u_u2639) dtb_u_u2640) dtb_u_u2646) dtb_u_u2656) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2637) dtb_u_u2639) dtb_u_u2640) dtb_u_u2646) dtb_u_u2647))) dtb_u_u2653)))))))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2648 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2656 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2656) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 74 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u2657 : string) (dtb_u_u2658 : string) (dtb_u_u2659 : string) (dtb_u_u2660 : string) (dtb_u_u2666 : int) (dtb_u_u2667 : bool) (dtb_u_u2668 : bool) (dtb_u_u2669 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u2670 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2667) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2669)) in (Obj.repr ((fun (dtb_u_u2675 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2678 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2657) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2669)) dtb_u_u2675) in (if dtb_u_u2678 then (let dtb_u_u2686 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u2657) dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2666) dtb_u_u2668) dtb_u_u2670) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2669)) dtb_u_u2675) in (let dtb_u_u2687 = dtb_u_u2686 in (match dtb_u_u2687 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2688) -> (match dtb_u_u2688 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2689; B_dData_dPair.f_Pair_second = dtb_u_u2690 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2669) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2692 = (Base_dDiag.C_Check_OkC (dtb_u_u2689)) in dtb_u_u2692)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2694) -> (let dtb_u_u2702 = ((v_elabFullRequested_u_udirect dtb_u_u2659) dtb_u_u2675) in (let dtb_u_u2703 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2694) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2690)) in (if (if (B_dData_dBool.v_not dtb_u_u2702) then dtb_u_u2703 else false) then (let dtb_u_u2704 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2694)))) else 0) in (let dtb_u_u2706 = (Base_dDiag.C_Check_OkC (dtb_u_u2689)) in dtb_u_u2706)) else (let dtb_u_u2715 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2657) dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2666) false) dtb_u_u2670) dtb_u_u2694) dtb_u_u2675) in (let dtb_u_u2716 = dtb_u_u2715 in (match dtb_u_u2716 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2717) -> (match dtb_u_u2717 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2718; B_dData_dPair.f_Pair_second = dtb_u_u2719 } -> (let dtb_u_u2721 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2689) dtb_u_u2718))) in dtb_u_u2721)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2723) -> (let dtb_u_u2725 = (Base_dDiag.C_Check_ErrC (dtb_u_u2723)) in dtb_u_u2725)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2727) -> (let dtb_u_u2729 = (Base_dDiag.C_Check_ErrC (dtb_u_u2727)) in dtb_u_u2729)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2669) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2732 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u2669) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u2669)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u2669)) in dtb_u_u2732)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2734) -> (let dtb_u_u2742 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2657) dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2666) dtb_u_u2668) dtb_u_u2670) dtb_u_u2734) dtb_u_u2675) in (let dtb_u_u2743 = dtb_u_u2742 in (match dtb_u_u2743 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2744) -> (match dtb_u_u2744 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2745; B_dData_dPair.f_Pair_second = dtb_u_u2746 } -> (let dtb_u_u2748 = (Base_dDiag.C_Check_OkC (dtb_u_u2745)) in dtb_u_u2748)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2750) -> (let dtb_u_u2752 = (Base_dDiag.C_Check_ErrC (dtb_u_u2750)) in dtb_u_u2752)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 750 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u2754 : string) (dtb_u_u2755 : string) (dtb_u_u2756 : string) (dtb_u_u2757 : string) (dtb_u_u2763 : int) (dtb_u_u2764 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2765 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u2764).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2767 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2768 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2767))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2769) -> (Obj.repr ((fun (dtb_u_u2774 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2777 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u2754) dtb_u_u2755) dtb_u_u2756) dtb_u_u2757) dtb_u_u2763) dtb_u_u2764) dtb_u_u2765) dtb_u_u2774) in (match dtb_u_u2777 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2778 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2780 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2780))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2782) -> (let dtb_u_u2784 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2782))) in dtb_u_u2784)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 814 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u2786 : string) (dtb_u_u2787 : string) (dtb_u_u2788 : string) (dtb_u_u2789 : string) (dtb_u_u2795 : int) (dtb_u_u2796 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2797 : string) -> (if (dtb_u_u2795 <= 0) then (let dtb_u_u2799 = false in (Obj.repr ((fun (dtb_u_u2800 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2799)))) else (match ((v_findDepPackage dtb_u_u2797) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u2796)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2802 = false in (Obj.repr ((fun (dtb_u_u2803 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2802))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2804) -> (let dtb_u_u2805 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u2797)) else 0) in (Obj.repr ((fun (dtb_u_u2810 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2813 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u2810) in (let dtb_u_u2821 = (((((((((v_checkPackageAt_u_udirect dtb_u_u2786) dtb_u_u2787) dtb_u_u2788) dtb_u_u2789) (dtb_u_u2795 - 1)) false) false) dtb_u_u2804) dtb_u_u2810) in (let dtb_u_u2823 = (match dtb_u_u2821 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2825) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2826) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2823)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 832 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u2827 : string) (dtb_u_u2828 : string) (dtb_u_u2829 : string) (dtb_u_u2830 : string) (dtb_u_u2836 : int) (dtb_u_u2837 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2838 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2839 : string) -> (Obj.repr ((fun (dtb_u_u2844 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2847 = ((((((v_probeRequired_u_udirect dtb_u_u2827) dtb_u_u2829) dtb_u_u2837) dtb_u_u2838) dtb_u_u2839) dtb_u_u2844) in (match dtb_u_u2847 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2848) -> (let dtb_u_u2850 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2848)) in dtb_u_u2850)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2859 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u2827) dtb_u_u2828) dtb_u_u2829) dtb_u_u2830) dtb_u_u2836) dtb_u_u2837) dtb_u_u2839) dtb_u_u2844) in (if dtb_u_u2859 then ((Obj.magic (((((v_probeRequired dtb_u_u2827) dtb_u_u2829) dtb_u_u2837) dtb_u_u2838) dtb_u_u2839)) dtb_u_u2844) else (let dtb_u_u2861 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2861)))
  | _ -> failwith "DT: impossible branch"
))))))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u2863 : string) (dtb_u_u2864 : string) (dtb_u_u2865 : string) (dtb_u_u2866 : string) (dtb_u_u2872 : int) (dtb_u_u2873 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2874 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2875 : string B_dData_dList.t_List) (dtb_u_u2876 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u2875 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2877, dtb_u_u2878) -> (Obj.repr ((fun (dtb_u_u2883 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2886 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u2863) dtb_u_u2864) dtb_u_u2865) dtb_u_u2866) dtb_u_u2872) dtb_u_u2873) dtb_u_u2874) dtb_u_u2877) dtb_u_u2883) in (match dtb_u_u2886 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2888 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2888)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2890) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u2863) dtb_u_u2864) dtb_u_u2865) dtb_u_u2866) dtb_u_u2872) dtb_u_u2873) dtb_u_u2874) dtb_u_u2878) ((B_dData_dList.v_append dtb_u_u2876) dtb_u_u2890))) dtb_u_u2883)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u2876) then (let dtb_u_u2891 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u2893 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2894 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2893))))) else (let dtb_u_u2896 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2876)) in (Obj.repr ((fun (dtb_u_u2897 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2896)))))
  | _ -> failwith "DT: impossible branch"
))
# 893 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1259 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u2910 : string) (dtb_u_u2911 : string) (dtb_u_u2912 : string) (dtb_u_u2913 : string) (dtb_u_u2919 : int) (dtb_u_u2920 : bool) (dtb_u_u2921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2922 : string) -> (Obj.repr ((fun (dtb_u_u2927 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2930 = ((v_elabFullRequested_u_udirect dtb_u_u2912) dtb_u_u2927) in (if dtb_u_u2930 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u2910) dtb_u_u2911) dtb_u_u2912) dtb_u_u2913) dtb_u_u2921) dtb_u_u2922)) dtb_u_u2927) else (let dtb_u_u2938 = ((((((v_summaryClosureMods_u_udirect dtb_u_u2910) dtb_u_u2911) dtb_u_u2912) dtb_u_u2913) dtb_u_u2921) dtb_u_u2927) in (let dtb_u_u2946 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2912) dtb_u_u2927) in (if dtb_u_u2946 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u2910) dtb_u_u2911) dtb_u_u2912) dtb_u_u2913) dtb_u_u2919) dtb_u_u2920) dtb_u_u2921) dtb_u_u2938) dtb_u_u2922)) dtb_u_u2927) else (let dtb_u_u2954 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u2910) dtb_u_u2911) dtb_u_u2912) dtb_u_u2913) dtb_u_u2919) dtb_u_u2920) dtb_u_u2921) dtb_u_u2938) dtb_u_u2922) dtb_u_u2927) in (let dtb_u_u2962 = (((((((v_cleanForWrite_u_udirect dtb_u_u2910) dtb_u_u2912) dtb_u_u2913) dtb_u_u2920) dtb_u_u2921) dtb_u_u2938) dtb_u_u2927) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u2910) dtb_u_u2911) dtb_u_u2912) dtb_u_u2913) dtb_u_u2921) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2938))) dtb_u_u2962) (let dtb_u_u2964 = dtb_u_u2954 in (Obj.repr ((fun (dtb_u_u2965 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2964)))))) dtb_u_u2927))))))))))))
# 1279 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u2966 : string) (dtb_u_u2967 : string) (dtb_u_u2968 : string) (dtb_u_u2969 : string) (dtb_u_u2975 : int) (dtb_u_u2976 : bool) (dtb_u_u2977 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2978 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2979 : string) -> (Obj.repr ((fun (dtb_u_u2984 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2987 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2966) dtb_u_u2967) dtb_u_u2968) dtb_u_u2969) dtb_u_u2975) dtb_u_u2977) dtb_u_u2978) dtb_u_u2984) in (match dtb_u_u2987 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2988 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2966) dtb_u_u2968) dtb_u_u2969) dtb_u_u2977) dtb_u_u2979)) dtb_u_u2984))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2989) -> (let dtb_u_u2997 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2966) dtb_u_u2968) dtb_u_u2969) dtb_u_u2977) dtb_u_u2978) dtb_u_u2984) in (match dtb_u_u2997 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2998) -> (let dtb_u_u2999 = (if dtb_u_u2976 then B_dData_dList.C_List_Nil else dtb_u_u2998) in (let dtb_u_u3000 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2977)))) else 0) in (let dtb_u_u3001 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2999)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u2966) dtb_u_u2968) dtb_u_u2969) dtb_u_u2977) dtb_u_u2979) dtb_u_u2989) dtb_u_u2999)) dtb_u_u2984))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3002 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2977)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u2966) dtb_u_u2968) dtb_u_u2969) dtb_u_u2977) dtb_u_u2979) dtb_u_u2989)) dtb_u_u2984))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1321 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3003 : string) (dtb_u_u3004 : string) (dtb_u_u3005 : string) (dtb_u_u3006 : string) (dtb_u_u3012 : int) (dtb_u_u3013 : bool) (dtb_u_u3014 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3015 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3016 : string) -> (Obj.repr ((fun (dtb_u_u3021 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3024 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3003) dtb_u_u3004) dtb_u_u3005) dtb_u_u3006) dtb_u_u3012) dtb_u_u3013) dtb_u_u3014) dtb_u_u3015) dtb_u_u3016) dtb_u_u3021) in (let dtb_u_u3032 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3003) dtb_u_u3005) dtb_u_u3006) dtb_u_u3014) dtb_u_u3016) dtb_u_u3021) in (let dtb_u_u3033 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3016)) else 0) in (let dtb_u_u3039 = Obj.obj ((let dtb_u_u3042 = ((((v_auditCompare "check") dtb_u_u3016) (v_checkSignatureOf dtb_u_u3024)) (v_checkSignatureOf dtb_u_u3032)) in (Obj.repr ((fun (dtb_u_u3043 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3042))))) in (let dtb_u_u3044 = (dtb_u_u3039 dtb_u_u3021) in (match dtb_u_u3044 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3045) -> (let dtb_u_u3047 = (Base_dDiag.C_Check_ErrC (dtb_u_u3045)) in dtb_u_u3047)
  | Base_dDiag.C_Check_OkC (dtb_u_u3049) -> ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3003) dtb_u_u3004) dtb_u_u3005) dtb_u_u3006) dtb_u_u3014) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3015))) (let dtb_u_u3051 = dtb_u_u3024 in (Obj.repr ((fun (dtb_u_u3052 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3051)))))) dtb_u_u3021)
  | _ -> failwith "DT: impossible branch"
))))))))))
# 1819 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3053 : string) (dtb_u_u3054 : string) (dtb_u_u3055 : string) (dtb_u_u3056 : string) (dtb_u_u3062 : int) (dtb_u_u3063 : bool) (dtb_u_u3064 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3065 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3070 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3073 = ((v_elabFullRequested_u_udirect dtb_u_u3055) dtb_u_u3070) in (if dtb_u_u3073 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3053) dtb_u_u3054) dtb_u_u3055) dtb_u_u3056) dtb_u_u3064) dtb_u_u3065)) dtb_u_u3070) else (let dtb_u_u3081 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3053) dtb_u_u3054) dtb_u_u3055) dtb_u_u3056) dtb_u_u3064) dtb_u_u3070) in (let dtb_u_u3089 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3055) dtb_u_u3070) in (if dtb_u_u3089 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3053) dtb_u_u3054) dtb_u_u3055) dtb_u_u3056) dtb_u_u3062) dtb_u_u3063) dtb_u_u3064) dtb_u_u3081) dtb_u_u3065)) dtb_u_u3070) else (let dtb_u_u3097 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3053) dtb_u_u3054) dtb_u_u3055) dtb_u_u3056) dtb_u_u3062) dtb_u_u3063) dtb_u_u3064) dtb_u_u3081) dtb_u_u3065) dtb_u_u3070) in (let dtb_u_u3105 = (((((((v_cleanForWrite_u_udirect dtb_u_u3053) dtb_u_u3055) dtb_u_u3056) dtb_u_u3063) dtb_u_u3064) dtb_u_u3081) dtb_u_u3070) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3053) dtb_u_u3054) dtb_u_u3055) dtb_u_u3056) dtb_u_u3064) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3081))) dtb_u_u3105) (let dtb_u_u3107 = dtb_u_u3097 in (Obj.repr ((fun (dtb_u_u3108 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3107)))))) dtb_u_u3070))))))))))))
# 1837 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3109 : string) (dtb_u_u3110 : string) (dtb_u_u3111 : string) (dtb_u_u3112 : string) (dtb_u_u3118 : int) (dtb_u_u3119 : bool) (dtb_u_u3120 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3121 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3122 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3130 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3109) dtb_u_u3110) dtb_u_u3111) dtb_u_u3112) dtb_u_u3118) dtb_u_u3120) dtb_u_u3121) dtb_u_u3127) in (match dtb_u_u3130 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3131 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3109) dtb_u_u3111) dtb_u_u3112) dtb_u_u3120) dtb_u_u3122)) dtb_u_u3127))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3132) -> (let dtb_u_u3140 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3109) dtb_u_u3111) dtb_u_u3112) dtb_u_u3120) dtb_u_u3121) dtb_u_u3127) in (match dtb_u_u3140 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3141) -> (let dtb_u_u3142 = (if dtb_u_u3119 then B_dData_dList.C_List_Nil else dtb_u_u3141) in (let dtb_u_u3143 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3120)))) else 0) in (let dtb_u_u3144 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3142)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3109) dtb_u_u3111) dtb_u_u3112) dtb_u_u3120) dtb_u_u3122) dtb_u_u3132) dtb_u_u3142)) dtb_u_u3127))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3145 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3120)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3109) dtb_u_u3111) dtb_u_u3112) dtb_u_u3120) dtb_u_u3122) dtb_u_u3132)) dtb_u_u3127))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1876 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3146 : string) (dtb_u_u3147 : string) (dtb_u_u3148 : string) (dtb_u_u3149 : string) (dtb_u_u3155 : int) (dtb_u_u3156 : bool) (dtb_u_u3157 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3158 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3159 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3164 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3167 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3146) dtb_u_u3147) dtb_u_u3148) dtb_u_u3149) dtb_u_u3155) dtb_u_u3156) dtb_u_u3157) dtb_u_u3158) dtb_u_u3159) dtb_u_u3164) in (let dtb_u_u3175 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3146) dtb_u_u3148) dtb_u_u3149) dtb_u_u3157) dtb_u_u3159) dtb_u_u3164) in (let dtb_u_u3176 = (v_joinLines dtb_u_u3159) in (let dtb_u_u3177 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3176)) else 0) in (let dtb_u_u3183 = Obj.obj ((let dtb_u_u3186 = ((((v_auditCompare "check-lib") dtb_u_u3176) (v_checkSignatureOf dtb_u_u3167)) (v_checkSignatureOf dtb_u_u3175)) in (Obj.repr ((fun (dtb_u_u3187 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3186))))) in (let dtb_u_u3188 = (dtb_u_u3183 dtb_u_u3164) in (match dtb_u_u3188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3189) -> (let dtb_u_u3191 = (Base_dDiag.C_Check_ErrC (dtb_u_u3189)) in dtb_u_u3191)
  | Base_dDiag.C_Check_OkC (dtb_u_u3193) -> ((Obj.magic ((((((v_checkAndShadow dtb_u_u3146) dtb_u_u3147) dtb_u_u3148) dtb_u_u3149) dtb_u_u3157) (let dtb_u_u3195 = dtb_u_u3167 in (Obj.repr ((fun (dtb_u_u3196 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3195)))))) dtb_u_u3164)
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 74 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u2670 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u2678 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2678 then (let dtb_u_u2686 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2670) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u2687 = dtb_u_u2686 in (match dtb_u_u2687 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2688) -> (match dtb_u_u2688 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2689; B_dData_dPair.f_Pair_second = dtb_u_u2690 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2692 = (Base_dDiag.C_Check_OkC (dtb_u_u2689)) in dtb_u_u2692)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2694) -> (let dtb_u_u2702 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2703 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2694) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2690)) in (if (if (B_dData_dBool.v_not dtb_u_u2702) then dtb_u_u2703 else false) then (let dtb_u_u2704 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2694)))) else 0) in (let dtb_u_u2706 = (Base_dDiag.C_Check_OkC (dtb_u_u2689)) in dtb_u_u2706)) else (let dtb_u_u2715 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u2670) dtb_u_u2694) _u_ueffTok) in (let dtb_u_u2716 = dtb_u_u2715 in (match dtb_u_u2716 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2717) -> (match dtb_u_u2717 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2718; B_dData_dPair.f_Pair_second = dtb_u_u2719 } -> (let dtb_u_u2721 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2689) dtb_u_u2718))) in dtb_u_u2721)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2723) -> (let dtb_u_u2725 = (Base_dDiag.C_Check_ErrC (dtb_u_u2723)) in dtb_u_u2725)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2727) -> (let dtb_u_u2729 = (Base_dDiag.C_Check_ErrC (dtb_u_u2727)) in dtb_u_u2729)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2732 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u2732)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2734) -> (let dtb_u_u2742 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2670) dtb_u_u2734) _u_ueffTok) in (let dtb_u_u2743 = dtb_u_u2742 in (match dtb_u_u2743 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2744) -> (match dtb_u_u2744 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2745; B_dData_dPair.f_Pair_second = dtb_u_u2746 } -> (let dtb_u_u2748 = (Base_dDiag.C_Check_OkC (dtb_u_u2745)) in dtb_u_u2748)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2750) -> (let dtb_u_u2752 = (Base_dDiag.C_Check_ErrC (dtb_u_u2750)) in dtb_u_u2752)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 750 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2767 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2767)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2769) -> (let dtb_u_u2777 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2777 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2778 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2780 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2780))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2782) -> (let dtb_u_u2784 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2782))) in dtb_u_u2784)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 814 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u2799 = false in dtb_u_u2799) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2802 = false in dtb_u_u2802)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2804) -> (let dtb_u_u2805 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u2813 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u2821 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u2804) _u_ueffTok) in (let dtb_u_u2823 = (match dtb_u_u2821 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2825) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2826) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2823))))
  | _ -> failwith "DT: impossible branch"
)))
# 832 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2847 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u2847 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2848) -> (let dtb_u_u2850 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2848)) in dtb_u_u2850)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2859 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u2859 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u2861 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2861)))
  | _ -> failwith "DT: impossible branch"
)))
# 852 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2877, dtb_u_u2878) -> (let dtb_u_u2886 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2877) _u_ueffTok) in (match dtb_u_u2886 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2888 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2888)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2890) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2878) ((B_dData_dList.v_append mc4) dtb_u_u2890))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u2891 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u2893 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2893)) else (let dtb_u_u2896 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u2896))
  | _ -> failwith "DT: impossible branch"
))
# 893 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1259 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2930 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2930 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u2938 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2946 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2946 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2938) entry)) _u_ueffTok) else (let dtb_u_u2954 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u2938) entry) _u_ueffTok) in (let dtb_u_u2962 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2938) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2938))) dtb_u_u2962) (let dtb_u_u2964 = dtb_u_u2954 in (Obj.repr ((fun (dtb_u_u2965 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2964)))))) _u_ueffTok)))))))))
# 1279 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u2987 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2987 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2988 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2989) -> (let dtb_u_u2997 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2997 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2998) -> (let dtb_u_u2999 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u2998) in (let dtb_u_u3000 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3001 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2999)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u2989) dtb_u_u2999)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3002 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u2989)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1321 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3024 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3032 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3033 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3039 = Obj.obj ((let dtb_u_u3042 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3024)) (v_checkSignatureOf dtb_u_u3032)) in (Obj.repr ((fun (dtb_u_u3043 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3042))))) in (let dtb_u_u3044 = (dtb_u_u3039 _u_ueffTok) in (match dtb_u_u3044 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3045) -> (let dtb_u_u3047 = (Base_dDiag.C_Check_ErrC (dtb_u_u3045)) in dtb_u_u3047)
  | Base_dDiag.C_Check_OkC (dtb_u_u3049) -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) (let dtb_u_u3051 = dtb_u_u3024 in (Obj.repr ((fun (dtb_u_u3052 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3051)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))
# 1819 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3073 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3073 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3081 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3089 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3089 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3081) names)) _u_ueffTok) else (let dtb_u_u3097 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3081) names) _u_ueffTok) in (let dtb_u_u3105 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3081) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3081))) dtb_u_u3105) (let dtb_u_u3107 = dtb_u_u3097 in (Obj.repr ((fun (dtb_u_u3108 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3107)))))) _u_ueffTok)))))))))
# 1837 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3130 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3130 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3131 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3132) -> (let dtb_u_u3140 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3140 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3141) -> (let dtb_u_u3142 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3141) in (let dtb_u_u3143 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3144 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3142)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3132) dtb_u_u3142)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3145 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3132)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1876 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3167 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3175 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3176 = (v_joinLines names) in (let dtb_u_u3177 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3176)) else 0) in (let dtb_u_u3183 = Obj.obj ((let dtb_u_u3186 = ((((v_auditCompare "check-lib") dtb_u_u3176) (v_checkSignatureOf dtb_u_u3167)) (v_checkSignatureOf dtb_u_u3175)) in (Obj.repr ((fun (dtb_u_u3187 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3186))))) in (let dtb_u_u3188 = (dtb_u_u3183 _u_ueffTok) in (match dtb_u_u3188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3189) -> (let dtb_u_u3191 = (Base_dDiag.C_Check_ErrC (dtb_u_u3189)) in dtb_u_u3191)
  | Base_dDiag.C_Check_OkC (dtb_u_u3193) -> ((Obj.magic ((((((v_checkAndShadow nFs) nClock) nEnv) nProcess) ctx) (let dtb_u_u3195 = dtb_u_u3167 in (Obj.repr ((fun (dtb_u_u3196 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3195)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 747 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 747 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 739 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3215 : string) (dtb_u_u3216 : string) (dtb_u_u3217 : string) (dtb_u_u3218 : string) (dtb_u_u3224 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3229 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3232 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3215) dtb_u_u3216) dtb_u_u3217) dtb_u_u3218) dtb_u_u3224) dtb_u_u3229) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3215) dtb_u_u3216) dtb_u_u3217) dtb_u_u3218) dtb_u_u3224) dtb_u_u3232)) dtb_u_u3229))))))

# 739 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3232 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3232)) _u_ueffTok)))

# 979 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3233 : string) (dtb_u_u3234 : string) (dtb_u_u3235 : string) (dtb_u_u3236 : string) (dtb_u_u3242 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3247 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3250 = ((v_toolEnabled_u_udirect dtb_u_u3235) dtb_u_u3247) in (if dtb_u_u3250 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3233) dtb_u_u3234) dtb_u_u3235) dtb_u_u3236) dtb_u_u3242)) dtb_u_u3247) else (let dtb_u_u3252 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3252)))))))

# 979 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3250 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3250 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3252 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3252))))

# 1895 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3254 : string) (dtb_u_u3255 : string) (dtb_u_u3256 : string) (dtb_u_u3257 : string) (dtb_u_u3263 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3268 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3271 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3254) dtb_u_u3255) dtb_u_u3256) dtb_u_u3257) dtb_u_u3263) dtb_u_u3268) in (let dtb_u_u3279 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3254) dtb_u_u3255) dtb_u_u3256) dtb_u_u3257) dtb_u_u3263) dtb_u_u3271) dtb_u_u3268) in (let dtb_u_u3281 = { f_SplitInputs_siClosure = dtb_u_u3271; f_SplitInputs_siDepIfaces = dtb_u_u3279 } in dtb_u_u3281)))))))

# 1895 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3271 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3279 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3271) _u_ueffTok) in (let dtb_u_u3281 = { f_SplitInputs_siClosure = dtb_u_u3271; f_SplitInputs_siDepIfaces = dtb_u_u3279 } in dtb_u_u3281))))

# 152 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3283 : string) (dtb_u_u3284 : string) (dtb_u_u3285 : string) (dtb_u_u3286 : string) (dtb_u_u3287 : string) (dtb_u_u3294 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3295 : string) (dtb_u_u3296 : bool) (dtb_u_u3297 : string) -> (Obj.repr ((fun (dtb_u_u3302 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3305 = ((((((v_splitInputsOf_u_udirect dtb_u_u3283) dtb_u_u3285) dtb_u_u3286) dtb_u_u3287) dtb_u_u3294) dtb_u_u3302) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3283) dtb_u_u3284) dtb_u_u3285) dtb_u_u3286) dtb_u_u3287) dtb_u_u3305) dtb_u_u3294) dtb_u_u3295) dtb_u_u3296) dtb_u_u3297)) dtb_u_u3302))))))

# 152 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3305 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3305) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1010 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__543; f_ToolContext_tcDepHashes = dtb__544; f_ToolContext_tcNeeded = dtb__545; f_ToolContext_tcOwnNames = dtb__546; f_ToolContext_tcStats = dtb__547 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))

# 1011 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__548; f_ToolContext_tcDepHashes = dtb__549; f_ToolContext_tcNeeded = dtb__550; f_ToolContext_tcOwnNames = dtb__551; f_ToolContext_tcStats = dtb__552 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__553; f_ToolContext_tcDepHashes = dtb__554; f_ToolContext_tcNeeded = dtb__555; f_ToolContext_tcOwnNames = dtb__556; f_ToolContext_tcStats = dtb__557 } -> dtb__555
  | _ -> failwith "DT: impossible branch"
))

# 1015 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__558; f_ToolContext_tcDepHashes = dtb__559; f_ToolContext_tcNeeded = dtb__560; f_ToolContext_tcOwnNames = dtb__561; f_ToolContext_tcStats = dtb__562 } -> dtb__561
  | _ -> failwith "DT: impossible branch"
))

# 1016 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__563; f_ToolContext_tcDepHashes = dtb__564; f_ToolContext_tcNeeded = dtb__565; f_ToolContext_tcOwnNames = dtb__566; f_ToolContext_tcStats = dtb__567 } -> dtb__567
  | _ -> failwith "DT: impossible branch"
))

# 1891 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__568; f_SplitInputs_siDepIfaces = dtb__569 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 1892 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__570; f_SplitInputs_siDepIfaces = dtb__571 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))
