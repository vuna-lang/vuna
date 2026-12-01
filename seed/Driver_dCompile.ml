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
let v_moduleCoreDirEff = (fun (dtb_u_u548 : string) (dtb_u_u551 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u552 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = ((((v_moduleStateDirEff_u_udirect dtb_u_u548) dtb_u_u551) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u560) in dtb_u_u562))))))

# 632 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleCoreDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u560 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u562 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u560) in dtb_u_u562)))

# 639 "Vuna/Compiler/Driver/Compile.vuna"
let v_readCoreOfModEff = (fun (dtb_u_u564 : string) (dtb_u_u565 : string) (dtb_u_u569 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u570 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u575 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u578 = ((((v_moduleCoreDirEff_u_udirect dtb_u_u565) dtb_u_u569) dtb_u_u570) dtb_u_u575) in (let dtb_u_u586 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u564) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u578; "/"; (v_coreAddrOf dtb_u_u570)])) dtb_u_u575) in (let dtb_u_u588 = (match dtb_u_u586 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u590) -> (Driver_dCache.v_decCoreObjectComplete dtb_u_u590)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u588)))))))

# 639 "Vuna/Compiler/Driver/Compile.vuna"
let v_readCoreOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u578 = ((((v_moduleCoreDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u586 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u578; "/"; (v_coreAddrOf m)])) _u_ueffTok) in (let dtb_u_u588 = (match dtb_u_u586 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u590) -> (Driver_dCache.v_decCoreObjectComplete dtb_u_u590)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u588))))

# 651 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreReadEnabled = (fun (dtb_u_u591 : string) -> (Obj.repr ((fun (dtb_u_u598 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u601 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u591) "VUNA_CORE_READ") dtb_u_u598) in (let dtb_u_u603 = (dtb_u_u601 <> "0") in dtb_u_u603))))))

# 651 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreReadEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u601 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_READ") _u_ueffTok) in (let dtb_u_u603 = (dtb_u_u601 <> "0") in dtb_u_u603)))

# 659 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreAuditRequested = (fun (dtb_u_u605 : string) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u605) "VUNA_CORE_AUDIT") dtb_u_u612) in (let dtb_u_u617 = (dtb_u_u615 = "1") in dtb_u_u617))))))

# 659 "Vuna/Compiler/Driver/Compile.vuna"
let v_coreAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u615 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_AUDIT") _u_ueffTok) in (let dtb_u_u617 = (dtb_u_u615 = "1") in dtb_u_u617)))

# 666 "Vuna/Compiler/Driver/Compile.vuna"
let v_corePayloadSignature = (fun (cp : Driver_dCache.t_CachedProgram) (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (String.concat "" [((Base_dBytes.v_encTop Driver_dCache.v_encCachedProgram) cp); "\n"; ((Base_dBytes.v_encTop (Base_dBytes.v_encList Driver_dCache.v_encDefLoc)) locs)]))

# 670 "Vuna/Compiler/Driver/Compile.vuna"
let v_withCorePayloadEff = (fun (dtb_u_u621 : string) (dtb_u_u622 : string) (dtb_u_u626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u627 : Loader_dClosure.t_ClosureMod) (dtb_u_u628 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u633 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u636 = ((v_coreReadEnabled_u_udirect dtb_u_u622) dtb_u_u633) in (if (B_dData_dBool.v_not dtb_u_u636) then (let dtb_u_u638 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u628)) in dtb_u_u638) else (let dtb_u_u647 = (((((v_readCoreOfModEff_u_udirect dtb_u_u621) dtb_u_u622) dtb_u_u626) dtb_u_u627) dtb_u_u633) in (let dtb_u_u648 = dtb_u_u647 in (match dtb_u_u648 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u649) -> (match dtb_u_u649 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u650; B_dData_dPair.f_Pair_second = dtb_u_u651 } -> (let dtb_u_u659 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.hit") 1) dtb_u_u633) in (let dtb_u_u667 = ((v_coreAuditRequested_u_udirect dtb_u_u622) dtb_u_u633) in (let dtb_u_u668 = (((v_corePayloadSignature dtb_u_u650) dtb_u_u651) = ((v_corePayloadSignature (Driver_dIface.v_miCachedOf dtb_u_u628)) (Driver_dIface.v_miDefLocsOf dtb_u_u628))) in (let dtb_u_u669 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("core-read=hit " ^ (dtb_u_u627).Loader_dClosure.f_ClosureMod_cmName)) else 0) in (let dtb_u_u670 = (if dtb_u_u667 then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["core-audit payload="; (if dtb_u_u668 then "same" else "mismatch"); " "; (dtb_u_u627).Loader_dClosure.f_ClosureMod_cmName])) else 0) else 0) in (let dtb_u_u671 = (if (if dtb_u_u667 then (B_dData_dBool.v_not dtb_u_u668) else false) then ((Base_dObs.v_obsCounter "vuna.counter.core.audit.mismatch") 1) else 0) in (if (if dtb_u_u667 then (B_dData_dBool.v_not dtb_u_u668) else false) then (let dtb_u_u673 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u673) else (let dtb_u_u676 = (B_dData_dMaybe.C_Maybe_Just ((((Driver_dIface.v_withCachedPayload dtb_u_u650) dtb_u_u651) dtb_u_u628))) in dtb_u_u676))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u685 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.miss") 1) dtb_u_u633) in (let dtb_u_u687 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u628)) in dtb_u_u687))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 670 "Vuna/Compiler/Driver/Compile.vuna"
let v_withCorePayloadEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u636 = ((v_coreReadEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u636) then (let dtb_u_u638 = (B_dData_dMaybe.C_Maybe_Just (mi)) in dtb_u_u638) else (let dtb_u_u647 = (((((v_readCoreOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u648 = dtb_u_u647 in (match dtb_u_u648 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u649) -> (match dtb_u_u649 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u650; B_dData_dPair.f_Pair_second = dtb_u_u651 } -> (let dtb_u_u659 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.hit") 1) _u_ueffTok) in (let dtb_u_u667 = ((v_coreAuditRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u668 = (((v_corePayloadSignature dtb_u_u650) dtb_u_u651) = ((v_corePayloadSignature (Driver_dIface.v_miCachedOf mi)) (Driver_dIface.v_miDefLocsOf mi))) in (let dtb_u_u669 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("core-read=hit " ^ (m).Loader_dClosure.f_ClosureMod_cmName)) else 0) in (let dtb_u_u670 = (if dtb_u_u667 then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["core-audit payload="; (if dtb_u_u668 then "same" else "mismatch"); " "; (m).Loader_dClosure.f_ClosureMod_cmName])) else 0) else 0) in (let dtb_u_u671 = (if (if dtb_u_u667 then (B_dData_dBool.v_not dtb_u_u668) else false) then ((Base_dObs.v_obsCounter "vuna.counter.core.audit.mismatch") 1) else 0) in (if (if dtb_u_u667 then (B_dData_dBool.v_not dtb_u_u668) else false) then (let dtb_u_u673 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u673) else (let dtb_u_u676 = (B_dData_dMaybe.C_Maybe_Just ((((Driver_dIface.v_withCachedPayload dtb_u_u650) dtb_u_u651) mi))) in dtb_u_u676))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u685 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.miss") 1) _u_ueffTok) in (let dtb_u_u687 = (B_dData_dMaybe.C_Maybe_Just (mi)) in dtb_u_u687))
  | _ -> failwith "DT: impossible branch"
))))))

# 696 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u689 : string) (dtb_u_u692 : string) (dtb_u_u693 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u701 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u689) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u692; "/"; dtb_u_u693])) dtb_u_u698) in (let dtb_u_u703 = (match dtb_u_u701 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u705) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u705)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u703)))))))

# 696 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u701 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u698) in (let dtb_u_u703 = (match dtb_u_u701 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u705) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u705)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u703))))))) _u_ueffTok))

# 708 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u706 : string) (dtb_u_u707 : string) (dtb_u_u711 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u712 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u717 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u720 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u707) dtb_u_u711) dtb_u_u712) dtb_u_u717) in (let dtb_u_u728 = ((((v_readIfaceInEff_u_udirect dtb_u_u706) dtb_u_u720) (dtb_u_u712).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u717) in (match dtb_u_u728 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u730 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u730)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u732) -> ((Obj.magic (((((v_withCorePayloadEff dtb_u_u706) dtb_u_u707) dtb_u_u711) dtb_u_u712) dtb_u_u732)) dtb_u_u717)
  | _ -> failwith "DT: impossible branch"
)))))))

# 708 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u720 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u728 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u720) (m).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (match dtb_u_u728 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u730 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u730)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u732) -> ((Obj.magic (((((v_withCorePayloadEff nFs) nEnv) ctx) m) dtb_u_u732)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 733 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u733 : string) (dtb_u_u734 : string) (dtb_u_u738 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u739 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u739 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u740, dtb_u_u741) -> (Obj.repr ((fun (dtb_u_u746 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u749 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u733) dtb_u_u734) dtb_u_u738) dtb_u_u740) dtb_u_u746) in (let dtb_u_u757 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u733) dtb_u_u734) dtb_u_u738) dtb_u_u741) dtb_u_u746) in (let dtb_u_u759 = (match dtb_u_u749 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u757
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u761) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u761, dtb_u_u757))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u759))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u763 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u764 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u763))))
  | _ -> failwith "DT: impossible branch"
))
# 733 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u740, dtb_u_u741) -> (let dtb_u_u749 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u740) _u_ueffTok) in (let dtb_u_u757 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u741) _u_ueffTok) in (let dtb_u_u759 = (match dtb_u_u749 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u757
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u761) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u761, dtb_u_u757))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u759)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u763 = B_dData_dList.C_List_Nil in dtb_u_u763)
  | _ -> failwith "DT: impossible branch"
))

# 745 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 748 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 751 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u767 : string) (dtb_u_u768 : string) (dtb_u_u772 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u773 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u778 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u781 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u767) dtb_u_u768) dtb_u_u772) dtb_u_u773) dtb_u_u778) in (let dtb_u_u783 = { B_dData_dPair.f_Pair_first = (dtb_u_u773).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u781 } in dtb_u_u783))))))

# 751 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u781 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u783 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u781 } in dtb_u_u783)))

# 761 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__127; B_dData_dPair.f_Pair_second = dtb__128 } -> (match dtb__128 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> ((v_countIfaceHit dtb__130) + (v_countIfaceHits dtb__131))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__132 with
  | { B_dData_dPair.f_Pair_first = dtb__134; B_dData_dPair.f_Pair_second = dtb__135 } -> (if (dtb__134 = mc0) then dtb__135 else ((v_lookupPlanned mc0) dtb__133))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__136, dtb__137) -> (match ((v_lookupPlanned (dtb__136).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (B_dData_dList.C_List__x58__x58_ (dtb__138, ((v_collectPlanned dtb__137) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__137) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u803 : string) (dtb_u_u804 : string) (dtb_u_u808 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u809 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u809) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u810) -> ((((v_readIfaceListPartialSeq dtb_u_u803) dtb_u_u804) dtb_u_u808) dtb_u_u809)
  | Base_dDiag.C_Check_OkC (dtb_u_u811) -> (let dtb_u_u812 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u811) in (Obj.repr ((fun (dtb_u_u817 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u821 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u820 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u803) dtb_u_u804) dtb_u_u808) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u820))))) dtb_u_u812) dtb_u_u817) in (let dtb_u_u827 = Obj.obj ((let dtb_u_u830 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u809)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u821)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u821) - (v_countIfaceHits dtb_u_u821)))])) else 0) in (Obj.repr ((fun (dtb_u_u831 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u830))))) in (let dtb_u_u832 = (dtb_u_u827 dtb_u_u817) in (let dtb_u_u834 = ((v_collectPlanned dtb_u_u809) dtb_u_u821) in dtb_u_u834))))))))
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u810) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u811) -> (let dtb_u_u812 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u811) in (let dtb_u_u821 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u820 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u820))))) dtb_u_u812) _u_ueffTok) in (let dtb_u_u827 = Obj.obj ((let dtb_u_u830 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u821)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u821) - (v_countIfaceHits dtb_u_u821)))])) else 0) in (Obj.repr ((fun (dtb_u_u831 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u830))))) in (let dtb_u_u832 = (dtb_u_u827 _u_ueffTok) in (let dtb_u_u834 = ((v_collectPlanned mods) dtb_u_u821) in dtb_u_u834)))))
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u836 : string) (dtb_u_u837 : string) (dtb_u_u841 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u842 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u842 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u843, dtb_u_u844) -> (Obj.repr ((fun (dtb_u_u849 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u852 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u836) dtb_u_u837) dtb_u_u841) dtb_u_u843) dtb_u_u849) in (match dtb_u_u852 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u853 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u854 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u862 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u849) in (let dtb_u_u864 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u864))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u866) -> (let dtb_u_u874 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u849) in (let dtb_u_u882 = (((((v_readIfaceListInEff_u_udirect dtb_u_u836) dtb_u_u837) dtb_u_u841) dtb_u_u844) dtb_u_u849) in (let dtb_u_u884 = (match dtb_u_u882 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u886) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u866, dtb_u_u886))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u884)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u888 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u889 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u888))))
  | _ -> failwith "DT: impossible branch"
))
# 776 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u843, dtb_u_u844) -> (let dtb_u_u852 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u843) _u_ueffTok) in (match dtb_u_u852 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u853 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u854 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u843).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u862 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u864 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u864))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u866) -> (let dtb_u_u874 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u882 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u844) _u_ueffTok) in (let dtb_u_u884 = (match dtb_u_u882 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u886) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u866, dtb_u_u886))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u884)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u888 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u888)
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u890 : string) (dtb_u_u891 : string) (dtb_u_u892 : string) (dtb_u_u893 : string) (dtb_u_u899 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u904 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u907 = ((((v_rootPkgTableEff_u_udirect dtb_u_u890) dtb_u_u892) dtb_u_u899) dtb_u_u904) in (let dtb_u_u915 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u890) dtb_u_u891) dtb_u_u892) dtb_u_u893) dtb_u_u899) dtb_u_u907) dtb_u_u904) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u890) dtb_u_u892) dtb_u_u899) dtb_u_u915)) dtb_u_u904)))))))

# 532 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u907 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u915 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u907) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u915)) _u_ueffTok))))

# 800 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 803 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 836 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 846 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 849 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 852 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if ((B_dData_dList.v_memName (dtb__161).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__162) mc1) else ((v_distinctPkgs dtb__162) (B_dData_dList.C_List__x58__x58_ ((dtb__161).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 858 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u934 : string) (dtb_u_u935 : string) (dtb_u_u939 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u940 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u940 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u941, dtb_u_u942) -> (Obj.repr ((fun (dtb_u_u947 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u950 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u934) dtb_u_u935) dtb_u_u939) dtb_u_u941) dtb_u_u947) in (let dtb_u_u958 = (((((v_probePairs_u_udirect dtb_u_u934) dtb_u_u935) dtb_u_u939) dtb_u_u942) dtb_u_u947) in (match dtb_u_u950 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u966 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u947) in (let dtb_u_u968 = dtb_u_u958 in dtb_u_u968))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u970) -> (let dtb_u_u978 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u947) in (let dtb_u_u980 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u941; B_dData_dPair.f_Pair_second = dtb_u_u970 }, dtb_u_u958)) in dtb_u_u980))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u983 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u984 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u983))))
  | _ -> failwith "DT: impossible branch"
))
# 858 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u941, dtb_u_u942) -> (let dtb_u_u950 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u941) _u_ueffTok) in (let dtb_u_u958 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u942) _u_ueffTok) in (match dtb_u_u950 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u966 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u968 = dtb_u_u958 in dtb_u_u968))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u970) -> (let dtb_u_u978 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u980 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u941; B_dData_dPair.f_Pair_second = dtb_u_u970 }, dtb_u_u958)) in dtb_u_u980))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u983 = B_dData_dList.C_List_Nil in dtb_u_u983)
  | _ -> failwith "DT: impossible branch"
))

# 875 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__174) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__174)) else ((v_findDepPackage mc0) dtb__175))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 941 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (if ((B_dData_dList.v_memName dtb__176) dtb__177) then true else (v_duplicateNamesOf dtb__177))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 955 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__178) = mc0) then (dtb__178).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__179))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__180; Frontend_dAst.f_Import_importIsQualified = dtb__181; Frontend_dAst.f_Import_importAlias = dtb__182; Frontend_dAst.f_Import_importRef = dtb__183 } -> dtb__180
  | _ -> failwith "DT: impossible branch"
))

# 986 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u1003 : string) (dtb_u_u1006 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1007 : string) (dtb_u_u1008 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1013 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1016 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u1003) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1006)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1006)) dtb_u_u1007) dtb_u_u1008) dtb_u_u1013) in (let dtb_u_u1018 = (match dtb_u_u1016 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1020) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u1008)
  | Base_dDiag.C_Check_OkC (dtb_u_u1021) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u1008) dtb_u_u1021))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1018))))))

# 986 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1016 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u1018 = (match dtb_u_u1016 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1020) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u1021) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u1021))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1018)))

# 971 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u1022 : string) (dtb_u_u1023 : string) (dtb_u_u1024 : string) (dtb_u_u1029 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1030 : string) (dtb_u_u1031 : string) -> (Obj.repr ((fun (dtb_u_u1036 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1039 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u1022) dtb_u_u1030) dtb_u_u1031) dtb_u_u1036) in (match dtb_u_u1039 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1040) -> (let dtb_u_u1042 = B_dData_dList.C_List_Nil in dtb_u_u1042)
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (let dtb_u_u1045 = (B_dData_dPair.v_firstOf dtb_u_u1044) in (let dtb_u_u1046 = (dtb_u_u1045).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1047 = (dtb_u_u1045).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1048 = dtb_u_u1046 in (match dtb_u_u1048 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1022) dtb_u_u1029) "") dtb_u_u1047)) dtb_u_u1036)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1049) -> (match dtb_u_u1049 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1050; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1051; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1052; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1053; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1054; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1055; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1056 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1022) dtb_u_u1029) dtb_u_u1050) dtb_u_u1047)) dtb_u_u1036)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 971 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1039 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u1039 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1040) -> (let dtb_u_u1042 = B_dData_dList.C_List_Nil in dtb_u_u1042)
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (let dtb_u_u1045 = (B_dData_dPair.v_firstOf dtb_u_u1044) in (let dtb_u_u1046 = (dtb_u_u1045).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1047 = (dtb_u_u1045).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1048 = dtb_u_u1046 in (match dtb_u_u1048 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u1047)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1049) -> (match dtb_u_u1049 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1050; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1051; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1052; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1053; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1054; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1055; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1056 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u1050) dtb_u_u1047)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u1057 : string) -> (Obj.repr ((fun (dtb_u_u1064 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1067 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1057) "VUNA_IFACE_TOOL") dtb_u_u1064) in (let dtb_u_u1069 = (dtb_u_u1067 <> "0") in dtb_u_u1069))))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1067 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u1069 = (dtb_u_u1067 <> "0") in dtb_u_u1069)))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1015 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1009 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 1018 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 1022 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 1056 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u1080 : string) (dtb_u_u1081 : string) (dtb_u_u1082 : string) (dtb_u_u1083 : string) (dtb_u_u1089 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1089).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1090) -> (let dtb_u_u1092 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1093 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1092))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u1080) dtb_u_u1081) dtb_u_u1082) dtb_u_u1083) dtb_u_u1089)
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1090) -> (let dtb_u_u1092 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1092)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1087 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u1094 : string) (dtb_u_u1097 : string) -> (Obj.repr ((fun (dtb_u_u1102 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1105 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1094) dtb_u_u1097) dtb_u_u1102) in (let dtb_u_u1111 = Obj.obj ((((fun dtb_u_u1115 dtb_u_u1116 -> (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1118 = Obj.obj (dtb_u_u1116) in (dtb_u_u1115 (dtb_u_u1118 dtb_u_u1117))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1094) dtb_u_u1097))) in (let dtb_u_u1119 = (dtb_u_u1111 dtb_u_u1102) in (let dtb_u_u1125 = Obj.obj ((((fun dtb_u_u1129 dtb_u_u1130 -> (Obj.repr ((fun (dtb_u_u1131 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1132 = Obj.obj (dtb_u_u1130) in (dtb_u_u1129 (dtb_u_u1132 dtb_u_u1131))))))) (fun (dtb_u_u1133 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1133))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1094) dtb_u_u1097))) in (let dtb_u_u1134 = (dtb_u_u1125 dtb_u_u1102) in (let dtb_u_u1136 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1097; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1105); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1119; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1134 } in dtb_u_u1136))))))))))

# 1087 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1105 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1111 = Obj.obj ((((fun dtb_u_u1115 dtb_u_u1116 -> (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1118 = Obj.obj (dtb_u_u1116) in (dtb_u_u1115 (dtb_u_u1118 dtb_u_u1117))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u1119 = (dtb_u_u1111 _u_ueffTok) in (let dtb_u_u1125 = Obj.obj ((((fun dtb_u_u1129 dtb_u_u1130 -> (Obj.repr ((fun (dtb_u_u1131 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1132 = Obj.obj (dtb_u_u1130) in (dtb_u_u1129 (dtb_u_u1132 dtb_u_u1131))))))) (fun (dtb_u_u1133 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1133))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u1134 = (dtb_u_u1125 _u_ueffTok) in (let dtb_u_u1136 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1105); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1119; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1134 } in dtb_u_u1136)))))))

# 1095 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u1138 : string) -> (Obj.repr ((fun (dtb_u_u1145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1148 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1138) dtb_u_u1145) in (let dtb_u_u1150 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1148 / 1000000) in dtb_u_u1150))))))

# 1095 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u1148 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1150 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1148 / 1000000) in dtb_u_u1150)))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1108 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u1152 : string) (dtb_u_u1155 : int) (dtb_u_u1156 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1157 = (Driver_dIface.v_siPathOf dtb_u_u1156) in (Obj.repr ((fun (dtb_u_u1162 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1165 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1152) dtb_u_u1157) dtb_u_u1162) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1165) false) then (let dtb_u_u1167 = false in dtb_u_u1167) else (let dtb_u_u1174 = Obj.obj ((((fun dtb_u_u1178 dtb_u_u1179 -> (Obj.repr ((fun (dtb_u_u1180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1181 = Obj.obj (dtb_u_u1179) in (dtb_u_u1178 (dtb_u_u1181 dtb_u_u1180))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1152) dtb_u_u1157))) in (let dtb_u_u1182 = (dtb_u_u1174 dtb_u_u1162) in (let dtb_u_u1188 = Obj.obj ((((fun dtb_u_u1192 dtb_u_u1193 -> (Obj.repr ((fun (dtb_u_u1194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1195 = Obj.obj (dtb_u_u1193) in (dtb_u_u1192 (dtb_u_u1195 dtb_u_u1194))))))) (fun (dtb_u_u1196 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1196))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1152) dtb_u_u1157))) in (let dtb_u_u1197 = (dtb_u_u1188 dtb_u_u1162) in (if (if (if (dtb_u_u1182 = (Driver_dIface.v_siMtimeOf dtb_u_u1156)) then (dtb_u_u1197 = (Driver_dIface.v_siSizeOf dtb_u_u1156)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1156) + v_mtimeSafetyWindowSec) <= dtb_u_u1155) else false) then (let dtb_u_u1199 = true in dtb_u_u1199) else (let dtb_u_u1208 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1152) dtb_u_u1157) dtb_u_u1162) in (let dtb_u_u1210 = ((Driver_dIface.v_payloadDigest dtb_u_u1208) = (Driver_dIface.v_siHashOf dtb_u_u1156)) in dtb_u_u1210))))))))))))))

# 1108 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1157 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1165 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1157) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1165) false) then (let dtb_u_u1167 = false in dtb_u_u1167) else (let dtb_u_u1174 = Obj.obj ((((fun dtb_u_u1178 dtb_u_u1179 -> (Obj.repr ((fun (dtb_u_u1180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1181 = Obj.obj (dtb_u_u1179) in (dtb_u_u1178 (dtb_u_u1181 dtb_u_u1180))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1157))) in (let dtb_u_u1182 = (dtb_u_u1174 _u_ueffTok) in (let dtb_u_u1188 = Obj.obj ((((fun dtb_u_u1192 dtb_u_u1193 -> (Obj.repr ((fun (dtb_u_u1194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1195 = Obj.obj (dtb_u_u1193) in (dtb_u_u1192 (dtb_u_u1195 dtb_u_u1194))))))) (fun (dtb_u_u1196 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1196))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1157))) in (let dtb_u_u1197 = (dtb_u_u1188 _u_ueffTok) in (if (if (if (dtb_u_u1182 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1197 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1199 = true in dtb_u_u1199) else (let dtb_u_u1208 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1157) _u_ueffTok) in (let dtb_u_u1210 = ((Driver_dIface.v_payloadDigest dtb_u_u1208) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1210)))))))))))

# 1128 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1212 : string) (dtb_u_u1215 : int) (dtb_u_u1216 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1216 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1217, dtb_u_u1218) -> (Obj.repr ((fun (dtb_u_u1223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1226 = ((((v_sourceFresh_u_udirect dtb_u_u1212) dtb_u_u1215) dtb_u_u1217) dtb_u_u1223) in (if dtb_u_u1226 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1212) dtb_u_u1215) dtb_u_u1218)) dtb_u_u1223) else (let dtb_u_u1228 = false in dtb_u_u1228))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1231 = true in (Obj.repr ((fun (dtb_u_u1232 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1231))))
  | _ -> failwith "DT: impossible branch"
))
# 1128 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1217, dtb_u_u1218) -> (let dtb_u_u1226 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1217) _u_ueffTok) in (if dtb_u_u1226 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1218)) _u_ueffTok) else (let dtb_u_u1228 = false in dtb_u_u1228)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1231 = true in dtb_u_u1231)
  | _ -> failwith "DT: impossible branch"
))

# 1177 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1233 : string) (dtb_u_u1236 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1241 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1242 = Obj.obj ((((fun dtb_u_u1246 dtb_u_u1247 -> (Obj.repr ((fun (dtb_u_u1248 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1249 = Obj.obj (dtb_u_u1247) in (dtb_u_u1246 (dtb_u_u1249 dtb_u_u1248))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1233) (dtb_u_u1236).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1250 = (dtb_u_u1242 dtb_u_u1241) in (let dtb_u_u1256 = Obj.obj ((((fun dtb_u_u1260 dtb_u_u1261 -> (Obj.repr ((fun (dtb_u_u1262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1263 = Obj.obj (dtb_u_u1261) in (dtb_u_u1260 (dtb_u_u1263 dtb_u_u1262))))))) (fun (dtb_u_u1264 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1264))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1233) (dtb_u_u1236).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1265 = (dtb_u_u1256 dtb_u_u1241) in (let dtb_u_u1267 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1236).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1236).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1250; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1265 } in dtb_u_u1267)))))))))

# 1177 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1242 = Obj.obj ((((fun dtb_u_u1246 dtb_u_u1247 -> (Obj.repr ((fun (dtb_u_u1248 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1249 = Obj.obj (dtb_u_u1247) in (dtb_u_u1246 (dtb_u_u1249 dtb_u_u1248))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1250 = (dtb_u_u1242 _u_ueffTok) in (let dtb_u_u1256 = Obj.obj ((((fun dtb_u_u1260 dtb_u_u1261 -> (Obj.repr ((fun (dtb_u_u1262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1263 = Obj.obj (dtb_u_u1261) in (dtb_u_u1260 (dtb_u_u1263 dtb_u_u1262))))))) (fun (dtb_u_u1264 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1264))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1265 = (dtb_u_u1256 _u_ueffTok) in (let dtb_u_u1267 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1250; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1265 } in dtb_u_u1267))))))

# 1202 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__233)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1271 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1407 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1274 : string) -> (Obj.repr ((fun (dtb_u_u1281 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1284 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1274) "VUNA_ELAB_FULL") dtb_u_u1281) in (let dtb_u_u1286 = (dtb_u_u1284 = "1") in dtb_u_u1286))))))

# 1407 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1284 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1286 = (dtb_u_u1284 = "1") in dtb_u_u1286)))

# 1415 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1288 : string) -> (Obj.repr ((fun (dtb_u_u1295 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1298 = ((v_coreAuditRequested_u_udirect dtb_u_u1288) dtb_u_u1295) in (let dtb_u_u1306 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1288) "VUNA_IFACE_AUDIT") dtb_u_u1295) in (let dtb_u_u1308 = (if (dtb_u_u1306 = "1") then true else dtb_u_u1298) in dtb_u_u1308)))))))

# 1415 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1298 = ((v_coreAuditRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1306 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1308 = (if (dtb_u_u1306 = "1") then true else dtb_u_u1298) in dtb_u_u1308))))

# 1426 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__240) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__240))
  | Base_dDiag.C_Check_OkC (dtb__241) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1432 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__242) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__242))
  | Base_dDiag.C_Check_OkC (dtb__243) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__243)))
  | _ -> failwith "DT: impossible branch"
))

# 1436 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__245) B_dData_dList.C_List_Nil) then dtb__244 else (String.concat "" [dtb__244; "\n"; (v_joinLines dtb__245)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1442 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1463 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1323 : string) (dtb_u_u1324 : string) (dtb_u_u1325 : string) (dtb_u_u1330 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1331 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u1330).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1339 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect dtb_u_u1323) dtb_u_u1324) dtb_u_u1325) dtb_u_u1330) dtb_u_u1336) in (let dtb_u_u1347 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u1323) dtb_u_u1324) dtb_u_u1336) in (let dtb_u_u1349 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1331); "|"; dtb_u_u1347; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u1339))])) in dtb_u_u1349))))))))

# 1463 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1331 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1339 = (((((Driver_dCompile_dMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1347 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1349 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1331); "|"; dtb_u_u1347; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dMeta.v_pairText) dtb_u_u1339))])) in dtb_u_u1349)))))

# 347 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1351 : string) (dtb_u_u1352 : string) (dtb_u_u1353 : string) (dtb_u_u1358 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1363 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1366 = (((((v_packageEnvHash_u_udirect dtb_u_u1351) dtb_u_u1352) dtb_u_u1353) dtb_u_u1358) dtb_u_u1363) in (let dtb_u_u1367 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1358); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1358); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1358)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1366); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1358) } in (let dtb_u_u1387 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1375 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1380 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1383 = (((((v_packageEnvHash_u_udirect dtb_u_u1351) dtb_u_u1352) dtb_u_u1353) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1375)) dtb_u_u1380) in (let dtb_u_u1385 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1375); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1375); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1375)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1383); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1375) } in dtb_u_u1385))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1358)) dtb_u_u1363) in (let dtb_u_u1389 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1367, dtb_u_u1387)) in dtb_u_u1389))))))))

# 347 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1366 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1367 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1366); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1387 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1375 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1380 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1383 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1375)) dtb_u_u1380) in (let dtb_u_u1385 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1375); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1375); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1375)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1383); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1375) } in dtb_u_u1385))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1389 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1367, dtb_u_u1387)) in dtb_u_u1389)))))

# 450 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1391 : string) (dtb_u_u1392 : string) (dtb_u_u1393 : string) (dtb_u_u1394 : string) (dtb_u_u1400 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1405 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1408 = (((((v_pkgTableEff_u_udirect dtb_u_u1391) dtb_u_u1393) dtb_u_u1394) dtb_u_u1400) dtb_u_u1405) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1391) dtb_u_u1392) dtb_u_u1393) dtb_u_u1394) dtb_u_u1400) dtb_u_u1408)) dtb_u_u1405))))))

# 450 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1408 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1408)) _u_ueffTok)))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1412 : string) (dtb_u_u1418 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1418).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1420 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1421 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1420))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1422) -> (((((v_ifaceModsEff dtb_u_u1409) dtb_u_u1410) dtb_u_u1411) dtb_u_u1412) dtb_u_u1418)
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1420 = B_dData_dList.C_List_Nil in dtb_u_u1420)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1422) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1423 : string) (dtb_u_u1424 : string) (dtb_u_u1425 : string) (dtb_u_u1426 : string) (dtb_u_u1432 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1437 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1440 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1423) dtb_u_u1424) dtb_u_u1425) dtb_u_u1426) dtb_u_u1432) dtb_u_u1437) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1423) dtb_u_u1425) dtb_u_u1432) dtb_u_u1440)) dtb_u_u1437))))))

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1440 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1440)) _u_ueffTok)))

# 1025 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1450 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1451 : string) (dtb_u_u1452 : string) -> (Obj.repr ((fun (dtb_u_u1457 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1460 = ((v_toolEnabled_u_udirect dtb_u_u1443) dtb_u_u1457) in (if dtb_u_u1460 then (let dtb_u_u1468 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1441) dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1450) dtb_u_u1457) in (let dtb_u_u1476 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1441) dtb_u_u1443) dtb_u_u1444) dtb_u_u1450) dtb_u_u1451) dtb_u_u1452) dtb_u_u1457) in (let dtb_u_u1477 = ((v_importClosureOf dtb_u_u1468) dtb_u_u1476) in (let dtb_u_u1478 = (((v_toolDepModsOf dtb_u_u1450) dtb_u_u1468) dtb_u_u1477) in (let dtb_u_u1479 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1478)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1441) dtb_u_u1443) dtb_u_u1450) dtb_u_u1478)) dtb_u_u1457)))))) else (let dtb_u_u1481 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1481)))))))

# 1025 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1460 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1460 then (let dtb_u_u1468 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1476 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1477 = ((v_importClosureOf dtb_u_u1468) dtb_u_u1476) in (let dtb_u_u1478 = (((v_toolDepModsOf ctx) dtb_u_u1468) dtb_u_u1477) in (let dtb_u_u1479 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1478)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1478)) _u_ueffTok)))))) else (let dtb_u_u1481 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1481))))

# 1043 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 1043 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1136 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1494 : string) (dtb_u_u1495 : string) (dtb_u_u1496 : string) (dtb_u_u1497 : string) (dtb_u_u1503 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1504 : t_ToolContext) (dtb_u_u1505 : string) (dtb_u_u1506 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1511 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1514 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1494) dtb_u_u1495) dtb_u_u1496) dtb_u_u1497) dtb_u_u1503) dtb_u_u1511) in (let dtb_u_u1522 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1494) dtb_u_u1503) dtb_u_u1505) dtb_u_u1506) dtb_u_u1511) in (let dtb_u_u1524 = ((v_importClosureOf dtb_u_u1514) dtb_u_u1522) in dtb_u_u1524)))))))

# 1136 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1514 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1522 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1524 = ((v_importClosureOf dtb_u_u1514) dtb_u_u1522) in dtb_u_u1524))))

# 1145 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1526 : string) (dtb_u_u1527 : string) (dtb_u_u1528 : string) (dtb_u_u1529 : string) (dtb_u_u1535 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1536 : string) (dtb_u_u1537 : string) -> (Obj.repr ((fun (dtb_u_u1542 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1545 = ((v_toolEnabled_u_udirect dtb_u_u1528) dtb_u_u1542) in (if dtb_u_u1545 then (let dtb_u_u1553 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1542) in (let dtb_u_u1561 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1526) dtb_u_u1527) dtb_u_u1528) dtb_u_u1529) dtb_u_u1535) dtb_u_u1542) in (let dtb_u_u1569 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1526) dtb_u_u1528) dtb_u_u1529) dtb_u_u1535) dtb_u_u1536) dtb_u_u1537) dtb_u_u1542) in (let dtb_u_u1570 = ((v_importClosureOf dtb_u_u1561) dtb_u_u1569) in (let dtb_u_u1571 = (((v_toolDepModsOf dtb_u_u1535) dtb_u_u1561) dtb_u_u1570) in (let dtb_u_u1572 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1571) in (let dtb_u_u1573 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1535) dtb_u_u1561)) in (let dtb_u_u1574 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1571)))) else 0) in (let dtb_u_u1582 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1526) dtb_u_u1528) dtb_u_u1535) dtb_u_u1571) dtb_u_u1542) in (match dtb_u_u1582 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1590 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1542) in (let dtb_u_u1592 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1592))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1594) -> (let dtb_u_u1602 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1542) in (let dtb_u_u1610 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1526)) dtb_u_u1571) dtb_u_u1542) in (let dtb_u_u1612 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1594; f_ToolContext_tcDepHashes = dtb_u_u1572; f_ToolContext_tcNeeded = dtb_u_u1570; f_ToolContext_tcOwnNames = dtb_u_u1573; f_ToolContext_tcStats = dtb_u_u1610 })) in dtb_u_u1612)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1621 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1542) in (let dtb_u_u1623 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1623))))))))

# 1145 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1545 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1545 then (let dtb_u_u1553 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1561 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1569 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1570 = ((v_importClosureOf dtb_u_u1561) dtb_u_u1569) in (let dtb_u_u1571 = (((v_toolDepModsOf ctx) dtb_u_u1561) dtb_u_u1570) in (let dtb_u_u1572 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1571) in (let dtb_u_u1573 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1561)) in (let dtb_u_u1574 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1571)))) else 0) in (let dtb_u_u1582 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1571) _u_ueffTok) in (match dtb_u_u1582 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1590 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1592 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1592))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1594) -> (let dtb_u_u1602 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1610 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1571) _u_ueffTok) in (let dtb_u_u1612 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1594; f_ToolContext_tcDepHashes = dtb_u_u1572; f_ToolContext_tcNeeded = dtb_u_u1570; f_ToolContext_tcOwnNames = dtb_u_u1573; f_ToolContext_tcStats = dtb_u_u1610 })) in dtb_u_u1612)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1621 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1623 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1623)))))

# 1291 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1627 : string) (dtb_u_u1628 : string) (dtb_u_u1634 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1635 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1634) = "") then (let dtb_u_u1637 = 0 in (Obj.repr ((fun (dtb_u_u1638 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1637)))) else (Obj.repr ((fun (dtb_u_u1643 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1646 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1625) dtb_u_u1626) dtb_u_u1627) dtb_u_u1628) dtb_u_u1634) dtb_u_u1643) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1635)) dtb_u_u1646) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1648 = 0 in dtb_u_u1648)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1650) -> (let dtb_u_u1658 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1625) dtb_u_u1627) dtb_u_u1634) dtb_u_u1643) in (let dtb_u_u1666 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1625) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1658; "/"; (dtb_u_u1650).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1635))) dtb_u_u1643) in (let dtb_u_u1674 = ((((((v_writeCoreObjectEff_u_udirect dtb_u_u1625) dtb_u_u1627) dtb_u_u1634) dtb_u_u1650) dtb_u_u1635) dtb_u_u1643) in (let dtb_u_u1676 = 0 in dtb_u_u1676))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1291 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1637 = 0 in dtb_u_u1637) else (let dtb_u_u1646 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1646) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1648 = 0 in dtb_u_u1648)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1650) -> (let dtb_u_u1658 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1666 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1658; "/"; (dtb_u_u1650).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u1674 = ((((((v_writeCoreObjectEff_u_udirect nFs) nEnv) ctx) dtb_u_u1650) mi) _u_ueffTok) in (let dtb_u_u1676 = 0 in dtb_u_u1676))))
  | _ -> failwith "DT: impossible branch"
))))

# 1276 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u1678 : string) (dtb_u_u1679 : string) (dtb_u_u1680 : string) (dtb_u_u1681 : string) (dtb_u_u1687 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1688 : t_ToolContext) (dtb_u_u1689 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1690 : Driver_dDt.t_CheckedPackage) (dtb_u_u1691 : string) (dtb_u_u1692 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1693 = (v_ifaceLocNorm dtb_u_u1687) in (let dtb_u_u1694 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1687)) dtb_u_u1692) (dtb_u_u1688).f_ToolContext_tcDepHashes) (dtb_u_u1690).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1689) (dtb_u_u1690).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1690).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1693) dtb_u_u1691) in (match dtb_u_u1694 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1695) -> (let dtb_u_u1697 = (Base_dDiag.C_Check_ErrC (dtb_u_u1695)) in (Obj.repr ((fun (dtb_u_u1698 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1697))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1699) -> (Obj.repr ((fun (dtb_u_u1704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1707 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1681) dtb_u_u1687) dtb_u_u1699) dtb_u_u1704) in (let dtb_u_u1709 = (Base_dDiag.C_Check_OkC (dtb_u_u1699)) in dtb_u_u1709)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1276 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1693 = (v_ifaceLocNorm ctx) in (let dtb_u_u1694 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1693) name) in (match dtb_u_u1694 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1695) -> (let dtb_u_u1697 = (Base_dDiag.C_Check_ErrC (dtb_u_u1695)) in dtb_u_u1697)
  | Base_dDiag.C_Check_OkC (dtb_u_u1699) -> (let dtb_u_u1707 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1699) _u_ueffTok) in (let dtb_u_u1709 = (Base_dDiag.C_Check_OkC (dtb_u_u1699)) in dtb_u_u1709))
  | _ -> failwith "DT: impossible branch"
))))

# 1452 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u1711 : string) (dtb_u_u1712 : string) (dtb_u_u1713 : string) (dtb_u_u1714 : string) (dtb_u_u1720 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1728 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1711) dtb_u_u1712) dtb_u_u1713) dtb_u_u1714) dtb_u_u1720) dtb_u_u1725) in (let dtb_u_u1730 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1720) dtb_u_u1728)) in dtb_u_u1730))))))

# 1452 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1728 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1730 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1728)) in dtb_u_u1730)))

# 1489 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1739 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1740 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1745 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1748 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1732) dtb_u_u1733) dtb_u_u1739) dtb_u_u1740) dtb_u_u1745) in (let dtb_u_u1750 = { B_dData_dPair.f_Pair_first = dtb_u_u1740; B_dData_dPair.f_Pair_second = dtb_u_u1748 } in dtb_u_u1750))))))

# 1489 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1748 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1750 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1748 } in dtb_u_u1750)))

# 1515 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (match (B_dData_dPair.v_secondOf dtb__307) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__308)
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> (B_dData_dList.C_List__x58__x58_ (dtb__309, (v_readIfaces dtb__308)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1533 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (if ((B_dData_dString.v_startsWith (dtb__310 ^ ".")) mc1) then true else ((v_fromDirty dtb__311) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1528 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (if ((v_fromDirty mc0) (dtb__312).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__313))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1525 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1540 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1549 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1502 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1775 : string) (dtb_u_u1776 : string) (dtb_u_u1777 : string) (dtb_u_u1782 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1783 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1788 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1791 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1775) dtb_u_u1776) dtb_u_u1777) dtb_u_u1782)) ((v_selfModsOf dtb_u_u1782) dtb_u_u1783)) dtb_u_u1788) in (let dtb_u_u1792 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1782) dtb_u_u1783)) in (let dtb_u_u1793 = (v_readIfaces dtb_u_u1791) in (let dtb_u_u1794 = ((B_dData_dList.v_filter (fun (dtb_u_u1799 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1799) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1793))))) dtb_u_u1792) in (let dtb_u_u1795 = ((v_collectClean dtb_u_u1794) dtb_u_u1793) in (let dtb_u_u1797 = (if ((B_dData_dList.v_length dtb_u_u1795) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1795))) in dtb_u_u1797))))))))))

# 1502 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1791 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1792 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1793 = (v_readIfaces dtb_u_u1791) in (let dtb_u_u1794 = ((B_dData_dList.v_filter (fun (dtb_u_u1799 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1799) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1793))))) dtb_u_u1792) in (let dtb_u_u1795 = ((v_collectClean dtb_u_u1794) dtb_u_u1793) in (let dtb_u_u1797 = (if ((B_dData_dList.v_length dtb_u_u1795) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1795))) in dtb_u_u1797)))))))

# 223 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1800 : string) (dtb_u_u1801 : string) (dtb_u_u1802 : string) (dtb_u_u1803 : string) (dtb_u_u1809 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1810 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1815 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1818 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1800) dtb_u_u1802) dtb_u_u1803) dtb_u_u1809) (dtb_u_u1810).f_SplitInputs_siClosure) dtb_u_u1815) in (let dtb_u_u1820 = (match dtb_u_u1818 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1822) -> dtb_u_u1822
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1820))))))

# 223 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1818 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1820 = (match dtb_u_u1818 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1822) -> dtb_u_u1822
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1820)))

# 1495 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u1823 : string) (dtb_u_u1824 : string) (dtb_u_u1825 : string) (dtb_u_u1826 : string) (dtb_u_u1832 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1837 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1840 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1823) dtb_u_u1824) dtb_u_u1825) dtb_u_u1826) dtb_u_u1832) dtb_u_u1837) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u1823) dtb_u_u1825) dtb_u_u1826) dtb_u_u1832) dtb_u_u1840)) dtb_u_u1837))))))

# 1495 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1840 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u1840)) _u_ueffTok)))

# 1561 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u1841 : string) (dtb_u_u1842 : string) (dtb_u_u1843 : string) (dtb_u_u1844 : string) (dtb_u_u1850 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1855 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1858 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1841) dtb_u_u1842) dtb_u_u1843) dtb_u_u1844) dtb_u_u1850) dtb_u_u1855) in (let dtb_u_u1866 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1841) dtb_u_u1843) dtb_u_u1844) dtb_u_u1850)) ((v_selfModsOf dtb_u_u1850) dtb_u_u1858)) dtb_u_u1855) in (let dtb_u_u1867 = ((v_selfModsOf dtb_u_u1850) dtb_u_u1858) in (let dtb_u_u1868 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1867) in (let dtb_u_u1869 = (v_readIfaces dtb_u_u1866) in (let dtb_u_u1870 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1869) in (let dtb_u_u1871 = ((B_dData_dList.v_filter (fun (dtb_u_u1885 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1885) dtb_u_u1870)))) dtb_u_u1868) in (let dtb_u_u1872 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1869) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1869) in (let dtb_u_u1873 = ((B_dData_dList.v_filter (fun (dtb_u_u1884 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1884) dtb_u_u1871)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1884) dtb_u_u1872)) else false))) dtb_u_u1868) in (let dtb_u_u1874 = ((B_dData_dList.v_filter (fun (dtb_u_u1883 : string) -> ((B_dData_dList.v_memName dtb_u_u1883) dtb_u_u1872))) dtb_u_u1868) in (let dtb_u_u1875 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1850) in (let dtb_u_u1876 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1880 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1880)); " hit"]))) dtb_u_u1873)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1881 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1881)); " stale:no-iface"]))) dtb_u_u1871)) ((B_dData_dList.v_map (fun (dtb_u_u1882 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1882)); " stale:reexport-dirty"]))) dtb_u_u1874))) in (let dtb_u_u1878 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1876) in dtb_u_u1878)))))))))))))))))

# 1561 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1858 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1866 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1858)) _u_ueffTok) in (let dtb_u_u1867 = ((v_selfModsOf ctx) dtb_u_u1858) in (let dtb_u_u1868 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1867) in (let dtb_u_u1869 = (v_readIfaces dtb_u_u1866) in (let dtb_u_u1870 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1869) in (let dtb_u_u1871 = ((B_dData_dList.v_filter (fun (dtb_u_u1885 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1885) dtb_u_u1870)))) dtb_u_u1868) in (let dtb_u_u1872 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1869) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1869) in (let dtb_u_u1873 = ((B_dData_dList.v_filter (fun (dtb_u_u1884 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1884) dtb_u_u1871)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1884) dtb_u_u1872)) else false))) dtb_u_u1868) in (let dtb_u_u1874 = ((B_dData_dList.v_filter (fun (dtb_u_u1883 : string) -> ((B_dData_dList.v_memName dtb_u_u1883) dtb_u_u1872))) dtb_u_u1868) in (let dtb_u_u1875 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1876 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1880 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1880)); " hit"]))) dtb_u_u1873)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1881 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1881)); " stale:no-iface"]))) dtb_u_u1871)) ((B_dData_dList.v_map (fun (dtb_u_u1882 : string) -> (String.concat "" ["explain "; dtb_u_u1875; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1882)); " stale:reexport-dirty"]))) dtb_u_u1874))) in (let dtb_u_u1878 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1876) in dtb_u_u1878))))))))))))))

# 1579 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1579 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1589 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u1905 : string) (dtb_u_u1906 : string) (dtb_u_u1907 : string) (dtb_u_u1908 : string) (dtb_u_u1914 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1919 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1922 = ((((((v_ownCleanInfo_u_udirect dtb_u_u1905) dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) dtb_u_u1914) dtb_u_u1919) in (let dtb_u_u1924 = (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1926) -> dtb_u_u1926
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1924))))))

# 1589 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1922 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1924 = (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1926) -> dtb_u_u1926
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1924)))

# 1309 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u1927 : string) (dtb_u_u1928 : string) (dtb_u_u1929 : string) (dtb_u_u1930 : string) (dtb_u_u1936 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1937 : Driver_dDt.t_CheckedPackage) (dtb_u_u1938 : string) (dtb_u_u1939 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u1944 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1947 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1936) dtb_u_u1944) in (let dtb_u_u1955 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1936) dtb_u_u1944) in (let dtb_u_u1956 = (v_ifaceLocNorm dtb_u_u1936) in (let dtb_u_u1957 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1936)) dtb_u_u1939) dtb_u_u1955) (dtb_u_u1937).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1947) (dtb_u_u1937).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1937).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1956) dtb_u_u1938) in (match dtb_u_u1957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> (let dtb_u_u1960 = (Base_dDiag.C_Check_ErrC (dtb_u_u1958)) in dtb_u_u1960)
  | Base_dDiag.C_Check_OkC (dtb_u_u1962) -> (let dtb_u_u1970 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1936) dtb_u_u1962) dtb_u_u1944) in (let dtb_u_u1972 = (Base_dDiag.C_Check_OkC (dtb_u_u1962)) in dtb_u_u1972))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1309 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1947 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1955 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1956 = (v_ifaceLocNorm ctx) in (let dtb_u_u1957 = (((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u1955) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1947) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1956) name) in (match dtb_u_u1957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> (let dtb_u_u1960 = (Base_dDiag.C_Check_ErrC (dtb_u_u1958)) in dtb_u_u1960)
  | Base_dDiag.C_Check_OkC (dtb_u_u1962) -> (let dtb_u_u1970 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1962) _u_ueffTok) in (let dtb_u_u1972 = (Base_dDiag.C_Check_OkC (dtb_u_u1962)) in dtb_u_u1972))
  | _ -> failwith "DT: impossible branch"
))))))

# 1621 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (if ((Driver_dIface.v_miNameOf dtb__336) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__336))) else ((v_cleanHashOf dtb__337) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1608 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__338, dtb__339) -> (match dtb__338 with
  | { B_dData_dPair.f_Pair_first = dtb__340; B_dData_dPair.f_Pair_second = dtb__341 } -> (if (dtb__341 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__339) else (match ((B_dData_dList.v_lookupPair dtb__340) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> (if (dtb__342 = dtb__341) then (((v_moduleDepsOk mc0) mc1) dtb__339) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__340) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (if (dtb__343 = dtb__341) then (((v_moduleDepsOk mc0) mc1) dtb__339) else false)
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

# 1258 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__344)) then ((((v_cleanPass mc0) dtb__345) (B_dData_dList.C_List__x58__x58_ (dtb__344, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__344, mc3))) else (let p = ((((v_cleanPass mc0) dtb__345) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__344, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1243 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__346; B_dData_dPair.f_Pair_second = dtb__347 } -> (match dtb__346 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__347)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__347) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__347)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__346) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__347)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1641 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u2002 : string) (dtb_u_u2003 : string) (dtb_u_u2007 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u2012 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2015 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u2003) (dtb_u_u2007).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u2012) in (let dtb_u_u2021 = Obj.obj ((((fun dtb_u_u2025 dtb_u_u2026 -> (Obj.repr ((fun (dtb_u_u2027 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2028 = Obj.obj (dtb_u_u2026) in (dtb_u_u2025 (dtb_u_u2028 dtb_u_u2027))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u2002) dtb_u_u2015))) in (let dtb_u_u2029 = (dtb_u_u2021 dtb_u_u2012) in (let dtb_u_u2035 = Obj.obj ((((fun dtb_u_u2039 dtb_u_u2040 -> (Obj.repr ((fun (dtb_u_u2041 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2042 = Obj.obj (dtb_u_u2040) in (dtb_u_u2039 (dtb_u_u2042 dtb_u_u2041))))))) (fun (dtb_u_u2043 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2043))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u2002) dtb_u_u2015))) in (let dtb_u_u2044 = (dtb_u_u2035 dtb_u_u2012) in (let dtb_u_u2046 = { B_dData_dPair.f_Pair_first = (dtb_u_u2007).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2015; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u2007).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2029; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2044 } } in dtb_u_u2046))))))))))

# 1641 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u2015 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u2021 = Obj.obj ((((fun dtb_u_u2025 dtb_u_u2026 -> (Obj.repr ((fun (dtb_u_u2027 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2028 = Obj.obj (dtb_u_u2026) in (dtb_u_u2025 (dtb_u_u2028 dtb_u_u2027))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u2015))) in (let dtb_u_u2029 = (dtb_u_u2021 _u_ueffTok) in (let dtb_u_u2035 = Obj.obj ((((fun dtb_u_u2039 dtb_u_u2040 -> (Obj.repr ((fun (dtb_u_u2041 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2042 = Obj.obj (dtb_u_u2040) in (dtb_u_u2039 (dtb_u_u2042 dtb_u_u2041))))))) (fun (dtb_u_u2043 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2043))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u2015))) in (let dtb_u_u2044 = (dtb_u_u2035 _u_ueffTok) in (let dtb_u_u2046 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2015; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2029; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2044 } } in dtb_u_u2046)))))))

# 1638 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1638 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1656 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__356) -> true
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u2057 : string) (dtb_u_u2058 : string) (dtb_u_u2059 : string) (dtb_u_u2060 : string) (dtb_u_u2066 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2066) = "") then (let dtb_u_u2068 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2069 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2068)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2066)) then (let dtb_u_u2071 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2072 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2071)))) else (Obj.repr ((fun (dtb_u_u2077 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2080 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060) dtb_u_u2066) dtb_u_u2077) in (let dtb_u_u2082 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2080)) in dtb_u_u2082))))))))

# 493 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2068 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2068) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2071 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2071) else (let dtb_u_u2080 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2082 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2080)) in dtb_u_u2082)))))

# 1663 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 946 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__359)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 910 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u2091 : string) (dtb_u_u2092 : string) (dtb_u_u2096 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2097 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2098 : string) -> (Obj.repr ((fun (dtb_u_u2103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2106 = (((((v_probePairs_u_udirect dtb_u_u2091) dtb_u_u2092) dtb_u_u2096) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u2098)) dtb_u_u2097)) dtb_u_u2103) in (let dtb_u_u2107 = ((B_dData_dList.v_map (fun (dtb_u_u2112 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2112))))) dtb_u_u2106) in (let dtb_u_u2108 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u2096) dtb_u_u2098) dtb_u_u2097)) in (let dtb_u_u2110 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2108) dtb_u_u2107) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2106))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2110))))))))

# 910 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2106 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u2107 = ((B_dData_dList.v_map (fun (dtb_u_u2112 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2112))))) dtb_u_u2106) in (let dtb_u_u2108 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u2110 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2108) dtb_u_u2107) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2106))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2110)))))

# 1672 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__362) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__362) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__363) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__363)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1686 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u2117 : string) -> (Obj.repr ((fun (dtb_u_u2124 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2127 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2117) "VUNA_IFACE_WRITE") dtb_u_u2124) in (let dtb_u_u2129 = (dtb_u_u2127 <> "0") in dtb_u_u2129))))))

# 1686 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2127 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u2129 = (dtb_u_u2127 <> "0") in dtb_u_u2129)))

# 1790 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__366, dtb__367) -> (if ((B_dData_dList.v_memName (dtb__366).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__367) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__366).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__367) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1807 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__368) in (let h2 = (Driver_dIface.v_hashOfIface dtb__368) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__368); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__369) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1824 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u2142 : string) (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2149 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2150 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2151 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2151 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2152, dtb_u_u2153) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2152)) dtb_u_u2150) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2149) dtb_u_u2150) dtb_u_u2153)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2154) -> (Obj.repr ((fun (dtb_u_u2159 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2162 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2149) dtb_u_u2159) in (let dtb_u_u2170 = ((((v_readIfaceInEff_u_udirect dtb_u_u2142) dtb_u_u2162) (dtb_u_u2154).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u2159) in (let dtb_u_u2171 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2170) dtb_u_u2152) in (let dtb_u_u2179 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2142) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2162; "/"; (dtb_u_u2154).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2171))) dtb_u_u2159) in (let dtb_u_u2187 = ((((((v_writeCoreObjectEff_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2149) dtb_u_u2154) dtb_u_u2171) dtb_u_u2159) in (let dtb_u_u2195 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2149) dtb_u_u2150) dtb_u_u2153) dtb_u_u2159) in (let dtb_u_u2197 = (if (dtb_u_u2179 > 0) then (dtb_u_u2195 + 1) else dtb_u_u2195) in dtb_u_u2197))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2200 = 0 in (Obj.repr ((fun (dtb_u_u2201 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2200))))
  | _ -> failwith "DT: impossible branch"
))
# 1824 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2152, dtb_u_u2153) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2152)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2153)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2154) -> (let dtb_u_u2162 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2170 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2162) (dtb_u_u2154).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2171 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2170) dtb_u_u2152) in (let dtb_u_u2179 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2162; "/"; (dtb_u_u2154).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2171))) _u_ueffTok) in (let dtb_u_u2187 = ((((((v_writeCoreObjectEff_u_udirect nFs) nEnv) mc0) dtb_u_u2154) dtb_u_u2171) _u_ueffTok) in (let dtb_u_u2195 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2153) _u_ueffTok) in (let dtb_u_u2197 = (if (dtb_u_u2179 > 0) then (dtb_u_u2195 + 1) else dtb_u_u2195) in dtb_u_u2197)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2200 = 0 in dtb_u_u2200)
  | _ -> failwith "DT: impossible branch"
))

# 1849 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2202 : string) -> (Obj.repr ((fun (dtb_u_u2209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2212 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2202) "VUNA_IFACE_SELFTEST") dtb_u_u2209) in (let dtb_u_u2214 = (dtb_u_u2212 = "1") in dtb_u_u2214))))))

# 1849 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2212 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2214 = (dtb_u_u2212 = "1") in dtb_u_u2214)))

# 1602 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2216 : string) (dtb_u_u2219 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2227 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2216) dtb_u_u2224) in (let dtb_u_u2229 = (if dtb_u_u2227 then ((Driver_dIface.v_hashOfIface dtb_u_u2219) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2219)) else true) in dtb_u_u2229))))))

# 1602 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2227 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2229 = (if dtb_u_u2227 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2229)))

# 1221 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2231 : string) (dtb_u_u2232 : string) (dtb_u_u2236 : int) (dtb_u_u2237 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2238 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2237 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2239, dtb_u_u2240) -> (Obj.repr ((fun (dtb_u_u2245 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2248 = (((v_payloadSelfOk_u_udirect dtb_u_u2232) dtb_u_u2239) dtb_u_u2245) in (let dtb_u_u2249 = (if dtb_u_u2248 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2239))) else 0)) in (let dtb_u_u2257 = ((((v_sourceFresh_u_udirect dtb_u_u2231) dtb_u_u2236) (Driver_dIface.v_miSourceOf dtb_u_u2239)) dtb_u_u2245) in (let dtb_u_u2258 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2239)) in (let dtb_u_u2259 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2239)) in (let dtb_u_u2260 = (if (if (if dtb_u_u2257 then dtb_u_u2258 else false) then dtb_u_u2248 else false) then (B_dData_dBool.v_not dtb_u_u2259) else false) in (let dtb_u_u2261 = (if dtb_u_u2248 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2262 = (if dtb_u_u2257 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2263 = (if dtb_u_u2258 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2264 = (if dtb_u_u2259 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2231) dtb_u_u2232) dtb_u_u2236) dtb_u_u2240) (if dtb_u_u2260 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2239, dtb_u_u2238)) else dtb_u_u2238))) dtb_u_u2245))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2266 = (B_dData_dList.v_reverse dtb_u_u2238) in (Obj.repr ((fun (dtb_u_u2267 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2266))))
  | _ -> failwith "DT: impossible branch"
))
# 1221 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2239, dtb_u_u2240) -> (let dtb_u_u2248 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2239) _u_ueffTok) in (let dtb_u_u2249 = (if dtb_u_u2248 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2239))) else 0)) in (let dtb_u_u2257 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2239)) _u_ueffTok) in (let dtb_u_u2258 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2239)) in (let dtb_u_u2259 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2239)) in (let dtb_u_u2260 = (if (if (if dtb_u_u2257 then dtb_u_u2258 else false) then dtb_u_u2248 else false) then (B_dData_dBool.v_not dtb_u_u2259) else false) in (let dtb_u_u2261 = (if dtb_u_u2248 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2262 = (if dtb_u_u2257 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2263 = (if dtb_u_u2258 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2264 = (if dtb_u_u2259 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2240) (if dtb_u_u2260 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2239, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2266 = (B_dData_dList.v_reverse mc2) in dtb_u_u2266)
  | _ -> failwith "DT: impossible branch"
))

# 1215 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2268 : string) (dtb_u_u2269 : string) (dtb_u_u2273 : int) (dtb_u_u2274 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2275 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2276 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2281 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2284 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2268) dtb_u_u2269) dtb_u_u2273) dtb_u_u2275) B_dData_dList.C_List_Nil) dtb_u_u2281) in (let dtb_u_u2286 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2284) + 1)) dtb_u_u2274) dtb_u_u2284) dtb_u_u2276) in dtb_u_u2286))))))

# 1215 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2284 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2286 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2284) + 1)) depTbl) dtb_u_u2284) cleanRev) in dtb_u_u2286)))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2288 : string) (dtb_u_u2289 : string) (dtb_u_u2290 : string) (dtb_u_u2291 : string) (dtb_u_u2297 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2298 : t_ToolContext) (dtb_u_u2299 : int) (dtb_u_u2300 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2301 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2306 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2309 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2288) dtb_u_u2289) dtb_u_u2290) dtb_u_u2291) dtb_u_u2297) dtb_u_u2306) in (let dtb_u_u2310 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2301) dtb_u_u2300)) ((v_selfModsOf dtb_u_u2297) dtb_u_u2309)) in (let dtb_u_u2311 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2310)) in (let dtb_u_u2319 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2288) dtb_u_u2290) dtb_u_u2297) dtb_u_u2310) dtb_u_u2306) in (let dtb_u_u2320 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2319)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2288) dtb_u_u2290) dtb_u_u2299) (dtb_u_u2298).f_ToolContext_tcDepHashes) dtb_u_u2319) B_dData_dList.C_List_Nil)) dtb_u_u2306))))))))))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2309 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2310 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2309)) in (let dtb_u_u2311 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2310)) in (let dtb_u_u2319 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2310) _u_ueffTok) in (let dtb_u_u2320 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2319)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2319) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 1801 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2321 : string) (dtb_u_u2324 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2329 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2332 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2321) dtb_u_u2329) in (let dtb_u_u2334 = (if dtb_u_u2332 then (v_ifaceSelfCheckGo dtb_u_u2324) else true) in dtb_u_u2334))))))

# 1801 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2332 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2334 = (if dtb_u_u2332 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2334)))

# 1704 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2338 : string) (dtb_u_u2339 : string) (dtb_u_u2345 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2346 : Driver_dDt.t_CheckedPackage) (dtb_u_u2347 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2348 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2345) = "") then (let dtb_u_u2350 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2351 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2350)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2345)) then (let dtb_u_u2353 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2354 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2353)))) else (Obj.repr ((fun (dtb_u_u2359 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2362 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2336) dtb_u_u2338) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2345)) dtb_u_u2359) in (let dtb_u_u2363 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2371 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2337) dtb_u_u2359) in (let dtb_u_u2377 = Obj.obj ((match dtb_u_u2347 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2379) -> (let dtb_u_u2381 = dtb_u_u2379 in (Obj.repr ((fun (dtb_u_u2382 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2381))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) dtb_u_u2345)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2383 = (dtb_u_u2377 dtb_u_u2359) in (let dtb_u_u2391 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2337) dtb_u_u2359) in (let dtb_u_u2399 = (((((v_ownSourceInfos_u_udirect dtb_u_u2336) dtb_u_u2338) dtb_u_u2345) dtb_u_u2383) dtb_u_u2359) in (let dtb_u_u2407 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2337) dtb_u_u2359) in (let dtb_u_u2408 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2345) dtb_u_u2383)) in (let dtb_u_u2409 = ((v_selfModsOf dtb_u_u2345) dtb_u_u2383) in (let dtb_u_u2410 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2348) in (let dtb_u_u2411 = ((v_exportedOwnOf dtb_u_u2345) dtb_u_u2409) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2345)) dtb_u_u2399) dtb_u_u2408) (dtb_u_u2346).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2348) (dtb_u_u2346).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2346).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2346).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2345)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2412) -> (let dtb_u_u2413 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2412))) else 0) in (let dtb_u_u2415 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2415))
  | Base_dDiag.C_Check_OkC (dtb_u_u2417) -> (let dtb_u_u2425 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2337) dtb_u_u2359) in (let dtb_u_u2426 = ((v_missingNamesOf dtb_u_u2411) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2417)) in (let dtb_u_u2427 = ((B_dData_dList.v_filter (fun (dtb_u_u2472 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2472)) dtb_u_u2410)))) dtb_u_u2417) in (if ((B_dData_dList.v_length dtb_u_u2426) > 0) then (let dtb_u_u2428 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2409)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2411)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2417)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2426)])) else 0) in (let dtb_u_u2430 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2430)) else (let dtb_u_u2439 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2338) dtb_u_u2427) dtb_u_u2359) in (if (B_dData_dBool.v_not dtb_u_u2439) then (let dtb_u_u2440 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2427)))) else 0) in (let dtb_u_u2442 = (Base_dDiag.C_Check_OkC (dtb_u_u2417)) in dtb_u_u2442)) else (let dtb_u_u2451 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2359) in (let dtb_u_u2459 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2336) dtb_u_u2338) dtb_u_u2339) dtb_u_u2345) dtb_u_u2409) dtb_u_u2427) dtb_u_u2359) in (let dtb_u_u2467 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2337) dtb_u_u2359) in (let dtb_u_u2468 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2459); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2417)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2409)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2391 - dtb_u_u2371) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2407 - dtb_u_u2391) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2425 - dtb_u_u2407) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2467 - dtb_u_u2425) / 1000)); "ms"])) else 0) in (let dtb_u_u2470 = (Base_dDiag.C_Check_OkC (dtb_u_u2417)) in dtb_u_u2470)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1704 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2350 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2350) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2353 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2353) else (let dtb_u_u2362 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2363 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2371 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2377 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2379) -> (let dtb_u_u2381 = dtb_u_u2379 in (Obj.repr ((fun (dtb_u_u2382 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2381))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2383 = (dtb_u_u2377 _u_ueffTok) in (let dtb_u_u2391 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2399 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2383) _u_ueffTok) in (let dtb_u_u2407 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2408 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2383)) in (let dtb_u_u2409 = ((v_selfModsOf ctx) dtb_u_u2383) in (let dtb_u_u2410 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2411 = ((v_exportedOwnOf ctx) dtb_u_u2409) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2399) dtb_u_u2408) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2412) -> (let dtb_u_u2413 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2412))) else 0) in (let dtb_u_u2415 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2415))
  | Base_dDiag.C_Check_OkC (dtb_u_u2417) -> (let dtb_u_u2425 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2426 = ((v_missingNamesOf dtb_u_u2411) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2417)) in (let dtb_u_u2427 = ((B_dData_dList.v_filter (fun (dtb_u_u2472 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2472)) dtb_u_u2410)))) dtb_u_u2417) in (if ((B_dData_dList.v_length dtb_u_u2426) > 0) then (let dtb_u_u2428 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2409)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2411)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2417)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2426)])) else 0) in (let dtb_u_u2430 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2430)) else (let dtb_u_u2439 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2427) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2439) then (let dtb_u_u2440 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2427)))) else 0) in (let dtb_u_u2442 = (Base_dDiag.C_Check_OkC (dtb_u_u2417)) in dtb_u_u2442)) else (let dtb_u_u2451 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2459 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2409) dtb_u_u2427) _u_ueffTok) in (let dtb_u_u2467 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2468 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2459); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2417)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2409)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2391 - dtb_u_u2371) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2407 - dtb_u_u2391) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2425 - dtb_u_u2407) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2467 - dtb_u_u2425) / 1000)); "ms"])) else 0) in (let dtb_u_u2470 = (Base_dDiag.C_Check_OkC (dtb_u_u2417)) in dtb_u_u2470)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1698 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2473 : string) (dtb_u_u2474 : string) (dtb_u_u2475 : string) (dtb_u_u2476 : string) (dtb_u_u2482 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2483 : Driver_dDt.t_CheckedPackage) (dtb_u_u2484 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2485 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2490 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2493 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2475) dtb_u_u2490) in (if (B_dData_dBool.v_not dtb_u_u2493) then (let dtb_u_u2495 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2495) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2473) dtb_u_u2474) dtb_u_u2475) dtb_u_u2476) dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485)) dtb_u_u2490)))))))

# 1698 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2493 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2493) then (let dtb_u_u2495 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2495) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 206 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u2497 : string) (dtb_u_u2498 : string) (dtb_u_u2499 : string) (dtb_u_u2500 : string) (dtb_u_u2506 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2507 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2508 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2509 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u2510 : string) -> (match dtb_u_u2509 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2511) -> (match dtb_u_u2511 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2512; B_dData_dPair.f_Pair_second = dtb_u_u2513 } -> (Obj.repr ((fun (dtb_u_u2518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2521 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2497) dtb_u_u2498) dtb_u_u2499) dtb_u_u2500) dtb_u_u2506) dtb_u_u2513) dtb_u_u2507) dtb_u_u2508) dtb_u_u2518) in (match dtb_u_u2521 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2522) -> (let dtb_u_u2524 = (Base_dDiag.C_Check_ErrC (dtb_u_u2522)) in dtb_u_u2524)
  | Base_dDiag.C_Check_OkC (dtb_u_u2526) -> (let dtb_u_u2534 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2497) dtb_u_u2499) dtb_u_u2500) dtb_u_u2506) dtb_u_u2510) (Driver_dSplit.v_canonicalTopo dtb_u_u2512)) dtb_u_u2518) in (let dtb_u_u2536 = (match dtb_u_u2534 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2538) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2538))
  | Base_dDiag.C_Check_OkC (dtb_u_u2539) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2539; B_dData_dPair.f_Pair_second = (dtb_u_u2513).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2536))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2540) -> (let dtb_u_u2542 = (Base_dDiag.C_Check_ErrC (dtb_u_u2540)) in (Obj.repr ((fun (dtb_u_u2543 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2542))))
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2511) -> (match dtb_u_u2511 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2512; B_dData_dPair.f_Pair_second = dtb_u_u2513 } -> (let dtb_u_u2521 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u2513) mc1) mc2) _u_ueffTok) in (match dtb_u_u2521 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2522) -> (let dtb_u_u2524 = (Base_dDiag.C_Check_ErrC (dtb_u_u2522)) in dtb_u_u2524)
  | Base_dDiag.C_Check_OkC (dtb_u_u2526) -> (let dtb_u_u2534 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u2512)) _u_ueffTok) in (let dtb_u_u2536 = (match dtb_u_u2534 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2538) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2538))
  | Base_dDiag.C_Check_OkC (dtb_u_u2539) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2539; B_dData_dPair.f_Pair_second = (dtb_u_u2513).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2536))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2540) -> (let dtb_u_u2542 = (Base_dDiag.C_Check_ErrC (dtb_u_u2540)) in dtb_u_u2542)
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2544 : string) (dtb_u_u2545 : string) (dtb_u_u2546 : string) (dtb_u_u2547 : string) (dtb_u_u2548 : string) (dtb_u_u2555 : t_SplitInputs) (dtb_u_u2556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2557 : string) (dtb_u_u2558 : bool) (dtb_u_u2559 : string) -> (Obj.repr ((fun (dtb_u_u2564 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2567 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u2544) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2556) dtb_u_u2555) dtb_u_u2564) in (let dtb_u_u2575 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2556) (dtb_u_u2555).f_SplitInputs_siDepIfaces) dtb_u_u2557) dtb_u_u2558) dtb_u_u2564) in ((Obj.magic (((((((((v_publishChecked dtb_u_u2544) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2556) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2555).f_SplitInputs_siClosure))) dtb_u_u2567) dtb_u_u2575) dtb_u_u2559)) dtb_u_u2564)))))))

# 195 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2567 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2575 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2567) dtb_u_u2575) outDir)) _u_ueffTok))))

# 191 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 191 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 235 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2592 : string) (dtb_u_u2593 : string) (dtb_u_u2594 : string) (dtb_u_u2595 : string) (dtb_u_u2596 : string) (dtb_u_u2603 : t_SplitInputs) (dtb_u_u2604 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2605 : string) (dtb_u_u2606 : bool) (dtb_u_u2607 : string) -> (Obj.repr ((fun (dtb_u_u2612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2615 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2592) dtb_u_u2593) dtb_u_u2594) dtb_u_u2595) dtb_u_u2596) dtb_u_u2604) (dtb_u_u2603).f_SplitInputs_siDepIfaces) dtb_u_u2605) dtb_u_u2606) dtb_u_u2612) in (let dtb_u_u2623 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2592) dtb_u_u2593) dtb_u_u2595) dtb_u_u2596) dtb_u_u2604) dtb_u_u2605) dtb_u_u2606) dtb_u_u2612) in (let dtb_u_u2624 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2605)) else 0) in (let dtb_u_u2630 = Obj.obj ((let dtb_u_u2633 = ((((v_auditCompare "compile") dtb_u_u2605) (v_splitSignatureOf dtb_u_u2615)) (v_splitSignatureOf dtb_u_u2623)) in (Obj.repr ((fun (dtb_u_u2634 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2633))))) in (let dtb_u_u2635 = (dtb_u_u2630 dtb_u_u2612) in (match dtb_u_u2635 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2636) -> (let dtb_u_u2638 = (Base_dDiag.C_Check_ErrC (dtb_u_u2636)) in dtb_u_u2638)
  | Base_dDiag.C_Check_OkC (dtb_u_u2640) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2592) dtb_u_u2594) dtb_u_u2595) dtb_u_u2596) dtb_u_u2604) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2603).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2615) dtb_u_u2607)) dtb_u_u2612)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 235 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2615 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2623 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2624 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2630 = Obj.obj ((let dtb_u_u2633 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2615)) (v_splitSignatureOf dtb_u_u2623)) in (Obj.repr ((fun (dtb_u_u2634 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2633))))) in (let dtb_u_u2635 = (dtb_u_u2630 _u_ueffTok) in (match dtb_u_u2635 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2636) -> (let dtb_u_u2638 = (Base_dDiag.C_Check_ErrC (dtb_u_u2636)) in dtb_u_u2638)
  | Base_dDiag.C_Check_OkC (dtb_u_u2640) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2615) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 160 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2641 : string) (dtb_u_u2642 : string) (dtb_u_u2643 : string) (dtb_u_u2644 : string) (dtb_u_u2645 : string) (dtb_u_u2652 : t_SplitInputs) (dtb_u_u2653 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2654 : string) (dtb_u_u2655 : bool) (dtb_u_u2656 : string) -> (Obj.repr ((fun (dtb_u_u2661 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2664 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2644) dtb_u_u2661) in (if dtb_u_u2664 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2641) dtb_u_u2642) dtb_u_u2643) dtb_u_u2644) dtb_u_u2645) dtb_u_u2652) dtb_u_u2653) dtb_u_u2654) dtb_u_u2655) dtb_u_u2656)) dtb_u_u2661) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2641) dtb_u_u2642) dtb_u_u2643) dtb_u_u2644) dtb_u_u2645) dtb_u_u2652) dtb_u_u2653) dtb_u_u2654) dtb_u_u2655) dtb_u_u2656)) dtb_u_u2661)))))))

# 160 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2664 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2664 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1694 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1694 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1681 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1681 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1865 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2688 : string) (dtb_u_u2689 : string) (dtb_u_u2690 : string) (dtb_u_u2691 : string) (dtb_u_u2697 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2698 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2699 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2700 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2705 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2706 = Obj.obj (dtb_u_u2700) in (let dtb_u_u2708 = (dtb_u_u2706 dtb_u_u2705) in (match dtb_u_u2708 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2709) -> (let dtb_u_u2711 = (Base_dDiag.C_Check_ErrC (dtb_u_u2709)) in dtb_u_u2711)
  | Base_dDiag.C_Check_OkC (dtb_u_u2713) -> (let dtb_u_u2721 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2688) dtb_u_u2689) dtb_u_u2690) dtb_u_u2691) dtb_u_u2697) (B_dData_dPair.v_secondOf dtb_u_u2713)) dtb_u_u2698) dtb_u_u2699) dtb_u_u2705) in (match dtb_u_u2721 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2722) -> (let dtb_u_u2724 = (Base_dDiag.C_Check_ErrC (dtb_u_u2722)) in dtb_u_u2724)
  | Base_dDiag.C_Check_OkC (dtb_u_u2726) -> (let dtb_u_u2728 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2713); B_dData_dPair.f_Pair_second = dtb_u_u2726 })) in dtb_u_u2728)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1865 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2706 = Obj.obj (checked) in (let dtb_u_u2708 = (dtb_u_u2706 _u_ueffTok) in (match dtb_u_u2708 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2709) -> (let dtb_u_u2711 = (Base_dDiag.C_Check_ErrC (dtb_u_u2709)) in dtb_u_u2711)
  | Base_dDiag.C_Check_OkC (dtb_u_u2713) -> (let dtb_u_u2721 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2713)) pre) clean) _u_ueffTok) in (match dtb_u_u2721 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2722) -> (let dtb_u_u2724 = (Base_dDiag.C_Check_ErrC (dtb_u_u2722)) in dtb_u_u2724)
  | Base_dDiag.C_Check_OkC (dtb_u_u2726) -> (let dtb_u_u2728 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2713); B_dData_dPair.f_Pair_second = dtb_u_u2726 })) in dtb_u_u2728)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1859 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1859 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2742 : string) (dtb_u_u2743 : string) (dtb_u_u2744 : string) (dtb_u_u2745 : string) (dtb_u_u2751 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2752 : string) -> (let dtb_u_u2753 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2761 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2742) dtb_u_u2743) dtb_u_u2744) dtb_u_u2745) dtb_u_u2751) dtb_u_u2758) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2742) dtb_u_u2743) dtb_u_u2744) dtb_u_u2745) dtb_u_u2751) dtb_u_u2761) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2742) dtb_u_u2744) dtb_u_u2745) dtb_u_u2751) dtb_u_u2752))) dtb_u_u2758)))))))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2753 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2761 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2761) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 1856 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 1856 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 1879 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2773 : string) (dtb_u_u2774 : string) (dtb_u_u2775 : string) (dtb_u_u2780 : bool) (dtb_u_u2781 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2782 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2780 then (let dtb_u_u2784 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u2785 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2784)))) else (Obj.repr ((fun (dtb_u_u2790 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2793 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2773) dtb_u_u2774) dtb_u_u2775) dtb_u_u2781) dtb_u_u2782) dtb_u_u2790) in (let dtb_u_u2795 = (match dtb_u_u2793 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2797) -> dtb_u_u2797
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2795)))))))

# 1879 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u2784 = B_dData_dList.C_List_Nil in dtb_u_u2784) else (let dtb_u_u2793 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u2795 = (match dtb_u_u2793 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2797) -> dtb_u_u2797
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2795))))

# 1941 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u2798 : string) (dtb_u_u2799 : string) (dtb_u_u2800 : string) (dtb_u_u2801 : string) (dtb_u_u2807 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2808 : string B_dData_dList.t_List) -> (let dtb_u_u2809 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2814 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2817 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2798) dtb_u_u2799) dtb_u_u2800) dtb_u_u2801) dtb_u_u2807) dtb_u_u2814) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2798) dtb_u_u2799) dtb_u_u2800) dtb_u_u2801) dtb_u_u2807) dtb_u_u2817) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2798) dtb_u_u2800) dtb_u_u2801) dtb_u_u2807) dtb_u_u2808))) dtb_u_u2814)))))))

# 1941 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2809 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2817 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2817) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 74 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u2818 : string) (dtb_u_u2819 : string) (dtb_u_u2820 : string) (dtb_u_u2821 : string) (dtb_u_u2827 : int) (dtb_u_u2828 : bool) (dtb_u_u2829 : bool) (dtb_u_u2830 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u2831 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2828) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2830)) in (Obj.repr ((fun (dtb_u_u2836 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2839 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2818) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2830)) dtb_u_u2836) in (if dtb_u_u2839 then (let dtb_u_u2847 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u2818) dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2827) dtb_u_u2829) dtb_u_u2831) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2830)) dtb_u_u2836) in (let dtb_u_u2848 = dtb_u_u2847 in (match dtb_u_u2848 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2849) -> (match dtb_u_u2849 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2850; B_dData_dPair.f_Pair_second = dtb_u_u2851 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2830) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2853 = (Base_dDiag.C_Check_OkC (dtb_u_u2850)) in dtb_u_u2853)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2855) -> (let dtb_u_u2863 = ((v_elabFullRequested_u_udirect dtb_u_u2820) dtb_u_u2836) in (let dtb_u_u2864 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2855) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2851)) in (if (if (B_dData_dBool.v_not dtb_u_u2863) then dtb_u_u2864 else false) then (let dtb_u_u2865 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2855)))) else 0) in (let dtb_u_u2867 = (Base_dDiag.C_Check_OkC (dtb_u_u2850)) in dtb_u_u2867)) else (let dtb_u_u2876 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2818) dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2827) false) dtb_u_u2831) dtb_u_u2855) dtb_u_u2836) in (let dtb_u_u2877 = dtb_u_u2876 in (match dtb_u_u2877 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2878) -> (match dtb_u_u2878 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2879; B_dData_dPair.f_Pair_second = dtb_u_u2880 } -> (let dtb_u_u2882 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2850) dtb_u_u2879))) in dtb_u_u2882)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2884) -> (let dtb_u_u2886 = (Base_dDiag.C_Check_ErrC (dtb_u_u2884)) in dtb_u_u2886)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2888) -> (let dtb_u_u2890 = (Base_dDiag.C_Check_ErrC (dtb_u_u2888)) in dtb_u_u2890)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2830) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2893 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u2830) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u2830)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u2830)) in dtb_u_u2893)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2895) -> (let dtb_u_u2903 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2818) dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2827) dtb_u_u2829) dtb_u_u2831) dtb_u_u2895) dtb_u_u2836) in (let dtb_u_u2904 = dtb_u_u2903 in (match dtb_u_u2904 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2905) -> (match dtb_u_u2905 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2906; B_dData_dPair.f_Pair_second = dtb_u_u2907 } -> (let dtb_u_u2909 = (Base_dDiag.C_Check_OkC (dtb_u_u2906)) in dtb_u_u2909)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2911) -> (let dtb_u_u2913 = (Base_dDiag.C_Check_ErrC (dtb_u_u2911)) in dtb_u_u2913)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 817 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u2915 : string) (dtb_u_u2916 : string) (dtb_u_u2917 : string) (dtb_u_u2918 : string) (dtb_u_u2924 : int) (dtb_u_u2925 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2926 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u2925).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2928 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2929 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2928))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2930) -> (Obj.repr ((fun (dtb_u_u2935 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2938 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u2915) dtb_u_u2916) dtb_u_u2917) dtb_u_u2918) dtb_u_u2924) dtb_u_u2925) dtb_u_u2926) dtb_u_u2935) in (match dtb_u_u2938 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2939 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2941 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2941))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2943) -> (let dtb_u_u2945 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2943))) in dtb_u_u2945)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 881 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u2947 : string) (dtb_u_u2948 : string) (dtb_u_u2949 : string) (dtb_u_u2950 : string) (dtb_u_u2956 : int) (dtb_u_u2957 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2958 : string) -> (if (dtb_u_u2956 <= 0) then (let dtb_u_u2960 = false in (Obj.repr ((fun (dtb_u_u2961 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2960)))) else (match ((v_findDepPackage dtb_u_u2958) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u2957)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2963 = false in (Obj.repr ((fun (dtb_u_u2964 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2963))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2965) -> (let dtb_u_u2966 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u2958)) else 0) in (Obj.repr ((fun (dtb_u_u2971 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2974 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u2971) in (let dtb_u_u2982 = (((((((((v_checkPackageAt_u_udirect dtb_u_u2947) dtb_u_u2948) dtb_u_u2949) dtb_u_u2950) (dtb_u_u2956 - 1)) false) false) dtb_u_u2965) dtb_u_u2971) in (let dtb_u_u2984 = (match dtb_u_u2982 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2986) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2987) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2984)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 899 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u2988 : string) (dtb_u_u2989 : string) (dtb_u_u2990 : string) (dtb_u_u2991 : string) (dtb_u_u2997 : int) (dtb_u_u2998 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2999 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3000 : string) -> (Obj.repr ((fun (dtb_u_u3005 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3008 = ((((((v_probeRequired_u_udirect dtb_u_u2988) dtb_u_u2990) dtb_u_u2998) dtb_u_u2999) dtb_u_u3000) dtb_u_u3005) in (match dtb_u_u3008 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3009) -> (let dtb_u_u3011 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3009)) in dtb_u_u3011)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3020 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u2988) dtb_u_u2989) dtb_u_u2990) dtb_u_u2991) dtb_u_u2997) dtb_u_u2998) dtb_u_u3000) dtb_u_u3005) in (if dtb_u_u3020 then ((Obj.magic (((((v_probeRequired dtb_u_u2988) dtb_u_u2990) dtb_u_u2998) dtb_u_u2999) dtb_u_u3000)) dtb_u_u3005) else (let dtb_u_u3022 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3022)))
  | _ -> failwith "DT: impossible branch"
))))))
# 919 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u3024 : string) (dtb_u_u3025 : string) (dtb_u_u3026 : string) (dtb_u_u3027 : string) (dtb_u_u3033 : int) (dtb_u_u3034 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3035 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3036 : string B_dData_dList.t_List) (dtb_u_u3037 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u3036 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3038, dtb_u_u3039) -> (Obj.repr ((fun (dtb_u_u3044 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3047 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u3024) dtb_u_u3025) dtb_u_u3026) dtb_u_u3027) dtb_u_u3033) dtb_u_u3034) dtb_u_u3035) dtb_u_u3038) dtb_u_u3044) in (match dtb_u_u3047 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3049 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3049)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3051) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u3024) dtb_u_u3025) dtb_u_u3026) dtb_u_u3027) dtb_u_u3033) dtb_u_u3034) dtb_u_u3035) dtb_u_u3039) ((B_dData_dList.v_append dtb_u_u3037) dtb_u_u3051))) dtb_u_u3044)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u3037) then (let dtb_u_u3052 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3054 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3055 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3054))))) else (let dtb_u_u3057 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3037)) in (Obj.repr ((fun (dtb_u_u3058 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3057)))))
  | _ -> failwith "DT: impossible branch"
))
# 960 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1326 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u3071 : string) (dtb_u_u3072 : string) (dtb_u_u3073 : string) (dtb_u_u3074 : string) (dtb_u_u3080 : int) (dtb_u_u3081 : bool) (dtb_u_u3082 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3083 : string) -> (Obj.repr ((fun (dtb_u_u3088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3091 = ((v_elabFullRequested_u_udirect dtb_u_u3073) dtb_u_u3088) in (if dtb_u_u3091 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u3071) dtb_u_u3072) dtb_u_u3073) dtb_u_u3074) dtb_u_u3082) dtb_u_u3083)) dtb_u_u3088) else (let dtb_u_u3099 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3071) dtb_u_u3072) dtb_u_u3073) dtb_u_u3074) dtb_u_u3082) dtb_u_u3088) in (let dtb_u_u3107 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3073) dtb_u_u3088) in (if dtb_u_u3107 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u3071) dtb_u_u3072) dtb_u_u3073) dtb_u_u3074) dtb_u_u3080) dtb_u_u3081) dtb_u_u3082) dtb_u_u3099) dtb_u_u3083)) dtb_u_u3088) else (let dtb_u_u3115 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3071) dtb_u_u3072) dtb_u_u3073) dtb_u_u3074) dtb_u_u3080) dtb_u_u3081) dtb_u_u3082) dtb_u_u3099) dtb_u_u3083) dtb_u_u3088) in (let dtb_u_u3123 = (((((((v_cleanForWrite_u_udirect dtb_u_u3071) dtb_u_u3073) dtb_u_u3074) dtb_u_u3081) dtb_u_u3082) dtb_u_u3099) dtb_u_u3088) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3071) dtb_u_u3072) dtb_u_u3073) dtb_u_u3074) dtb_u_u3082) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3099))) dtb_u_u3123) (let dtb_u_u3125 = dtb_u_u3115 in (Obj.repr ((fun (dtb_u_u3126 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3125)))))) dtb_u_u3088))))))))))))
# 1346 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u3127 : string) (dtb_u_u3128 : string) (dtb_u_u3129 : string) (dtb_u_u3130 : string) (dtb_u_u3136 : int) (dtb_u_u3137 : bool) (dtb_u_u3138 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3139 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3140 : string) -> (Obj.repr ((fun (dtb_u_u3145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3148 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3127) dtb_u_u3128) dtb_u_u3129) dtb_u_u3130) dtb_u_u3136) dtb_u_u3138) dtb_u_u3139) dtb_u_u3145) in (match dtb_u_u3148 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3149 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3127) dtb_u_u3129) dtb_u_u3130) dtb_u_u3138) dtb_u_u3140)) dtb_u_u3145))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3150) -> (let dtb_u_u3158 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3127) dtb_u_u3129) dtb_u_u3130) dtb_u_u3138) dtb_u_u3139) dtb_u_u3145) in (match dtb_u_u3158 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3159) -> (let dtb_u_u3160 = (if dtb_u_u3137 then B_dData_dList.C_List_Nil else dtb_u_u3159) in (let dtb_u_u3161 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3138)))) else 0) in (let dtb_u_u3162 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3160)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u3127) dtb_u_u3129) dtb_u_u3130) dtb_u_u3138) dtb_u_u3140) dtb_u_u3150) dtb_u_u3160)) dtb_u_u3145))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3138)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u3127) dtb_u_u3129) dtb_u_u3130) dtb_u_u3138) dtb_u_u3140) dtb_u_u3150)) dtb_u_u3145))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1388 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3164 : string) (dtb_u_u3165 : string) (dtb_u_u3166 : string) (dtb_u_u3167 : string) (dtb_u_u3173 : int) (dtb_u_u3174 : bool) (dtb_u_u3175 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3176 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3177 : string) -> (Obj.repr ((fun (dtb_u_u3182 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3185 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3164) dtb_u_u3165) dtb_u_u3166) dtb_u_u3167) dtb_u_u3173) dtb_u_u3174) dtb_u_u3175) dtb_u_u3176) dtb_u_u3177) dtb_u_u3182) in (let dtb_u_u3193 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3164) dtb_u_u3166) dtb_u_u3167) dtb_u_u3175) dtb_u_u3177) dtb_u_u3182) in (let dtb_u_u3194 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3177)) else 0) in (let dtb_u_u3200 = Obj.obj ((let dtb_u_u3203 = ((((v_auditCompare "check") dtb_u_u3177) (v_checkSignatureOf dtb_u_u3185)) (v_checkSignatureOf dtb_u_u3193)) in (Obj.repr ((fun (dtb_u_u3204 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3203))))) in (let dtb_u_u3205 = (dtb_u_u3200 dtb_u_u3182) in (match dtb_u_u3205 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3206) -> (let dtb_u_u3208 = (Base_dDiag.C_Check_ErrC (dtb_u_u3206)) in dtb_u_u3208)
  | Base_dDiag.C_Check_OkC (dtb_u_u3210) -> (let dtb_u_u3218 = (((((((v_cleanForWrite_u_udirect dtb_u_u3164) dtb_u_u3166) dtb_u_u3167) dtb_u_u3174) dtb_u_u3175) dtb_u_u3176) dtb_u_u3182) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3164) dtb_u_u3165) dtb_u_u3166) dtb_u_u3167) dtb_u_u3175) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3176))) dtb_u_u3218) (let dtb_u_u3220 = dtb_u_u3185 in (Obj.repr ((fun (dtb_u_u3221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3220)))))) dtb_u_u3182))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 1892 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3222 : string) (dtb_u_u3223 : string) (dtb_u_u3224 : string) (dtb_u_u3225 : string) (dtb_u_u3231 : int) (dtb_u_u3232 : bool) (dtb_u_u3233 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3234 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3242 = ((v_elabFullRequested_u_udirect dtb_u_u3224) dtb_u_u3239) in (if dtb_u_u3242 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3233) dtb_u_u3234)) dtb_u_u3239) else (let dtb_u_u3250 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3233) dtb_u_u3239) in (let dtb_u_u3258 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3224) dtb_u_u3239) in (if dtb_u_u3258 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3231) dtb_u_u3232) dtb_u_u3233) dtb_u_u3250) dtb_u_u3234)) dtb_u_u3239) else (let dtb_u_u3266 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3231) dtb_u_u3232) dtb_u_u3233) dtb_u_u3250) dtb_u_u3234) dtb_u_u3239) in (let dtb_u_u3274 = (((((((v_cleanForWrite_u_udirect dtb_u_u3222) dtb_u_u3224) dtb_u_u3225) dtb_u_u3232) dtb_u_u3233) dtb_u_u3250) dtb_u_u3239) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3233) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3250))) dtb_u_u3274) (let dtb_u_u3276 = dtb_u_u3266 in (Obj.repr ((fun (dtb_u_u3277 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3276)))))) dtb_u_u3239))))))))))))
# 1910 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3278 : string) (dtb_u_u3279 : string) (dtb_u_u3280 : string) (dtb_u_u3281 : string) (dtb_u_u3287 : int) (dtb_u_u3288 : bool) (dtb_u_u3289 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3290 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3291 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3296 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3299 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3278) dtb_u_u3279) dtb_u_u3280) dtb_u_u3281) dtb_u_u3287) dtb_u_u3289) dtb_u_u3290) dtb_u_u3296) in (match dtb_u_u3299 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3300 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3278) dtb_u_u3280) dtb_u_u3281) dtb_u_u3289) dtb_u_u3291)) dtb_u_u3296))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3301) -> (let dtb_u_u3309 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3278) dtb_u_u3280) dtb_u_u3281) dtb_u_u3289) dtb_u_u3290) dtb_u_u3296) in (match dtb_u_u3309 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3310) -> (let dtb_u_u3311 = (if dtb_u_u3288 then B_dData_dList.C_List_Nil else dtb_u_u3310) in (let dtb_u_u3312 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3289)))) else 0) in (let dtb_u_u3313 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3311)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3278) dtb_u_u3280) dtb_u_u3281) dtb_u_u3289) dtb_u_u3291) dtb_u_u3301) dtb_u_u3311)) dtb_u_u3296))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3314 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3289)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3278) dtb_u_u3280) dtb_u_u3281) dtb_u_u3289) dtb_u_u3291) dtb_u_u3301)) dtb_u_u3296))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1949 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3315 : string) (dtb_u_u3316 : string) (dtb_u_u3317 : string) (dtb_u_u3318 : string) (dtb_u_u3324 : int) (dtb_u_u3325 : bool) (dtb_u_u3326 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3327 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3328 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3333 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3336 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3315) dtb_u_u3316) dtb_u_u3317) dtb_u_u3318) dtb_u_u3324) dtb_u_u3325) dtb_u_u3326) dtb_u_u3327) dtb_u_u3328) dtb_u_u3333) in (let dtb_u_u3344 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3315) dtb_u_u3317) dtb_u_u3318) dtb_u_u3326) dtb_u_u3328) dtb_u_u3333) in (let dtb_u_u3345 = (v_joinLines dtb_u_u3328) in (let dtb_u_u3346 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3345)) else 0) in (let dtb_u_u3352 = Obj.obj ((let dtb_u_u3355 = ((((v_auditCompare "check-lib") dtb_u_u3345) (v_checkSignatureOf dtb_u_u3336)) (v_checkSignatureOf dtb_u_u3344)) in (Obj.repr ((fun (dtb_u_u3356 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3355))))) in (let dtb_u_u3357 = (dtb_u_u3352 dtb_u_u3333) in (match dtb_u_u3357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3358) -> (let dtb_u_u3360 = (Base_dDiag.C_Check_ErrC (dtb_u_u3358)) in dtb_u_u3360)
  | Base_dDiag.C_Check_OkC (dtb_u_u3362) -> (let dtb_u_u3370 = (((((((v_cleanForWrite_u_udirect dtb_u_u3315) dtb_u_u3317) dtb_u_u3318) dtb_u_u3325) dtb_u_u3326) dtb_u_u3327) dtb_u_u3333) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3315) dtb_u_u3316) dtb_u_u3317) dtb_u_u3318) dtb_u_u3326) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3327))) dtb_u_u3370) (let dtb_u_u3372 = dtb_u_u3336 in (Obj.repr ((fun (dtb_u_u3373 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3372)))))) dtb_u_u3333))
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 74 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u2831 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u2839 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2839 then (let dtb_u_u2847 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2831) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u2848 = dtb_u_u2847 in (match dtb_u_u2848 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2849) -> (match dtb_u_u2849 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2850; B_dData_dPair.f_Pair_second = dtb_u_u2851 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2853 = (Base_dDiag.C_Check_OkC (dtb_u_u2850)) in dtb_u_u2853)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2855) -> (let dtb_u_u2863 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2864 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2855) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2851)) in (if (if (B_dData_dBool.v_not dtb_u_u2863) then dtb_u_u2864 else false) then (let dtb_u_u2865 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2855)))) else 0) in (let dtb_u_u2867 = (Base_dDiag.C_Check_OkC (dtb_u_u2850)) in dtb_u_u2867)) else (let dtb_u_u2876 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u2831) dtb_u_u2855) _u_ueffTok) in (let dtb_u_u2877 = dtb_u_u2876 in (match dtb_u_u2877 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2878) -> (match dtb_u_u2878 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2879; B_dData_dPair.f_Pair_second = dtb_u_u2880 } -> (let dtb_u_u2882 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2850) dtb_u_u2879))) in dtb_u_u2882)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2884) -> (let dtb_u_u2886 = (Base_dDiag.C_Check_ErrC (dtb_u_u2884)) in dtb_u_u2886)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2888) -> (let dtb_u_u2890 = (Base_dDiag.C_Check_ErrC (dtb_u_u2888)) in dtb_u_u2890)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2893 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u2893)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2895) -> (let dtb_u_u2903 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2831) dtb_u_u2895) _u_ueffTok) in (let dtb_u_u2904 = dtb_u_u2903 in (match dtb_u_u2904 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2905) -> (match dtb_u_u2905 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2906; B_dData_dPair.f_Pair_second = dtb_u_u2907 } -> (let dtb_u_u2909 = (Base_dDiag.C_Check_OkC (dtb_u_u2906)) in dtb_u_u2909)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2911) -> (let dtb_u_u2913 = (Base_dDiag.C_Check_ErrC (dtb_u_u2911)) in dtb_u_u2913)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 817 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2928 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2928)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2930) -> (let dtb_u_u2938 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2938 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2939 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2941 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2941))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2943) -> (let dtb_u_u2945 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2943))) in dtb_u_u2945)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 881 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u2960 = false in dtb_u_u2960) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2963 = false in dtb_u_u2963)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2965) -> (let dtb_u_u2966 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u2974 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u2982 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u2965) _u_ueffTok) in (let dtb_u_u2984 = (match dtb_u_u2982 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2986) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u2987) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2984))))
  | _ -> failwith "DT: impossible branch"
)))
# 899 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u3008 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u3008 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3009) -> (let dtb_u_u3011 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3009)) in dtb_u_u3011)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3020 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u3020 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u3022 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3022)))
  | _ -> failwith "DT: impossible branch"
)))
# 919 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3038, dtb_u_u3039) -> (let dtb_u_u3047 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3038) _u_ueffTok) in (match dtb_u_u3047 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3049 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3049)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3051) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3039) ((B_dData_dList.v_append mc4) dtb_u_u3051))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u3052 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3054 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3054)) else (let dtb_u_u3057 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u3057))
  | _ -> failwith "DT: impossible branch"
))
# 960 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1326 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3091 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3091 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u3099 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3107 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3107 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3099) entry)) _u_ueffTok) else (let dtb_u_u3115 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3099) entry) _u_ueffTok) in (let dtb_u_u3123 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3099) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3099))) dtb_u_u3123) (let dtb_u_u3125 = dtb_u_u3115 in (Obj.repr ((fun (dtb_u_u3126 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3125)))))) _u_ueffTok)))))))))
# 1346 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3148 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3148 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3149 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3150) -> (let dtb_u_u3158 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3158 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3159) -> (let dtb_u_u3160 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3159) in (let dtb_u_u3161 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3162 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3160)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3150) dtb_u_u3160)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3150)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1388 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3185 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3193 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3194 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3200 = Obj.obj ((let dtb_u_u3203 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3185)) (v_checkSignatureOf dtb_u_u3193)) in (Obj.repr ((fun (dtb_u_u3204 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3203))))) in (let dtb_u_u3205 = (dtb_u_u3200 _u_ueffTok) in (match dtb_u_u3205 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3206) -> (let dtb_u_u3208 = (Base_dDiag.C_Check_ErrC (dtb_u_u3206)) in dtb_u_u3208)
  | Base_dDiag.C_Check_OkC (dtb_u_u3210) -> (let dtb_u_u3218 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u3218) (let dtb_u_u3220 = dtb_u_u3185 in (Obj.repr ((fun (dtb_u_u3221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3220)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))
# 1892 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3242 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3242 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3250 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3258 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3258 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3250) names)) _u_ueffTok) else (let dtb_u_u3266 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3250) names) _u_ueffTok) in (let dtb_u_u3274 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3250) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3250))) dtb_u_u3274) (let dtb_u_u3276 = dtb_u_u3266 in (Obj.repr ((fun (dtb_u_u3277 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3276)))))) _u_ueffTok)))))))))
# 1910 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3299 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3299 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3300 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3301) -> (let dtb_u_u3309 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3309 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3310) -> (let dtb_u_u3311 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3310) in (let dtb_u_u3312 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3313 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3311)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3301) dtb_u_u3311)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3314 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3301)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1949 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3336 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3344 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3345 = (v_joinLines names) in (let dtb_u_u3346 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3345)) else 0) in (let dtb_u_u3352 = Obj.obj ((let dtb_u_u3355 = ((((v_auditCompare "check-lib") dtb_u_u3345) (v_checkSignatureOf dtb_u_u3336)) (v_checkSignatureOf dtb_u_u3344)) in (Obj.repr ((fun (dtb_u_u3356 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3355))))) in (let dtb_u_u3357 = (dtb_u_u3352 _u_ueffTok) in (match dtb_u_u3357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3358) -> (let dtb_u_u3360 = (Base_dDiag.C_Check_ErrC (dtb_u_u3358)) in dtb_u_u3360)
  | Base_dDiag.C_Check_OkC (dtb_u_u3362) -> (let dtb_u_u3370 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u3370) (let dtb_u_u3372 = dtb_u_u3336 in (Obj.repr ((fun (dtb_u_u3373 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3372)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))))))))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 70 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 814 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 814 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 806 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3392 : string) (dtb_u_u3393 : string) (dtb_u_u3394 : string) (dtb_u_u3395 : string) (dtb_u_u3401 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3406 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3409 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3392) dtb_u_u3393) dtb_u_u3394) dtb_u_u3395) dtb_u_u3401) dtb_u_u3406) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3392) dtb_u_u3393) dtb_u_u3394) dtb_u_u3395) dtb_u_u3401) dtb_u_u3409)) dtb_u_u3406))))))

# 806 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3409 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3409)) _u_ueffTok)))

# 1046 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3410 : string) (dtb_u_u3411 : string) (dtb_u_u3412 : string) (dtb_u_u3413 : string) (dtb_u_u3419 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3424 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3427 = ((v_toolEnabled_u_udirect dtb_u_u3412) dtb_u_u3424) in (if dtb_u_u3427 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3410) dtb_u_u3411) dtb_u_u3412) dtb_u_u3413) dtb_u_u3419)) dtb_u_u3424) else (let dtb_u_u3429 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3429)))))))

# 1046 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3427 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3427 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3429 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3429))))

# 1971 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3431 : string) (dtb_u_u3432 : string) (dtb_u_u3433 : string) (dtb_u_u3434 : string) (dtb_u_u3440 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3448 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3440) dtb_u_u3445) in (let dtb_u_u3456 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3440) dtb_u_u3448) dtb_u_u3445) in (let dtb_u_u3458 = { f_SplitInputs_siClosure = dtb_u_u3448; f_SplitInputs_siDepIfaces = dtb_u_u3456 } in dtb_u_u3458)))))))

# 1971 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3448 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3456 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3448) _u_ueffTok) in (let dtb_u_u3458 = { f_SplitInputs_siClosure = dtb_u_u3448; f_SplitInputs_siDepIfaces = dtb_u_u3456 } in dtb_u_u3458))))

# 152 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3460 : string) (dtb_u_u3461 : string) (dtb_u_u3462 : string) (dtb_u_u3463 : string) (dtb_u_u3464 : string) (dtb_u_u3471 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3472 : string) (dtb_u_u3473 : bool) (dtb_u_u3474 : string) -> (Obj.repr ((fun (dtb_u_u3479 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3482 = ((((((v_splitInputsOf_u_udirect dtb_u_u3460) dtb_u_u3462) dtb_u_u3463) dtb_u_u3464) dtb_u_u3471) dtb_u_u3479) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3460) dtb_u_u3461) dtb_u_u3462) dtb_u_u3463) dtb_u_u3464) dtb_u_u3482) dtb_u_u3471) dtb_u_u3472) dtb_u_u3473) dtb_u_u3474)) dtb_u_u3479))))))

# 152 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3482 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3482) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1077 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__576; f_ToolContext_tcDepHashes = dtb__577; f_ToolContext_tcNeeded = dtb__578; f_ToolContext_tcOwnNames = dtb__579; f_ToolContext_tcStats = dtb__580 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__581; f_ToolContext_tcDepHashes = dtb__582; f_ToolContext_tcNeeded = dtb__583; f_ToolContext_tcOwnNames = dtb__584; f_ToolContext_tcStats = dtb__585 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 1079 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__586; f_ToolContext_tcDepHashes = dtb__587; f_ToolContext_tcNeeded = dtb__588; f_ToolContext_tcOwnNames = dtb__589; f_ToolContext_tcStats = dtb__590 } -> dtb__588
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__591; f_ToolContext_tcDepHashes = dtb__592; f_ToolContext_tcNeeded = dtb__593; f_ToolContext_tcOwnNames = dtb__594; f_ToolContext_tcStats = dtb__595 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 1083 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__596; f_ToolContext_tcDepHashes = dtb__597; f_ToolContext_tcNeeded = dtb__598; f_ToolContext_tcOwnNames = dtb__599; f_ToolContext_tcStats = dtb__600 } -> dtb__600
  | _ -> failwith "DT: impossible branch"
))

# 1967 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__601; f_SplitInputs_siDepIfaces = dtb__602 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 1968 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__603; f_SplitInputs_siDepIfaces = dtb__604 } -> dtb__604
  | _ -> failwith "DT: impossible branch"
))
