open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports
and t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 61 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_mapEff = (fun dtb_u_u4 dtb_u_u5 -> (match dtb_u_u5 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u6, dtb_u_u7) -> (Obj.repr ((fun (dtb_u_u12 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u13 = Obj.obj ((dtb_u_u4 dtb_u_u6)) in (let dtb_u_u15 = (dtb_u_u13 dtb_u_u12) in (let dtb_u_u23 = (((v_mapEff_u_udirect dtb_u_u4) dtb_u_u7) dtb_u_u12) in (let dtb_u_u25 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u15, dtb_u_u23)) in dtb_u_u25)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u28 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u28))))
  | _ -> failwith "DT: impossible branch"
))
# 61 "Vuna/Compiler/Driver/Compile.vuna"
and v_mapEff_u_udirect = (fun mc0 mc1 _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u6, dtb_u_u7) -> (let dtb_u_u13 = Obj.obj ((mc0 dtb_u_u6)) in (let dtb_u_u15 = (dtb_u_u13 _u_ueffTok) in (let dtb_u_u23 = (((v_mapEff_u_udirect mc0) dtb_u_u7) _u_ueffTok) in (let dtb_u_u25 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u15, dtb_u_u23)) in dtb_u_u25))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u28 = B_dData_dList.C_List_Nil in dtb_u_u28)
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_concatMapEff = (fun dtb_u_u33 dtb_u_u34 -> (match dtb_u_u34 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u35, dtb_u_u36) -> (Obj.repr ((fun (dtb_u_u41 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u42 = Obj.obj ((dtb_u_u33 dtb_u_u35)) in (let dtb_u_u44 = (dtb_u_u42 dtb_u_u41) in (let dtb_u_u52 = (((v_concatMapEff_u_udirect dtb_u_u33) dtb_u_u36) dtb_u_u41) in (let dtb_u_u54 = ((B_dData_dList.v_append dtb_u_u44) dtb_u_u52) in dtb_u_u54)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u57 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u58 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u57))))
  | _ -> failwith "DT: impossible branch"
))
# 69 "Vuna/Compiler/Driver/Compile.vuna"
and v_concatMapEff_u_udirect = (fun mc0 mc1 _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u35, dtb_u_u36) -> (let dtb_u_u42 = Obj.obj ((mc0 dtb_u_u35)) in (let dtb_u_u44 = (dtb_u_u42 _u_ueffTok) in (let dtb_u_u52 = (((v_concatMapEff_u_udirect mc0) dtb_u_u36) _u_ueffTok) in (let dtb_u_u54 = ((B_dData_dList.v_append dtb_u_u44) dtb_u_u52) in dtb_u_u54))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u57 = B_dData_dList.C_List_Nil in dtb_u_u57)
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_mapMaybeEff = (fun dtb_u_u62 dtb_u_u63 -> (match dtb_u_u63 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u64, dtb_u_u65) -> (Obj.repr ((fun (dtb_u_u70 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u71 = Obj.obj ((dtb_u_u62 dtb_u_u64)) in (let dtb_u_u73 = (dtb_u_u71 dtb_u_u70) in (let dtb_u_u81 = (((v_mapMaybeEff_u_udirect dtb_u_u62) dtb_u_u65) dtb_u_u70) in (let dtb_u_u83 = (match dtb_u_u73 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u85) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u85, dtb_u_u81))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u81
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u83)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u87 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u88 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u87))))
  | _ -> failwith "DT: impossible branch"
))
# 77 "Vuna/Compiler/Driver/Compile.vuna"
and v_mapMaybeEff_u_udirect = (fun mc0 mc1 _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u64, dtb_u_u65) -> (let dtb_u_u71 = Obj.obj ((mc0 dtb_u_u64)) in (let dtb_u_u73 = (dtb_u_u71 _u_ueffTok) in (let dtb_u_u81 = (((v_mapMaybeEff_u_udirect mc0) dtb_u_u65) _u_ueffTok) in (let dtb_u_u83 = (match dtb_u_u73 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u85) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u85, dtb_u_u81))
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u81
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u83))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u87 = B_dData_dList.C_List_Nil in dtb_u_u87)
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u89 : string) (dtb_u_u90 : string) (dtb_u_u94 : int) (dtb_u_u95 : string) -> (if (dtb_u_u94 <= 0) then (let dtb_u_u97 = 0 in (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u97)))) else (if (if (if (dtb_u_u95 = "") then true else (dtb_u_u95 = ".")) then true else (dtb_u_u95 = "/")) then (let dtb_u_u100 = 0 in (Obj.repr ((fun (dtb_u_u101 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u100)))) else (Obj.repr ((fun (dtb_u_u106 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u109 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u89) dtb_u_u95) dtb_u_u106) in (if dtb_u_u109 then (let dtb_u_u111 = 0 in dtb_u_u111) else (let dtb_u_u120 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u89) dtb_u_u90) (dtb_u_u94 - 1)) (Base_dSource.v_parentOfPath dtb_u_u95)) dtb_u_u106) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u89) dtb_u_u95)) dtb_u_u106))))))))))
# 153 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u97 = 0 in dtb_u_u97) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u100 = 0 in dtb_u_u100) else (let dtb_u_u109 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u109 then (let dtb_u_u111 = 0 in dtb_u_u111) else (let dtb_u_u120 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__23)
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u143) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u143)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u144 : string) (dtb_u_u147 : string) (dtb_u_u148 : string) -> (Obj.repr ((fun (dtb_u_u153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u156 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u144) dtb_u_u147) dtb_u_u153) in (if dtb_u_u156 then (let dtb_u_u164 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u144) dtb_u_u147) dtb_u_u153) in (if (dtb_u_u164 = dtb_u_u148) then (let dtb_u_u166 = 0 in dtb_u_u166) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u144) dtb_u_u147) dtb_u_u148)) dtb_u_u153))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u144) dtb_u_u147) dtb_u_u148)) dtb_u_u153)))))))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u156 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u156 then (let dtb_u_u164 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u164 = content) then (let dtb_u_u166 = 0 in dtb_u_u166) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 326 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u168 : string) (dtb_u_u169 : string) (dtb_u_u173 : string) (dtb_u_u174 : string) -> (let dtb_u_u175 = (dtb_u_u173 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u183 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u168) dtb_u_u175) dtb_u_u180) in (let dtb_u_u189 = Obj.obj ((if dtb_u_u183 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u168) dtb_u_u175) else (let dtb_u_u192 = false in (Obj.repr ((fun (dtb_u_u193 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u192)))))) in (let dtb_u_u194 = (dtb_u_u189 dtb_u_u180) in (if (if dtb_u_u183 then dtb_u_u194 else false) then (let dtb_u_u202 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u168) dtb_u_u175) dtb_u_u180) in (let dtb_u_u203 = ((B_dData_dList.v_filter (fun (dtb_u_u233 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u233))) dtb_u_u202) in (let dtb_u_u211 = ((((v_ensureDirPath_u_udirect dtb_u_u168) dtb_u_u169) (dtb_u_u174 ^ "/ffi")) dtb_u_u180) in (let dtb_u_u228 = (((v_mapEff_u_udirect (fun (dtb_u_u219 : string) -> (Obj.repr ((fun (dtb_u_u224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u227 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u168) (String.concat "" [dtb_u_u175; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u219))])) dtb_u_u224) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u168) (String.concat "" [dtb_u_u174; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u219))])) dtb_u_u227)) dtb_u_u224))))))) dtb_u_u203) dtb_u_u180) in (let dtb_u_u230 = ((B_dData_dList.v_map (fun (dtb_u_u232 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u232))))) dtb_u_u203) in dtb_u_u230))))) else (let dtb_u_u235 = B_dData_dList.C_List_Nil in dtb_u_u235))))))))))

# 326 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u175 = (ctxDir ^ "/ffi") in (let dtb_u_u183 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u175) _u_ueffTok) in (let dtb_u_u189 = Obj.obj ((if dtb_u_u183 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u175) else (let dtb_u_u192 = false in (Obj.repr ((fun (dtb_u_u193 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u192)))))) in (let dtb_u_u194 = (dtb_u_u189 _u_ueffTok) in (if (if dtb_u_u183 then dtb_u_u194 else false) then (let dtb_u_u202 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u175) _u_ueffTok) in (let dtb_u_u203 = ((B_dData_dList.v_filter (fun (dtb_u_u233 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u233))) dtb_u_u202) in (let dtb_u_u211 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u228 = (((v_mapEff_u_udirect (fun (dtb_u_u219 : string) -> (Obj.repr ((fun (dtb_u_u224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u227 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u175; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u219))])) dtb_u_u224) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u219))])) dtb_u_u227)) dtb_u_u224))))))) dtb_u_u203) _u_ueffTok) in (let dtb_u_u230 = ((B_dData_dList.v_map (fun (dtb_u_u232 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u232))))) dtb_u_u203) in dtb_u_u230))))) else (let dtb_u_u235 = B_dData_dList.C_List_Nil in dtb_u_u235)))))))

# 376 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaSchema = 2

# 379 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaFileName = "build-meta.json"

# 383 "Vuna/Compiler/Driver/Compile.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 389 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv))

# 389 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv)) _u_ueffTok))

# 394 "Vuna/Compiler/Driver/Compile.vuna"
let v_cacheBase = (fun (nFs : string) (nEnv : string) (nProcess : string) -> (((Base_dStore.v_storeRootReadyEff nFs) nEnv) nProcess))

# 394 "Vuna/Compiler/Driver/Compile.vuna"
let v_cacheBase_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) _u_ueffTok -> ((Obj.magic (((Base_dStore.v_storeRootReadyEff nFs) nEnv) nProcess)) _u_ueffTok))

# 399 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 399 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (dtb_u_u254 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u254))) dir)) _u_ueffTok))

# 402 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 412 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 409 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashesToDots = (fun (s : string) -> (B_dData_dList.dtp_pack ((B_dData_dList.v_map v_slashToDot) (B_dData_dList.dtp_unpack s))))

# 415 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 430 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmKey })

# 439 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_closureHashOf = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> ((v_closureHashOf dtb__41) ((mc1 * 1000003) + dtb__43))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource = (fun (dtb_u_u270 : string) (dtb_u_u273 : string) -> (Obj.repr ((fun (dtb_u_u278 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u281 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u270) dtb_u_u273) dtb_u_u278) in (let dtb_u_u283 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u281) } in dtb_u_u283))))))

# 444 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u281 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u283 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u281) } in dtb_u_u283)))

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextRoots ctx)))

# 484 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.Fingerprint"

# 510 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u287 : string) (dtb_u_u290 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u291 : int) -> (let dtb_u_u292 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u290) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u300 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u287) dtb_u_u292) dtb_u_u297) in (let dtb_u_u306 = Obj.obj ((if dtb_u_u300 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u287) dtb_u_u292) else (let dtb_u_u309 = "" in (Obj.repr ((fun (dtb_u_u310 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u309)))))) in (let dtb_u_u311 = (dtb_u_u306 dtb_u_u297) in (let dtb_u_u313 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u290); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u311)); ":"; (string_of_int dtb_u_u291)]) } in dtb_u_u313)))))))))

# 510 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u292 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u300 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u292) _u_ueffTok) in (let dtb_u_u306 = Obj.obj ((if dtb_u_u300 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u292) else (let dtb_u_u309 = "" in (Obj.repr ((fun (dtb_u_u310 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u309)))))) in (let dtb_u_u311 = (dtb_u_u306 _u_ueffTok) in (let dtb_u_u313 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u311)); ":"; (string_of_int h)]) } in dtb_u_u313))))))

# 538 "Vuna/Compiler/Driver/Compile.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dPair.t_Pair) -> (String.concat "" [(B_dData_dPair.v_firstOf p); "="; (B_dData_dPair.v_secondOf p)]))

# 535 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 541 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__50; B_dData_dPair.f_Pair_second = dtb__51 } -> (String.concat "" ["{\"name\":\""; dtb__50; "\",\"hash\":"; (string_of_int dtb__51); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__53 with
  | B_dData_dList.C_List_Nil -> dtb__52
  | _ -> (String.concat "" [dtb__52; ","; (v_joinJsonList dtb__53)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lastSegmentRev = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if (dtb__54 = 47) then (B_dData_dList.dtp_pack mc1) else ((v_lastSegmentRev dtb__55) (B_dData_dList.C_List__x58__x58_ (dtb__54, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.dtp_pack mc1)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Driver/Compile.vuna"
let v_lastSegment = (fun (path : string) -> ((v_lastSegmentRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))) B_dData_dList.C_List_Nil))

# 574 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 603 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u329 : string) (dtb_u_u332 : string) (dtb_u_u333 : string) (dtb_u_u334 : string) -> (Obj.repr ((fun (dtb_u_u339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u342 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u329) dtb_u_u332) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u333, B_dData_dList.C_List_Nil))))))) dtb_u_u339) in (let dtb_u_u344 = (if (dtb_u_u342 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u334; ": sh build.sh "; dtb_u_u333; " failed in "; dtb_u_u332; " (exit "; (string_of_int dtb_u_u342); ")"]))) in dtb_u_u344))))))

# 603 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u342 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u344 = (if (dtb_u_u342 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u342); ")"]))) in dtb_u_u344)))

# 611 "Vuna/Compiler/Driver/Compile.vuna"
let v_projectIdOf = (fun (dtb_u_u346 : string) (dtb_u_u349 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u354 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u357 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u346) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u349)) dtb_u_u354) in (let dtb_u_u359 = (Loader_dAddr.v_projectIdAddrOf dtb_u_u357) in dtb_u_u359))))))

# 611 "Vuna/Compiler/Driver/Compile.vuna"
let v_projectIdOf_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u357 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u359 = (Loader_dAddr.v_projectIdAddrOf dtb_u_u357) in dtb_u_u359)))

# 625 "Vuna/Compiler/Driver/Compile.vuna"
let v_maybeSemanticText = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> dtb__60
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSemanticText = (fun (d : Frontend_dManifest.t_Dependency) -> (String.concat "" [(d).Frontend_dManifest.f_Dependency_depAlias; "|"; (Frontend_dManifest.v_depSourceText (d).Frontend_dManifest.f_Dependency_depSource); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depHash); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depIdentity)]))

# 634 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestSemanticText = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (let man = (dtb__61).Frontend_dPackages_dPkg.f_Package_packageManifest in (let exportsText = (match (man).Frontend_dManifest.f_Manifest_manifestExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> ((B_dData_dString.v_join ",") dtb__62)
  | _ -> failwith "DT: impossible branch"
) in (let preludeText = (if (man).Frontend_dManifest.f_Manifest_manifestImplicitPrelude then "true" else "false") in ((B_dData_dString.v_join "\n") (B_dData_dList.C_List__x58__x58_ (("name:" ^ (v_maybeSemanticText (man).Frontend_dManifest.f_Manifest_manifestName)), (B_dData_dList.C_List__x58__x58_ (("exports:" ^ exportsText), (B_dData_dList.C_List__x58__x58_ (("implicit-prelude:" ^ preludeText), ((B_dData_dList.v_map v_depSemanticText) (man).Frontend_dManifest.f_Manifest_manifestDependencies)))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackagesOf = (fun (mc0 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | { Frontend_dPackages_dPkg.f_Package_packageManifest = dtb__63; Frontend_dPackages_dPkg.f_Package_packageDependencies = dtb__64; Frontend_dPackages_dPkg.f_Package_packageDir = dtb__65 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_collectDepPackages = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (if ((B_dData_dList.v_memName (Frontend_dPackages_dPkg.v_packageName dtb__66)) mc0) then ((v_collectDepPackages mc0) dtb__67) else (match ((v_collectDepPackages (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageName dtb__66), mc0))) (v_depPackagesOf dtb__66)) with
  | { B_dData_dPair.f_Pair_first = dtb__68; B_dData_dPair.f_Pair_second = dtb__69 } -> (match ((v_collectDepPackages dtb__68) dtb__67) with
  | { B_dData_dPair.f_Pair_first = dtb__70; B_dData_dPair.f_Pair_second = dtb__71 } -> { B_dData_dPair.f_Pair_first = dtb__70; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__69) (B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__71))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_allNamesIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (if ((B_dData_dList.v_memName dtb__72) mc1) then ((v_allNamesIn dtb__73) mc1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Driver/Compile.vuna"
let v_sameNameSet = (fun (a : string B_dData_dList.t_List) (b : string B_dData_dList.t_List) -> (if (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_allNamesIn a) b) else false) then ((v_allNamesIn b) a) else false))

# 680 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackageList = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (B_dData_dPair.v_secondOf ((v_collectDepPackages B_dData_dList.C_List_Nil) (dtb__74).Frontend_dPackages_dPkg.f_Package_packageDependencies))
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackageCount = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (B_dData_dList.v_length (v_depPackageList ctx)))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 706 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 726 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__75)
  | _ -> failwith "DT: impossible branch"
))

# 732 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 735 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (if ((dtb__76).Loader_dClosure.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__76)) else ((v_findClosurePkg mc0) dtb__77))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((dtb__78).Loader_dClosure.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__78)) else ((v_findClosureMod mc0) dtb__79))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Driver/Compile.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosure.f_ClosurePkg_peKey = ""; Loader_dClosure.f_ClosurePkg_peEnv = ""; Loader_dClosure.f_ClosurePkg_peImplicitPrelude = true })

# 776 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff = (fun (dtb_u_u404 : string) (dtb_u_u407 : t_ScanMode) (dtb_u_u408 : Loader_dClosure.t_ClosurePkg) (dtb_u_u409 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u410 : string) -> (Obj.repr ((fun (dtb_u_u415 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u418 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u404) dtb_u_u410) dtb_u_u415) in (let dtb_u_u419 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u409)) dtb_u_u410) in (let dtb_u_u420 = (Base_dHash.v_contentAddress dtb_u_u418) in (let dtb_u_u421 = (v_textHash dtb_u_u418) in (match dtb_u_u407 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u423 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u419; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u410; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u420; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u421; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u423)
  | C_ScanMode_ScanImports -> (let dtb_u_u432 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u404) dtb_u_u410) dtb_u_u418) dtb_u_u415) in (let dtb_u_u433 = (match dtb_u_u432 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u437) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u438) -> (let dtb_u_u439 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u438)) in (dtb_u_u439).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u435 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u408).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u419; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u410; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u420; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u421; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u433; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u435)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 776 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u418 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u419 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u420 = (Base_dHash.v_contentAddress dtb_u_u418) in (let dtb_u_u421 = (v_textHash dtb_u_u418) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u423 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u419; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u420; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u421; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u423)
  | C_ScanMode_ScanImports -> (let dtb_u_u432 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) p) dtb_u_u418) _u_ueffTok) in (let dtb_u_u433 = (match dtb_u_u432 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u437) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u438) -> (let dtb_u_u439 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u438)) in (dtb_u_u439).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u435 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u419; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u420; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u421; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u433; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u435)))
  | _ -> failwith "DT: impossible branch"
))))))

# 770 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff = (fun (dtb_u_u440 : string) (dtb_u_u443 : t_ScanMode) (dtb_u_u444 : Loader_dClosure.t_ClosurePkg) (dtb_u_u445 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u446 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u454 = (((v_collectVunaMeta_u_udirect dtb_u_u440) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u445)) dtb_u_u451) in ((Obj.magic ((v_mapEff (fun (dtb_u_u455 : string) -> (((((v_scanModEff dtb_u_u440) dtb_u_u443) dtb_u_u444) dtb_u_u445) dtb_u_u455))) dtb_u_u454)) dtb_u_u451))))))

# 770 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (acc : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u454 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in ((Obj.magic ((v_mapEff (fun (dtb_u_u455 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u455))) dtb_u_u454)) _u_ueffTok)))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff = (fun (dtb_u_u456 : string) (dtb_u_u459 : t_ScanMode) (dtb_u_u460 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u461 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u466 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u474 = (((v_mapEff_u_udirect (fun (dtb_u_u469 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u459 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u456) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u469)) dtb_u_u469) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u469)) dtb_u_u461) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u471 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u472 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u471)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u473) -> (Obj.magic (((((v_scanRootEff dtb_u_u456) C_ScanMode_ScanImports) dtb_u_u473) dtb_u_u469) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u460) dtb_u_u466) in (let dtb_u_u476 = ((B_dData_dList.v_concatMap (fun (dtb_u_u478 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u478))) dtb_u_u474) in dtb_u_u476))))))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u474 = (((v_mapEff_u_udirect (fun (dtb_u_u469 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u469)) dtb_u_u469) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u469)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u471 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u472 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u471)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u473) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u473) dtb_u_u469) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in (let dtb_u_u476 = ((B_dData_dList.v_concatMap (fun (dtb_u_u478 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u478))) dtb_u_u474) in dtb_u_u476)))

# 423 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources = (fun (dtb_u_u479 : string) (dtb_u_u482 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u487 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u490 = (((((v_scanRootsEff_u_udirect dtb_u_u479) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u482, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u487) in (let dtb_u_u491 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u490) in (let dtb_u_u493 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u495 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u496 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u495))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u496))))) dtb_u_u491) in dtb_u_u493)))))))

# 423 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u490 = (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u491 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u490) in (let dtb_u_u493 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u495 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u496 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u495))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u496))))) dtb_u_u491) in dtb_u_u493))))

# 433 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash = (fun (dtb_u_u497 : string) (dtb_u_u500 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u505 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u508 = (((v_rootSources_u_udirect dtb_u_u497) dtb_u_u500) dtb_u_u505) in (let dtb_u_u510 = ((v_closureHashOf dtb_u_u508) 0) in dtb_u_u510))))))

# 433 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u508 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u510 = ((v_closureHashOf dtb_u_u508) 0) in dtb_u_u510)))

# 454 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources = (fun (dtb_u_u512 : string) (dtb_u_u515 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u516 : string) -> (Obj.repr ((fun (dtb_u_u521 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u524 = (((v_concatMapEff_u_udirect (v_rootSources dtb_u_u512)) (v_ownRootsOf dtb_u_u515)) dtb_u_u521) in (let dtb_u_u532 = (((v_entrySource_u_udirect dtb_u_u512) dtb_u_u516) dtb_u_u521) in (let dtb_u_u534 = ((B_dData_dList.v_append dtb_u_u524) (B_dData_dList.C_List__x58__x58_ (dtb_u_u532, B_dData_dList.C_List_Nil))) in dtb_u_u534)))))))

# 454 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u524 = (((v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u532 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u534 = ((B_dData_dList.v_append dtb_u_u524) (B_dData_dList.C_List__x58__x58_ (dtb_u_u532, B_dData_dList.C_List_Nil))) in dtb_u_u534))))

# 462 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes = (fun (dtb_u_u536 : string) (dtb_u_u539 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u539) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u541 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u542 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u541))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u543, dtb_u_u544) -> (Obj.repr ((fun (dtb_u_u549 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u564 = (((v_mapEff_u_udirect (fun (dtb_u_u552 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = (((v_rootHash_u_udirect dtb_u_u536) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u552); B_dData_dPair.f_Pair_second = dtb_u_u560 } in dtb_u_u562))))))) dtb_u_u544) dtb_u_u549) in (let dtb_u_u566 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u568 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u569 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u568))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u569))))) dtb_u_u564) in dtb_u_u566)))))
  | _ -> failwith "DT: impossible branch"
))

# 462 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u541 = B_dData_dList.C_List_Nil in dtb_u_u541)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u543, dtb_u_u544) -> (let dtb_u_u564 = (((v_mapEff_u_udirect (fun (dtb_u_u552 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = (((v_rootHash_u_udirect nFs) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u552); B_dData_dPair.f_Pair_second = dtb_u_u560 } in dtb_u_u562))))))) dtb_u_u544) _u_ueffTok) in (let dtb_u_u566 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u568 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u569 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u568))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u569))))) dtb_u_u564) in dtb_u_u566))
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u570 : string) (dtb_u_u571 : string) (dtb_u_u572 : string) (dtb_u_u577 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u582 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u585 = (((v_rootHash_u_udirect dtb_u_u570) dtb_u_u577) dtb_u_u582) in (let dtb_u_u586 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u577); " verdict=manifest src="; (string_of_int dtb_u_u585)])) else 0) in ((Obj.magic (((v_manifestIdentityOf dtb_u_u570) dtb_u_u577) dtb_u_u585)) dtb_u_u582)))))))

# 521 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u585 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u586 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u585)])) else 0) in ((Obj.magic (((v_manifestIdentityOf nFs) root) dtb_u_u585)) _u_ueffTok))))

# 529 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u587 : string) (dtb_u_u588 : string) (dtb_u_u589 : string) (dtb_u_u594 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u594) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u596 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u597 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u596))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u598, dtb_u_u599) -> ((v_mapEff (((v_depRootIdentityEff dtb_u_u587) dtb_u_u588) dtb_u_u589)) dtb_u_u599)
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u596 = B_dData_dList.C_List_Nil in dtb_u_u596)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u598, dtb_u_u599) -> ((Obj.magic ((v_mapEff (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u599)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 488 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff = (fun (dtb_u_u600 : string) (dtb_u_u601 : string) (dtb_u_u602 : string) (dtb_u_u607 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = (((v_concatMapEff_u_udirect (v_rootSources dtb_u_u600)) (v_ownRootsOf dtb_u_u607)) dtb_u_u612) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u615)) then (let dtb_u_u623 = (((((v_depIdentitiesEff_u_udirect dtb_u_u600) dtb_u_u601) dtb_u_u602) dtb_u_u607) dtb_u_u612) in (let dtb_u_u625 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u615) (v_depIdentitiesHash dtb_u_u623)) in dtb_u_u625)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff dtb_u_u600) dtb_u_u601)) dtb_u_u612)))))))

# 488 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u615 = (((v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u615)) then (let dtb_u_u623 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u625 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u615) (v_depIdentitiesHash dtb_u_u623)) in dtb_u_u625)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))))

# 298 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u627 : string) (dtb_u_u628 : string) (dtb_u_u629 : string) (dtb_u_u634 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u635 : string) (dtb_u_u636 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u644 = ((((v_ensureDirPath_u_udirect dtb_u_u627) dtb_u_u629) dtb_u_u635) dtb_u_u641) in (let dtb_u_u652 = (((((v_buildIdForEff_u_udirect dtb_u_u627) dtb_u_u628) dtb_u_u629) dtb_u_u634) dtb_u_u641) in (let dtb_u_u660 = ((((v_writeFileIfChanged_u_udirect dtb_u_u627) (String.concat "" [dtb_u_u635; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u652 ^ "\n")) dtb_u_u641) in (let dtb_u_u661 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u669 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u627) dtb_u_u635) dtb_u_u636) dtb_u_u641) in (match dtb_u_u669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u670) -> (let dtb_u_u672 = (Base_dDiag.C_Check_ErrC (dtb_u_u670)) in dtb_u_u672)
  | Base_dDiag.C_Check_OkC (dtb_u_u674) -> (let dtb_u_u675 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u676 = (Driver_dSplit.v_splitGraph dtb_u_u636) in (let dtb_u_u677 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u685 = (((((v_copyFfiFiles_u_udirect dtb_u_u627) dtb_u_u629) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u634)) dtb_u_u635) dtb_u_u641) in (let dtb_u_u693 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u627) (dtb_u_u635 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u676) dtb_u_u685)) dtb_u_u641) in (let dtb_u_u694 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u696 = (Base_dDiag.C_Check_OkC (dtb_u_u674)) in dtb_u_u696)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 298 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u644 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u652 = (((((v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u660 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u652 ^ "\n")) _u_ueffTok) in (let dtb_u_u661 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u669 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u670) -> (let dtb_u_u672 = (Base_dDiag.C_Check_ErrC (dtb_u_u670)) in dtb_u_u672)
  | Base_dDiag.C_Check_OkC (dtb_u_u674) -> (let dtb_u_u675 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u676 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u677 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u685 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u693 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u676) dtb_u_u685)) _u_ueffTok) in (let dtb_u_u694 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u696 = (Base_dDiag.C_Check_OkC (dtb_u_u674)) in dtb_u_u696)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText = (fun (dtb_u_u698 : string) (dtb_u_u699 : string) (dtb_u_u703 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u704 : string) (dtb_u_u705 : bool) -> (Obj.repr ((fun (dtb_u_u710 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u713 = ((((v_contextSources_u_udirect dtb_u_u698) dtb_u_u703) dtb_u_u704) dtb_u_u710) in (let dtb_u_u721 = (((v_dependencyHashes_u_udirect dtb_u_u698) dtb_u_u703) dtb_u_u710) in (let dtb_u_u729 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect dtb_u_u698) dtb_u_u699) dtb_u_u710) in (let dtb_u_u730 = (v_textHash (v_manifestSemanticText (dtb_u_u703).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u731 = (v_lastSegment dtb_u_u704) in (let dtb_u_u732 = (if dtb_u_u705 then "true" else "false") in (let dtb_u_u734 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u729; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u703); "\",\"entry\":\""; dtb_u_u731; "\",\"linked\":"; dtb_u_u732; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u713) 0)); ",\"manifest\":"; (string_of_int dtb_u_u730); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u713)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u721)); "]}\n"]) in dtb_u_u734)))))))))))

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u713 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u721 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u729 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u730 = (v_textHash (v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u731 = (v_lastSegment entry) in (let dtb_u_u732 = (if linked then "true" else "false") in (let dtb_u_u734 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u729; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u731; "\",\"linked\":"; dtb_u_u732; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u713) 0)); ",\"manifest\":"; (string_of_int dtb_u_u730); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u713)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u721)); "]}\n"]) in dtb_u_u734))))))))

# 577 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta = (fun (dtb_u_u736 : string) (dtb_u_u737 : string) (dtb_u_u741 : string) (dtb_u_u742 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u743 : string) (dtb_u_u744 : bool) -> (Obj.repr ((fun (dtb_u_u749 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u752 = ((((((v_buildMetaText_u_udirect dtb_u_u736) dtb_u_u737) dtb_u_u742) dtb_u_u743) dtb_u_u744) dtb_u_u749) in (let dtb_u_u760 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u736) (v_metaPathOf dtb_u_u741)) dtb_u_u752) dtb_u_u749) in (let dtb_u_u762 = dtb_u_u760 in dtb_u_u762)))))))

# 577 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u752 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u760 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u752) _u_ueffTok) in (let dtb_u_u762 = dtb_u_u760 in dtb_u_u762))))

# 585 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate = (fun (dtb_u_u764 : string) (dtb_u_u765 : string) (dtb_u_u769 : string) (dtb_u_u770 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u771 : string) (dtb_u_u772 : string) -> (let dtb_u_u773 = (v_metaPathOf dtb_u_u769) in (Obj.repr ((fun (dtb_u_u778 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u781 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u764) dtb_u_u773) dtb_u_u778) in (let dtb_u_u787 = Obj.obj ((if dtb_u_u781 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u764) dtb_u_u772) else (let dtb_u_u790 = false in (Obj.repr ((fun (dtb_u_u791 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u790)))))) in (let dtb_u_u792 = (dtb_u_u787 dtb_u_u778) in (if (if dtb_u_u781 then dtb_u_u792 else false) then (let dtb_u_u800 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u764) dtb_u_u773) dtb_u_u778) in (let dtb_u_u808 = ((((((v_buildMetaText_u_udirect dtb_u_u764) dtb_u_u765) dtb_u_u770) dtb_u_u771) true) dtb_u_u778) in (let dtb_u_u810 = (dtb_u_u800 = dtb_u_u808) in dtb_u_u810))) else (let dtb_u_u813 = false in dtb_u_u813))))))))))

# 585 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u773 = (v_metaPathOf outDir) in (let dtb_u_u781 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u773) _u_ueffTok) in (let dtb_u_u787 = Obj.obj ((if dtb_u_u781 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u790 = false in (Obj.repr ((fun (dtb_u_u791 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u790)))))) in (let dtb_u_u792 = (dtb_u_u787 _u_ueffTok) in (if (if dtb_u_u781 then dtb_u_u792 else false) then (let dtb_u_u800 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u773) _u_ueffTok) in (let dtb_u_u808 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u810 = (dtb_u_u800 = dtb_u_u808) in dtb_u_u810))) else (let dtb_u_u813 = false in dtb_u_u813)))))))

# 800 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs))

# 800 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs)) _u_ueffTok))

# 808 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> dtb__145
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 829 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 832 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 835 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 847 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> dtb__146
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 857 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 854 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 861 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 866 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 886 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u839 : string) (dtb_u_u840 : string) (dtb_u_u841 : string) (dtb_u_u842 : string) (dtb_u_u848 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u849 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u857 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u854) in (let dtb_u_u865 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u840) dtb_u_u854) in (let dtb_u_u873 = ((((v_closureModsEff_u_udirect dtb_u_u839) dtb_u_u848) dtb_u_u849) dtb_u_u854) in (let dtb_u_u881 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u840) dtb_u_u854) in (let dtb_u_u882 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u873)) in (let dtb_u_u883 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u849)) in (let dtb_u_u884 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u883) dtb_u_u882)) dtb_u_u873) in (let dtb_u_u885 = (v_srcTblOf dtb_u_u884) in (let dtb_u_u886 = ((B_dData_dList.v_map (v_withAddr dtb_u_u885)) dtb_u_u884) in (let dtb_u_u892 = Obj.obj ((let dtb_u_u895 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u884)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u881 - dtb_u_u865) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u896 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u895))))) in (let dtb_u_u897 = (dtb_u_u892 dtb_u_u854) in (let dtb_u_u905 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u854) in (let dtb_u_u906 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u886) in (let dtb_u_u907 = (Driver_dGraph.v_graphStats dtb_u_u906) in (let dtb_u_u908 = (match (Driver_dGraph.v_graphLayers dtb_u_u906) with
  | Base_dDiag.C_Check_OkC (dtb_u_u913) -> (string_of_int (B_dData_dList.v_length dtb_u_u913))
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u909 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u908])) else 0) in (let dtb_u_u911 = dtb_u_u886 in dtb_u_u911)))))))))))))))))))))

# 886 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u857 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u865 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u873 = ((((v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u881 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u882 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u873)) in (let dtb_u_u883 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u884 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u883) dtb_u_u882)) dtb_u_u873) in (let dtb_u_u885 = (v_srcTblOf dtb_u_u884) in (let dtb_u_u886 = ((B_dData_dList.v_map (v_withAddr dtb_u_u885)) dtb_u_u884) in (let dtb_u_u892 = Obj.obj ((let dtb_u_u895 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u884)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u881 - dtb_u_u865) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u896 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u895))))) in (let dtb_u_u897 = (dtb_u_u892 _u_ueffTok) in (let dtb_u_u905 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u906 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u886) in (let dtb_u_u907 = (Driver_dGraph.v_graphStats dtb_u_u906) in (let dtb_u_u908 = (match (Driver_dGraph.v_graphLayers dtb_u_u906) with
  | Base_dDiag.C_Check_OkC (dtb_u_u913) -> (string_of_int (B_dData_dList.v_length dtb_u_u913))
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u909 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u907).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u908])) else 0) in (let dtb_u_u911 = dtb_u_u886 in dtb_u_u911))))))))))))))))))

# 977 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootOfName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__161) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__161)) else ((v_rootOfName mc0) dtb__162))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 982 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__163))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 982 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u924) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u924))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u925 : string) (dtb_u_u928 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u929 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u934 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u937 = ((((v_moduleStateDirEff_u_udirect dtb_u_u925) dtb_u_u928) dtb_u_u929) dtb_u_u934) in (let dtb_u_u939 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u937) in dtb_u_u939))))))

# 989 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u937 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u939 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u937) in dtb_u_u939)))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u941 : string) (dtb_u_u942 : string) (dtb_u_u946 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u951 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u954 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u941) dtb_u_u942) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u946)) dtb_u_u951) in (let dtb_u_u955 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u954) in (let dtb_u_u963 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u941) dtb_u_u955) dtb_u_u951) in (let dtb_u_u965 = dtb_u_u955 in dtb_u_u965))))))))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u954 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u955 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u954) in (let dtb_u_u963 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u955) _u_ueffTok) in (let dtb_u_u965 = dtb_u_u955 in dtb_u_u965)))))

# 1007 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u967 : string) (dtb_u_u970 : string) (dtb_u_u971 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u976 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u979 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u967) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u970; "/"; dtb_u_u971])) dtb_u_u976) in (let dtb_u_u981 = (match dtb_u_u979 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u983) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u983)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u981)))))))

# 1007 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u976 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u979 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u976) in (let dtb_u_u981 = (match dtb_u_u979 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u983) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u983)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u981))))))) _u_ueffTok))

# 1019 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u984 : string) (dtb_u_u985 : string) (dtb_u_u989 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u990 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u995 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u998 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u985) dtb_u_u989) dtb_u_u990) dtb_u_u995) in ((Obj.magic (((v_readIfaceInEff dtb_u_u984) dtb_u_u998) (dtb_u_u990).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u995))))))

# 1019 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u998 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((v_readIfaceInEff nFs) dtb_u_u998) (m).Loader_dClosure.f_ClosureMod_cmAddr)) _u_ueffTok)))

# 1041 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u999 : string) (dtb_u_u1000 : string) (dtb_u_u1004 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1005 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1005 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (Obj.repr ((fun (dtb_u_u1012 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1015 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u999) dtb_u_u1000) dtb_u_u1004) dtb_u_u1006) dtb_u_u1012) in (let dtb_u_u1023 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u999) dtb_u_u1000) dtb_u_u1004) dtb_u_u1007) dtb_u_u1012) in (let dtb_u_u1025 = (match dtb_u_u1015 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u1023
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1027) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u1027, dtb_u_u1023))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1029 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1030 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1029))))
  | _ -> failwith "DT: impossible branch"
))
# 1041 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (let dtb_u_u1015 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1006) _u_ueffTok) in (let dtb_u_u1023 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u1007) _u_ueffTok) in (let dtb_u_u1025 = (match dtb_u_u1015 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u1023
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1027) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u1027, dtb_u_u1023))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1029 = B_dData_dList.C_List_Nil in dtb_u_u1029)
  | _ -> failwith "DT: impossible branch"
))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1056 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 1059 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1038 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1039 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1044 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1047 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1033) dtb_u_u1034) dtb_u_u1038) dtb_u_u1039) dtb_u_u1044) in (let dtb_u_u1049 = { B_dData_dPair.f_Pair_first = (dtb_u_u1039).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u1047 } in dtb_u_u1049))))))

# 1059 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1047 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1049 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u1047 } in dtb_u_u1049)))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__184; B_dData_dPair.f_Pair_second = dtb__185 } -> (match dtb__185 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1065 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> ((v_countIfaceHit dtb__187) + (v_countIfaceHits dtb__188))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1080 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | { B_dData_dPair.f_Pair_first = dtb__191; B_dData_dPair.f_Pair_second = dtb__192 } -> (if (dtb__191 = mc0) then dtb__192 else ((v_lookupPlanned mc0) dtb__190))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match ((v_lookupPlanned (dtb__193).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (B_dData_dList.C_List__x58__x58_ (dtb__195, ((v_collectPlanned dtb__194) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__194) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1074 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1075 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u1075) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1076) -> ((((v_readIfaceListPartialSeq dtb_u_u1069) dtb_u_u1070) dtb_u_u1074) dtb_u_u1075)
  | Base_dDiag.C_Check_OkC (dtb_u_u1077) -> (let dtb_u_u1078 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u1077) in (Obj.repr ((fun (dtb_u_u1083 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1087 = (((v_mapEff_u_udirect (fun (dtb_u_u1086 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u1069) dtb_u_u1070) dtb_u_u1074) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u1086))))) dtb_u_u1078) dtb_u_u1083) in (let dtb_u_u1093 = Obj.obj ((let dtb_u_u1096 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u1075)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u1087)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u1087) - (v_countIfaceHits dtb_u_u1087)))])) else 0) in (Obj.repr ((fun (dtb_u_u1097 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1096))))) in (let dtb_u_u1098 = (dtb_u_u1093 dtb_u_u1083) in (let dtb_u_u1100 = ((v_collectPlanned dtb_u_u1075) dtb_u_u1087) in dtb_u_u1100))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1076) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1077) -> (let dtb_u_u1078 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u1077) in (let dtb_u_u1087 = (((v_mapEff_u_udirect (fun (dtb_u_u1086 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u1086))))) dtb_u_u1078) _u_ueffTok) in (let dtb_u_u1093 = Obj.obj ((let dtb_u_u1096 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u1087)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u1087) - (v_countIfaceHits dtb_u_u1087)))])) else 0) in (Obj.repr ((fun (dtb_u_u1097 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1096))))) in (let dtb_u_u1098 = (dtb_u_u1093 _u_ueffTok) in (let dtb_u_u1100 = ((v_collectPlanned mods) dtb_u_u1087) in dtb_u_u1100)))))
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u1102 : string) (dtb_u_u1103 : string) (dtb_u_u1107 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1108 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1108 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1109, dtb_u_u1110) -> (Obj.repr ((fun (dtb_u_u1115 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1118 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1102) dtb_u_u1103) dtb_u_u1107) dtb_u_u1109) dtb_u_u1115) in (match dtb_u_u1118 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1119 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u1120 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u1128 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u1115) in (let dtb_u_u1130 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1130))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1132) -> (let dtb_u_u1140 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u1115) in (let dtb_u_u1148 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1102) dtb_u_u1103) dtb_u_u1107) dtb_u_u1110) dtb_u_u1115) in (let dtb_u_u1150 = (match dtb_u_u1148 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1152) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1132, dtb_u_u1152))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1150)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1154 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1155 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1154))))
  | _ -> failwith "DT: impossible branch"
))
# 1084 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1109, dtb_u_u1110) -> (let dtb_u_u1118 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1109) _u_ueffTok) in (match dtb_u_u1118 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1119 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u1120 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u1109).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u1128 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1130 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1130))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1132) -> (let dtb_u_u1140 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1148 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u1110) _u_ueffTok) in (let dtb_u_u1150 = (match dtb_u_u1148 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1152) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1132, dtb_u_u1152))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1150)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1154 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u1154)
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 1111 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 1141 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1144 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 1152 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosureMods = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closureOrderLess) mods))

# 1155 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 1158 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 1161 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 1164 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (if ((B_dData_dList.v_memName (dtb__214).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__215) mc1) else ((v_distinctPkgs dtb__215) (B_dData_dList.C_List__x58__x58_ ((dtb__214).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1170 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u1175 : string) (dtb_u_u1176 : string) (dtb_u_u1180 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1181 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1181 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1182, dtb_u_u1183) -> (Obj.repr ((fun (dtb_u_u1188 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1191 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1175) dtb_u_u1176) dtb_u_u1180) dtb_u_u1182) dtb_u_u1188) in (let dtb_u_u1199 = (((((v_probePairs_u_udirect dtb_u_u1175) dtb_u_u1176) dtb_u_u1180) dtb_u_u1183) dtb_u_u1188) in (match dtb_u_u1191 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1207 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u1188) in (let dtb_u_u1209 = dtb_u_u1199 in dtb_u_u1209))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1211) -> (let dtb_u_u1219 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u1188) in (let dtb_u_u1221 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1182; B_dData_dPair.f_Pair_second = dtb_u_u1211 }, dtb_u_u1199)) in dtb_u_u1221))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1224 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1225 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1224))))
  | _ -> failwith "DT: impossible branch"
))
# 1170 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1182, dtb_u_u1183) -> (let dtb_u_u1191 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1182) _u_ueffTok) in (let dtb_u_u1199 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u1183) _u_ueffTok) in (match dtb_u_u1191 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1207 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1209 = dtb_u_u1199 in dtb_u_u1209))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1211) -> (let dtb_u_u1219 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1221 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1182; B_dData_dPair.f_Pair_second = dtb_u_u1211 }, dtb_u_u1199)) in dtb_u_u1221))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1224 = B_dData_dList.C_List_Nil in dtb_u_u1224)
  | _ -> failwith "DT: impossible branch"
))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__227) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__227)) else ((v_findDepPackage mc0) dtb__228))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1253 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (if ((B_dData_dList.v_memName dtb__229) dtb__230) then true else (v_duplicateNamesOf dtb__230))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1250 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 1267 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__231) = mc0) then (dtb__231).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__232))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1283 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__233; Frontend_dAst.f_Import_importIsQualified = dtb__234; Frontend_dAst.f_Import_importAlias = dtb__235; Frontend_dAst.f_Import_importRef = dtb__236 } -> dtb__233
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u1244 : string) (dtb_u_u1247 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1248 : string) (dtb_u_u1249 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1254 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1257 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u1244) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1247)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247)) dtb_u_u1248) dtb_u_u1249) dtb_u_u1254) in (let dtb_u_u1259 = (match dtb_u_u1257 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u1249)
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u1249) dtb_u_u1262))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1259))))))

# 1301 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1257 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u1259 = (match dtb_u_u1257 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u1262))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1259)))

# 1286 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1265 : string) (dtb_u_u1270 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1271 : string) (dtb_u_u1272 : string) -> (Obj.repr ((fun (dtb_u_u1277 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1280 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u1263) dtb_u_u1271) dtb_u_u1272) dtb_u_u1277) in (match dtb_u_u1280 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1281) -> (let dtb_u_u1283 = B_dData_dList.C_List_Nil in dtb_u_u1283)
  | Base_dDiag.C_Check_OkC (dtb_u_u1285) -> (let dtb_u_u1286 = (B_dData_dPair.v_firstOf dtb_u_u1285) in (let dtb_u_u1287 = (dtb_u_u1286).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1288 = (dtb_u_u1286).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1289 = dtb_u_u1287 in (match dtb_u_u1289 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1263) dtb_u_u1270) "") dtb_u_u1288)) dtb_u_u1277)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1290) -> (match dtb_u_u1290 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1291; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1292; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1293; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1294; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1295; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1296; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1297 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1263) dtb_u_u1270) dtb_u_u1291) dtb_u_u1288)) dtb_u_u1277)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1286 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1280 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u1280 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1281) -> (let dtb_u_u1283 = B_dData_dList.C_List_Nil in dtb_u_u1283)
  | Base_dDiag.C_Check_OkC (dtb_u_u1285) -> (let dtb_u_u1286 = (B_dData_dPair.v_firstOf dtb_u_u1285) in (let dtb_u_u1287 = (dtb_u_u1286).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1288 = (dtb_u_u1286).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1289 = dtb_u_u1287 in (match dtb_u_u1289 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u1288)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1290) -> (match dtb_u_u1290 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1291; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1292; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1293; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1294; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1295; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1296; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1297 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u1291) dtb_u_u1288)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1316 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u1298 : string) -> (Obj.repr ((fun (dtb_u_u1305 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1308 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1298) "VUNA_IFACE_TOOL") dtb_u_u1305) in (let dtb_u_u1310 = (dtb_u_u1308 <> "0") in dtb_u_u1310))))))

# 1316 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1308 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u1310 = (dtb_u_u1308 <> "0") in dtb_u_u1310)))

# 1327 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1330 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1324 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 1333 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 1337 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 1402 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolTextHash = Driver_dIface.v_payloadDigest

# 1405 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u1321 : string) (dtb_u_u1324 : string) -> (Obj.repr ((fun (dtb_u_u1329 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1332 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1321) dtb_u_u1324) dtb_u_u1329) in (let dtb_u_u1338 = Obj.obj ((((fun dtb_u_u1342 dtb_u_u1343 -> (Obj.repr ((fun (dtb_u_u1344 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1345 = Obj.obj (dtb_u_u1343) in (dtb_u_u1342 (dtb_u_u1345 dtb_u_u1344))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1321) dtb_u_u1324))) in (let dtb_u_u1346 = (dtb_u_u1338 dtb_u_u1329) in (let dtb_u_u1352 = Obj.obj ((((fun dtb_u_u1356 dtb_u_u1357 -> (Obj.repr ((fun (dtb_u_u1358 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1359 = Obj.obj (dtb_u_u1357) in (dtb_u_u1356 (dtb_u_u1359 dtb_u_u1358))))))) (fun (dtb_u_u1360 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1360))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1321) dtb_u_u1324))) in (let dtb_u_u1361 = (dtb_u_u1352 dtb_u_u1329) in (let dtb_u_u1363 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1324; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1332); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1346; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1361 } in dtb_u_u1363))))))))))

# 1405 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1332 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1338 = Obj.obj ((((fun dtb_u_u1342 dtb_u_u1343 -> (Obj.repr ((fun (dtb_u_u1344 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1345 = Obj.obj (dtb_u_u1343) in (dtb_u_u1342 (dtb_u_u1345 dtb_u_u1344))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u1346 = (dtb_u_u1338 _u_ueffTok) in (let dtb_u_u1352 = Obj.obj ((((fun dtb_u_u1356 dtb_u_u1357 -> (Obj.repr ((fun (dtb_u_u1358 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1359 = Obj.obj (dtb_u_u1357) in (dtb_u_u1356 (dtb_u_u1359 dtb_u_u1358))))))) (fun (dtb_u_u1360 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1360))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u1361 = (dtb_u_u1352 _u_ueffTok) in (let dtb_u_u1363 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1332); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1346; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1361 } in dtb_u_u1363)))))))

# 1413 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u1365 : string) -> (Obj.repr ((fun (dtb_u_u1372 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1375 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1365) dtb_u_u1372) in (let dtb_u_u1377 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1375 / 1000000) in dtb_u_u1377))))))

# 1413 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u1375 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1377 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1375 / 1000000) in dtb_u_u1377)))

# 1421 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1426 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u1379 : string) (dtb_u_u1382 : int) (dtb_u_u1383 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1384 = (Driver_dIface.v_siPathOf dtb_u_u1383) in (Obj.repr ((fun (dtb_u_u1389 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1392 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1379) dtb_u_u1384) dtb_u_u1389) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1392) false) then (let dtb_u_u1394 = false in dtb_u_u1394) else (let dtb_u_u1401 = Obj.obj ((((fun dtb_u_u1405 dtb_u_u1406 -> (Obj.repr ((fun (dtb_u_u1407 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1408 = Obj.obj (dtb_u_u1406) in (dtb_u_u1405 (dtb_u_u1408 dtb_u_u1407))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1379) dtb_u_u1384))) in (let dtb_u_u1409 = (dtb_u_u1401 dtb_u_u1389) in (let dtb_u_u1415 = Obj.obj ((((fun dtb_u_u1419 dtb_u_u1420 -> (Obj.repr ((fun (dtb_u_u1421 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1422 = Obj.obj (dtb_u_u1420) in (dtb_u_u1419 (dtb_u_u1422 dtb_u_u1421))))))) (fun (dtb_u_u1423 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1423))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1379) dtb_u_u1384))) in (let dtb_u_u1424 = (dtb_u_u1415 dtb_u_u1389) in (if (if (if (dtb_u_u1409 = (Driver_dIface.v_siMtimeOf dtb_u_u1383)) then (dtb_u_u1424 = (Driver_dIface.v_siSizeOf dtb_u_u1383)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1383) + v_mtimeSafetyWindowSec) <= dtb_u_u1382) else false) then (let dtb_u_u1426 = true in dtb_u_u1426) else (let dtb_u_u1435 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1379) dtb_u_u1384) dtb_u_u1389) in (let dtb_u_u1437 = ((Driver_dIface.v_payloadDigest dtb_u_u1435) = (Driver_dIface.v_siHashOf dtb_u_u1383)) in dtb_u_u1437))))))))))))))

# 1426 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1384 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1392 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1384) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1392) false) then (let dtb_u_u1394 = false in dtb_u_u1394) else (let dtb_u_u1401 = Obj.obj ((((fun dtb_u_u1405 dtb_u_u1406 -> (Obj.repr ((fun (dtb_u_u1407 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1408 = Obj.obj (dtb_u_u1406) in (dtb_u_u1405 (dtb_u_u1408 dtb_u_u1407))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1384))) in (let dtb_u_u1409 = (dtb_u_u1401 _u_ueffTok) in (let dtb_u_u1415 = Obj.obj ((((fun dtb_u_u1419 dtb_u_u1420 -> (Obj.repr ((fun (dtb_u_u1421 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1422 = Obj.obj (dtb_u_u1420) in (dtb_u_u1419 (dtb_u_u1422 dtb_u_u1421))))))) (fun (dtb_u_u1423 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1423))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1384))) in (let dtb_u_u1424 = (dtb_u_u1415 _u_ueffTok) in (if (if (if (dtb_u_u1409 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1424 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1426 = true in dtb_u_u1426) else (let dtb_u_u1435 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1384) _u_ueffTok) in (let dtb_u_u1437 = ((Driver_dIface.v_payloadDigest dtb_u_u1435) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1437)))))))))))

# 1446 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1439 : string) (dtb_u_u1442 : int) (dtb_u_u1443 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1443 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1444, dtb_u_u1445) -> (Obj.repr ((fun (dtb_u_u1450 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1453 = ((((v_sourceFresh_u_udirect dtb_u_u1439) dtb_u_u1442) dtb_u_u1444) dtb_u_u1450) in (if dtb_u_u1453 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1439) dtb_u_u1442) dtb_u_u1445)) dtb_u_u1450) else (let dtb_u_u1455 = false in dtb_u_u1455))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1458 = true in (Obj.repr ((fun (dtb_u_u1459 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1458))))
  | _ -> failwith "DT: impossible branch"
))
# 1446 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1444, dtb_u_u1445) -> (let dtb_u_u1453 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1444) _u_ueffTok) in (if dtb_u_u1453 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1445)) _u_ueffTok) else (let dtb_u_u1455 = false in dtb_u_u1455)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1458 = true in dtb_u_u1458)
  | _ -> failwith "DT: impossible branch"
))

# 1495 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1460 : string) (dtb_u_u1463 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1468 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1469 = Obj.obj ((((fun dtb_u_u1473 dtb_u_u1474 -> (Obj.repr ((fun (dtb_u_u1475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1476 = Obj.obj (dtb_u_u1474) in (dtb_u_u1473 (dtb_u_u1476 dtb_u_u1475))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1460) (dtb_u_u1463).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1477 = (dtb_u_u1469 dtb_u_u1468) in (let dtb_u_u1483 = Obj.obj ((((fun dtb_u_u1487 dtb_u_u1488 -> (Obj.repr ((fun (dtb_u_u1489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1490 = Obj.obj (dtb_u_u1488) in (dtb_u_u1487 (dtb_u_u1490 dtb_u_u1489))))))) (fun (dtb_u_u1491 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1491))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1460) (dtb_u_u1463).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1492 = (dtb_u_u1483 dtb_u_u1468) in (let dtb_u_u1494 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1463).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1463).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1477; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1492 } in dtb_u_u1494)))))))))

# 1495 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1469 = Obj.obj ((((fun dtb_u_u1473 dtb_u_u1474 -> (Obj.repr ((fun (dtb_u_u1475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1476 = Obj.obj (dtb_u_u1474) in (dtb_u_u1473 (dtb_u_u1476 dtb_u_u1475))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1477 = (dtb_u_u1469 _u_ueffTok) in (let dtb_u_u1483 = Obj.obj ((((fun dtb_u_u1487 dtb_u_u1488 -> (Obj.repr ((fun (dtb_u_u1489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1490 = Obj.obj (dtb_u_u1488) in (dtb_u_u1487 (dtb_u_u1490 dtb_u_u1489))))))) (fun (dtb_u_u1491 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1491))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1492 = (dtb_u_u1483 _u_ueffTok) in (let dtb_u_u1494 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1477; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1492 } in dtb_u_u1494))))))

# 1520 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__285)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1589 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1642 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((v_compilerFingerprint nFs) nEnv))

# 1642 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((v_compilerFingerprint nFs) nEnv)) _u_ueffTok))

# 1721 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1506 : string) -> (Obj.repr ((fun (dtb_u_u1513 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1516 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1506) "VUNA_ELAB_FULL") dtb_u_u1513) in (let dtb_u_u1518 = (dtb_u_u1516 = "1") in dtb_u_u1518))))))

# 1721 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1516 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1518 = (dtb_u_u1516 = "1") in dtb_u_u1518)))

# 1729 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1520 : string) -> (Obj.repr ((fun (dtb_u_u1527 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1530 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1520) "VUNA_IFACE_AUDIT") dtb_u_u1527) in (let dtb_u_u1532 = (dtb_u_u1530 = "1") in dtb_u_u1532))))))

# 1729 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1530 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1532 = (dtb_u_u1530 = "1") in dtb_u_u1532)))

# 1739 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__290) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__290))
  | Base_dDiag.C_Check_OkC (dtb__291) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1745 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__292) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__292))
  | Base_dDiag.C_Check_OkC (dtb__293) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__293)))
  | _ -> failwith "DT: impossible branch"
))

# 1749 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__295) B_dData_dList.C_List_Nil) then dtb__294 else (String.concat "" [dtb__294; "\n"; (v_joinLines dtb__295)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1755 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1802 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1547 : string) (dtb_u_u1548 : string) (dtb_u_u1549 : string) (dtb_u_u1554 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1555 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1560 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1563 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1547) dtb_u_u1548) dtb_u_u1554) dtb_u_u1555) dtb_u_u1560) in (let dtb_u_u1565 = { B_dData_dPair.f_Pair_first = dtb_u_u1555; B_dData_dPair.f_Pair_second = dtb_u_u1563 } in dtb_u_u1565))))))

# 1802 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1563 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1565 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1563 } in dtb_u_u1565)))

# 1828 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (match (B_dData_dPair.v_secondOf dtb__298) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__299)
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (B_dData_dList.C_List__x58__x58_ (dtb__300, (v_readIfaces dtb__299)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1846 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (if ((B_dData_dString.v_startsWith (dtb__301 ^ ".")) mc1) then true else ((v_fromDirty dtb__302) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1841 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__303, dtb__304) -> (if ((v_fromDirty mc0) (dtb__303).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__304))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1838 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1853 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1862 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1815 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1592 : string) (dtb_u_u1597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1598 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1603 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1606 = (((v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1597)) ((v_selfModsOf dtb_u_u1597) dtb_u_u1598)) dtb_u_u1603) in (let dtb_u_u1607 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1597) dtb_u_u1598)) in (let dtb_u_u1608 = (v_readIfaces dtb_u_u1606) in (let dtb_u_u1609 = ((B_dData_dList.v_filter (fun (dtb_u_u1614 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1614) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1608))))) dtb_u_u1607) in (let dtb_u_u1610 = ((v_collectClean dtb_u_u1609) dtb_u_u1608) in (let dtb_u_u1612 = (if ((B_dData_dList.v_length dtb_u_u1610) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1610))) in dtb_u_u1612))))))))))

# 1815 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1606 = (((v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1607 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1608 = (v_readIfaces dtb_u_u1606) in (let dtb_u_u1609 = ((B_dData_dList.v_filter (fun (dtb_u_u1614 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1614) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1608))))) dtb_u_u1607) in (let dtb_u_u1610 = ((v_collectClean dtb_u_u1609) dtb_u_u1608) in (let dtb_u_u1612 = (if ((B_dData_dList.v_length dtb_u_u1610) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1610))) in dtb_u_u1612)))))))

# 1902 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1902 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1940 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (if ((Driver_dIface.v_miNameOf dtb__307) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__307))) else ((v_cleanHashOf dtb__308) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1927 "Vuna/Compiler/Driver/Compile.vuna"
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

# 1576 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__315, dtb__316) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__315)) then ((((v_cleanPass mc0) dtb__316) (B_dData_dList.C_List__x58__x58_ (dtb__315, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__315, mc3))) else (let p = ((((v_cleanPass mc0) dtb__316) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__315, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1561 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__317; B_dData_dPair.f_Pair_second = dtb__318 } -> (match dtb__317 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__318)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__318) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__318)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__317) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__318)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1949 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_cacheTagEff nFs) nEnv))

# 1949 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_cacheTagEff nFs) nEnv)) _u_ueffTok))

# 936 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u1657 : string) (dtb_u_u1658 : string) (dtb_u_u1662 : string) -> (Obj.repr ((fun (dtb_u_u1667 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1668 = Obj.obj ((let dtb_u_u1671 = (dtb_u_u1662 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1672 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1671))))) in (let dtb_u_u1673 = (dtb_u_u1668 dtb_u_u1667) in (let dtb_u_u1681 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1657) dtb_u_u1673) dtb_u_u1667) in (let dtb_u_u1687 = Obj.obj ((if dtb_u_u1681 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u1657) dtb_u_u1673) else (let dtb_u_u1690 = "" in (Obj.repr ((fun (dtb_u_u1691 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1690)))))) in (let dtb_u_u1692 = (dtb_u_u1687 dtb_u_u1667) in (let dtb_u_u1700 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1657) dtb_u_u1658) dtb_u_u1667) in (let dtb_u_u1702 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1692)); "|"; dtb_u_u1700; "|"])) in dtb_u_u1702)))))))))))

# 936 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1668 = Obj.obj ((let dtb_u_u1671 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1672 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1671))))) in (let dtb_u_u1673 = (dtb_u_u1668 _u_ueffTok) in (let dtb_u_u1681 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1673) _u_ueffTok) in (let dtb_u_u1687 = Obj.obj ((if dtb_u_u1681 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u1673) else (let dtb_u_u1690 = "" in (Obj.repr ((fun (dtb_u_u1691 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1690)))))) in (let dtb_u_u1692 = (dtb_u_u1687 _u_ueffTok) in (let dtb_u_u1700 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1702 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1692)); "|"; dtb_u_u1700; "|"])) in dtb_u_u1702))))))))

# 945 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u1704 : string) (dtb_u_u1705 : string) (dtb_u_u1709 : Frontend_dPackages_dPkg.t_PackageContext) -> ((v_mapEff (fun (dtb_u_u1710 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1718 = ((((v_rootEnvHashOf_u_udirect dtb_u_u1704) dtb_u_u1705) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1710)) dtb_u_u1715) in (let dtb_u_u1720 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1710); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1710); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1710)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1718); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1710) } in dtb_u_u1720))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1709)))

# 945 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((v_mapEff (fun (dtb_u_u1710 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1718 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1710)) dtb_u_u1715) in (let dtb_u_u1720 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1710); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1710); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1710)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1718); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1710) } in dtb_u_u1720))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 962 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u1722 : string) (dtb_u_u1723 : string) (dtb_u_u1724 : string) (dtb_u_u1725 : string) (dtb_u_u1731 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1736 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1739 = ((((v_rootPkgTableEff_u_udirect dtb_u_u1722) dtb_u_u1724) dtb_u_u1731) dtb_u_u1736) in (let dtb_u_u1747 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u1722) dtb_u_u1723) dtb_u_u1724) dtb_u_u1725) dtb_u_u1731) dtb_u_u1739) dtb_u_u1736) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1722) dtb_u_u1724) dtb_u_u1731) dtb_u_u1747)) dtb_u_u1736)))))))

# 962 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1739 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1747 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1739) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1747)) _u_ueffTok))))

# 1371 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u1748 : string) (dtb_u_u1749 : string) (dtb_u_u1750 : string) (dtb_u_u1751 : string) (dtb_u_u1757 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1757).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1758) -> (let dtb_u_u1760 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1761 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1760))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u1748) dtb_u_u1749) dtb_u_u1750) dtb_u_u1751) dtb_u_u1757)
  | _ -> failwith "DT: impossible branch"
))

# 1371 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1758) -> (let dtb_u_u1760 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1760)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1776 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1762 : string) (dtb_u_u1763 : string) (dtb_u_u1764 : string) (dtb_u_u1769 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1770 = (v_textHash (v_manifestSemanticText (dtb_u_u1769).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1775 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1778 = (((((v_depIdentitiesEff_u_udirect dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1769) dtb_u_u1775) in (let dtb_u_u1786 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1762) dtb_u_u1763) dtb_u_u1775) in (let dtb_u_u1788 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1770); "|"; dtb_u_u1786; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1778))])) in dtb_u_u1788))))))))

# 1776 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1770 = (v_textHash (v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1778 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1786 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1788 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1770); "|"; dtb_u_u1786; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1778))])) in dtb_u_u1788)))))

# 709 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1790 : string) (dtb_u_u1791 : string) (dtb_u_u1792 : string) (dtb_u_u1797 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1802 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1805 = (((((v_packageEnvHash_u_udirect dtb_u_u1790) dtb_u_u1791) dtb_u_u1792) dtb_u_u1797) dtb_u_u1802) in (let dtb_u_u1806 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1797); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1797); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1797)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1805); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1797) } in (let dtb_u_u1826 = (((v_mapEff_u_udirect (fun (dtb_u_u1814 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1819 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1822 = (((((v_packageEnvHash_u_udirect dtb_u_u1790) dtb_u_u1791) dtb_u_u1792) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1814)) dtb_u_u1819) in (let dtb_u_u1824 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1814); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1814); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1814)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1822); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1814) } in dtb_u_u1824))))))) (v_depPackageList dtb_u_u1797)) dtb_u_u1802) in (let dtb_u_u1828 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1806, dtb_u_u1826)) in dtb_u_u1828))))))))

# 709 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1805 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1806 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1805); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1826 = (((v_mapEff_u_udirect (fun (dtb_u_u1814 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1819 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1822 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1814)) dtb_u_u1819) in (let dtb_u_u1824 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1814); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1814); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1814)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1822); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1814) } in dtb_u_u1824))))))) (v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1828 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1806, dtb_u_u1826)) in dtb_u_u1828)))))

# 880 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1830 : string) (dtb_u_u1831 : string) (dtb_u_u1832 : string) (dtb_u_u1833 : string) (dtb_u_u1839 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1844 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1847 = (((((v_pkgTableEff_u_udirect dtb_u_u1830) dtb_u_u1832) dtb_u_u1833) dtb_u_u1839) dtb_u_u1844) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1830) dtb_u_u1831) dtb_u_u1832) dtb_u_u1833) dtb_u_u1839) dtb_u_u1847)) dtb_u_u1844))))))

# 880 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1847 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1847)) _u_ueffTok)))

# 916 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1848 : string) (dtb_u_u1849 : string) (dtb_u_u1850 : string) (dtb_u_u1851 : string) (dtb_u_u1857 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1857).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1859 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1860 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1859))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1861) -> (((((v_ifaceModsEff dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1857)
  | _ -> failwith "DT: impossible branch"
))

# 916 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1859 = B_dData_dList.C_List_Nil in dtb_u_u1859)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1861) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 955 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1862 : string) (dtb_u_u1863 : string) (dtb_u_u1864 : string) (dtb_u_u1865 : string) (dtb_u_u1871 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1876 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1879 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1862) dtb_u_u1863) dtb_u_u1864) dtb_u_u1865) dtb_u_u1871) dtb_u_u1876) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1862) dtb_u_u1864) dtb_u_u1871) dtb_u_u1879)) dtb_u_u1876))))))

# 955 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1879 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1879)) _u_ueffTok)))

# 1340 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1883 : string) (dtb_u_u1889 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1890 : string) (dtb_u_u1891 : string) -> (Obj.repr ((fun (dtb_u_u1896 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1899 = ((v_toolEnabled_u_udirect dtb_u_u1882) dtb_u_u1896) in (if dtb_u_u1899 then (let dtb_u_u1907 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1889) dtb_u_u1896) in (let dtb_u_u1915 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1880) dtb_u_u1882) dtb_u_u1883) dtb_u_u1889) dtb_u_u1890) dtb_u_u1891) dtb_u_u1896) in (let dtb_u_u1916 = ((v_importClosureOf dtb_u_u1907) dtb_u_u1915) in (let dtb_u_u1917 = (((v_toolDepModsOf dtb_u_u1889) dtb_u_u1907) dtb_u_u1916) in (let dtb_u_u1918 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1917)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1880) dtb_u_u1882) dtb_u_u1889) dtb_u_u1917)) dtb_u_u1896)))))) else (let dtb_u_u1920 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1920)))))))

# 1340 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1899 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1899 then (let dtb_u_u1907 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1915 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1916 = ((v_importClosureOf dtb_u_u1907) dtb_u_u1915) in (let dtb_u_u1917 = (((v_toolDepModsOf ctx) dtb_u_u1907) dtb_u_u1916) in (let dtb_u_u1918 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1917)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1917)) _u_ueffTok)))))) else (let dtb_u_u1920 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1920))))

# 1358 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 1358 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1454 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1933 : string) (dtb_u_u1934 : string) (dtb_u_u1935 : string) (dtb_u_u1936 : string) (dtb_u_u1942 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1943 : t_ToolContext) (dtb_u_u1944 : string) (dtb_u_u1945 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1950 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1953 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1933) dtb_u_u1934) dtb_u_u1935) dtb_u_u1936) dtb_u_u1942) dtb_u_u1950) in (let dtb_u_u1961 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1933) dtb_u_u1942) dtb_u_u1944) dtb_u_u1945) dtb_u_u1950) in (let dtb_u_u1963 = ((v_importClosureOf dtb_u_u1953) dtb_u_u1961) in dtb_u_u1963)))))))

# 1454 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1953 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1961 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1963 = ((v_importClosureOf dtb_u_u1953) dtb_u_u1961) in dtb_u_u1963))))

# 1463 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1965 : string) (dtb_u_u1966 : string) (dtb_u_u1967 : string) (dtb_u_u1968 : string) (dtb_u_u1974 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1975 : string) (dtb_u_u1976 : string) -> (Obj.repr ((fun (dtb_u_u1981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1984 = ((v_toolEnabled_u_udirect dtb_u_u1967) dtb_u_u1981) in (if dtb_u_u1984 then (let dtb_u_u1992 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1981) in (let dtb_u_u2000 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1965) dtb_u_u1966) dtb_u_u1967) dtb_u_u1968) dtb_u_u1974) dtb_u_u1981) in (let dtb_u_u2008 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1965) dtb_u_u1967) dtb_u_u1968) dtb_u_u1974) dtb_u_u1975) dtb_u_u1976) dtb_u_u1981) in (let dtb_u_u2009 = ((v_importClosureOf dtb_u_u2000) dtb_u_u2008) in (let dtb_u_u2010 = (((v_toolDepModsOf dtb_u_u1974) dtb_u_u2000) dtb_u_u2009) in (let dtb_u_u2011 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u2010) in (let dtb_u_u2012 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1974) dtb_u_u2000)) in (let dtb_u_u2013 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2010)))) else 0) in (let dtb_u_u2021 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1965) dtb_u_u1967) dtb_u_u1974) dtb_u_u2010) dtb_u_u1981) in (match dtb_u_u2021 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2029 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1981) in (let dtb_u_u2031 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2031))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2033) -> (let dtb_u_u2041 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1981) in (let dtb_u_u2049 = (((v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1965)) dtb_u_u2010) dtb_u_u1981) in (let dtb_u_u2051 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u2033; f_ToolContext_tcDepHashes = dtb_u_u2011; f_ToolContext_tcNeeded = dtb_u_u2009; f_ToolContext_tcOwnNames = dtb_u_u2012; f_ToolContext_tcStats = dtb_u_u2049 })) in dtb_u_u2051)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u2060 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1981) in (let dtb_u_u2062 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2062))))))))

# 1463 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1984 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1984 then (let dtb_u_u1992 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u2000 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2008 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u2009 = ((v_importClosureOf dtb_u_u2000) dtb_u_u2008) in (let dtb_u_u2010 = (((v_toolDepModsOf ctx) dtb_u_u2000) dtb_u_u2009) in (let dtb_u_u2011 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u2010) in (let dtb_u_u2012 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u2000)) in (let dtb_u_u2013 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2010)))) else 0) in (let dtb_u_u2021 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u2010) _u_ueffTok) in (match dtb_u_u2021 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2029 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u2031 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2031))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2033) -> (let dtb_u_u2041 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u2049 = (((v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u2010) _u_ueffTok) in (let dtb_u_u2051 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u2033; f_ToolContext_tcDepHashes = dtb_u_u2011; f_ToolContext_tcNeeded = dtb_u_u2009; f_ToolContext_tcOwnNames = dtb_u_u2012; f_ToolContext_tcStats = dtb_u_u2049 })) in dtb_u_u2051)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u2060 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u2062 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2062)))))

# 1609 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u2064 : string) (dtb_u_u2065 : string) (dtb_u_u2066 : string) (dtb_u_u2067 : string) (dtb_u_u2073 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2074 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2073) = "") then (let dtb_u_u2076 = 0 in (Obj.repr ((fun (dtb_u_u2077 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2076)))) else (Obj.repr ((fun (dtb_u_u2082 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2085 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067) dtb_u_u2073) dtb_u_u2082) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2074)) dtb_u_u2085) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2087 = 0 in dtb_u_u2087)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2089) -> (let dtb_u_u2097 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2064) dtb_u_u2066) dtb_u_u2073) dtb_u_u2082) in (let dtb_u_u2105 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2064) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2097; "/"; (dtb_u_u2089).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2074))) dtb_u_u2082) in (let dtb_u_u2107 = 0 in dtb_u_u2107)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1609 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2076 = 0 in dtb_u_u2076) else (let dtb_u_u2085 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u2085) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2087 = 0 in dtb_u_u2087)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2089) -> (let dtb_u_u2097 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u2105 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2097; "/"; (dtb_u_u2089).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u2107 = 0 in dtb_u_u2107)))
  | _ -> failwith "DT: impossible branch"
))))

# 1594 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u2109 : string) (dtb_u_u2110 : string) (dtb_u_u2111 : string) (dtb_u_u2112 : string) (dtb_u_u2118 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2119 : t_ToolContext) (dtb_u_u2120 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2121 : Driver_dDt.t_CheckedPackage) (dtb_u_u2122 : string) (dtb_u_u2123 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u2124 = (v_ifaceLocNorm dtb_u_u2118) in (let dtb_u_u2125 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2118)) dtb_u_u2123) (dtb_u_u2119).f_ToolContext_tcDepHashes) (dtb_u_u2121).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2120) (dtb_u_u2121).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2121).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2121).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2124) dtb_u_u2122) in (match dtb_u_u2125 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2126) -> (let dtb_u_u2128 = (Base_dDiag.C_Check_ErrC (dtb_u_u2126)) in (Obj.repr ((fun (dtb_u_u2129 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2128))))
  | Base_dDiag.C_Check_OkC (dtb_u_u2130) -> (Obj.repr ((fun (dtb_u_u2135 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2138 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u2109) dtb_u_u2110) dtb_u_u2111) dtb_u_u2112) dtb_u_u2118) dtb_u_u2130) dtb_u_u2135) in (let dtb_u_u2140 = (Base_dDiag.C_Check_OkC (dtb_u_u2130)) in dtb_u_u2140)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1594 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2124 = (v_ifaceLocNorm ctx) in (let dtb_u_u2125 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2124) name) in (match dtb_u_u2125 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2126) -> (let dtb_u_u2128 = (Base_dDiag.C_Check_ErrC (dtb_u_u2126)) in dtb_u_u2128)
  | Base_dDiag.C_Check_OkC (dtb_u_u2130) -> (let dtb_u_u2138 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2130) _u_ueffTok) in (let dtb_u_u2140 = (Base_dDiag.C_Check_OkC (dtb_u_u2130)) in dtb_u_u2140))
  | _ -> failwith "DT: impossible branch"
))))

# 1765 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u2142 : string) (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2145 : string) (dtb_u_u2151 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2156 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2159 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2151) dtb_u_u2156) in (let dtb_u_u2161 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2151) dtb_u_u2159)) in dtb_u_u2161))))))

# 1765 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2159 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2161 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2159)) in dtb_u_u2161)))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u2163 : string) (dtb_u_u2164 : string) (dtb_u_u2165 : string) (dtb_u_u2166 : string) (dtb_u_u2172 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2177 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2180 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2163) dtb_u_u2164) dtb_u_u2165) dtb_u_u2166) dtb_u_u2172) dtb_u_u2177) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u2163) dtb_u_u2165) dtb_u_u2166) dtb_u_u2172) dtb_u_u2180)) dtb_u_u2177))))))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2180 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u2180)) _u_ueffTok)))

# 1874 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u2181 : string) (dtb_u_u2182 : string) (dtb_u_u2183 : string) (dtb_u_u2184 : string) (dtb_u_u2190 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2195 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2198 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2184) dtb_u_u2190) dtb_u_u2195) in (let dtb_u_u2206 = (((v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u2181) dtb_u_u2183) dtb_u_u2184) dtb_u_u2190)) ((v_selfModsOf dtb_u_u2190) dtb_u_u2198)) dtb_u_u2195) in (let dtb_u_u2207 = ((v_selfModsOf dtb_u_u2190) dtb_u_u2198) in (let dtb_u_u2208 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2207) in (let dtb_u_u2209 = (v_readIfaces dtb_u_u2206) in (let dtb_u_u2210 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2209) in (let dtb_u_u2211 = ((B_dData_dList.v_filter (fun (dtb_u_u2227 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2227) dtb_u_u2210)))) dtb_u_u2208) in (let dtb_u_u2212 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2209) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2209) in (let dtb_u_u2213 = ((B_dData_dList.v_filter (fun (dtb_u_u2226 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2226) dtb_u_u2211)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2226) dtb_u_u2212)) else false))) dtb_u_u2208) in (let dtb_u_u2214 = ((B_dData_dList.v_filter (fun (dtb_u_u2225 : string) -> ((B_dData_dList.v_memName dtb_u_u2225) dtb_u_u2212))) dtb_u_u2208) in (let dtb_u_u2215 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2190) in (let dtb_u_u2216 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2222 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2222)); " hit"]))) dtb_u_u2213)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2223 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2223)); " stale:no-iface"]))) dtb_u_u2211)) ((B_dData_dList.v_map (fun (dtb_u_u2224 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2224)); " stale:reexport-dirty"]))) dtb_u_u2214))) in (let dtb_u_u2218 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u2220 : string) (dtb_u_u2221 : string) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (Obj.magic dtb_u_u2220)) (Obj.magic dtb_u_u2221)))) dtb_u_u2216) in dtb_u_u2218)))))))))))))))))

# 1874 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2198 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2206 = (((v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u2198)) _u_ueffTok) in (let dtb_u_u2207 = ((v_selfModsOf ctx) dtb_u_u2198) in (let dtb_u_u2208 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2207) in (let dtb_u_u2209 = (v_readIfaces dtb_u_u2206) in (let dtb_u_u2210 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2209) in (let dtb_u_u2211 = ((B_dData_dList.v_filter (fun (dtb_u_u2227 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2227) dtb_u_u2210)))) dtb_u_u2208) in (let dtb_u_u2212 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2209) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2209) in (let dtb_u_u2213 = ((B_dData_dList.v_filter (fun (dtb_u_u2226 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2226) dtb_u_u2211)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2226) dtb_u_u2212)) else false))) dtb_u_u2208) in (let dtb_u_u2214 = ((B_dData_dList.v_filter (fun (dtb_u_u2225 : string) -> ((B_dData_dList.v_memName dtb_u_u2225) dtb_u_u2212))) dtb_u_u2208) in (let dtb_u_u2215 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u2216 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2222 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2222)); " hit"]))) dtb_u_u2213)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2223 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2223)); " stale:no-iface"]))) dtb_u_u2211)) ((B_dData_dList.v_map (fun (dtb_u_u2224 : string) -> (String.concat "" ["explain "; dtb_u_u2215; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2224)); " stale:reexport-dirty"]))) dtb_u_u2214))) in (let dtb_u_u2218 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u2220 : string) (dtb_u_u2221 : string) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (Obj.magic dtb_u_u2220)) (Obj.magic dtb_u_u2221)))) dtb_u_u2216) in dtb_u_u2218))))))))))))))

# 1892 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1892 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1895 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules = (fun (dtb_u_u2238 : string) (dtb_u_u2239 : string) (dtb_u_u2240 : string) (dtb_u_u2241 : string) (dtb_u_u2247 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2252 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2255 = ((((((v_ownCleanInfo_u_udirect dtb_u_u2238) dtb_u_u2239) dtb_u_u2240) dtb_u_u2241) dtb_u_u2247) dtb_u_u2252) in (let dtb_u_u2257 = dtb_u_u2255 in dtb_u_u2257))))))

# 1895 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2255 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2257 = dtb_u_u2255 in dtb_u_u2257)))

# 1908 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u2259 : string) (dtb_u_u2260 : string) (dtb_u_u2261 : string) (dtb_u_u2262 : string) (dtb_u_u2268 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2273 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2276 = ((((((v_ownCleanModules_u_udirect dtb_u_u2259) dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2268) dtb_u_u2273) in (let dtb_u_u2278 = (match dtb_u_u2276 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2280) -> dtb_u_u2280
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2278))))))

# 1908 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2276 = ((((((v_ownCleanModules_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2278 = (match dtb_u_u2276 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2280) -> dtb_u_u2280
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2278)))

# 1626 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u2281 : string) (dtb_u_u2282 : string) (dtb_u_u2283 : string) (dtb_u_u2284 : string) (dtb_u_u2290 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2291 : Driver_dDt.t_CheckedPackage) (dtb_u_u2292 : string) (dtb_u_u2293 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u2298 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2301 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u2281) dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2290) dtb_u_u2298) in (let dtb_u_u2309 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u2281) dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2290) dtb_u_u2298) in (let dtb_u_u2310 = (v_ifaceLocNorm dtb_u_u2290) in (let dtb_u_u2311 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2290)) dtb_u_u2293) dtb_u_u2309) (dtb_u_u2291).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2301) (dtb_u_u2291).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2291).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2291).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2310) dtb_u_u2292) in (match dtb_u_u2311 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2312) -> (let dtb_u_u2314 = (Base_dDiag.C_Check_ErrC (dtb_u_u2312)) in dtb_u_u2314)
  | Base_dDiag.C_Check_OkC (dtb_u_u2316) -> (let dtb_u_u2324 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u2281) dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2290) dtb_u_u2316) dtb_u_u2298) in (let dtb_u_u2326 = (Base_dDiag.C_Check_OkC (dtb_u_u2316)) in dtb_u_u2326))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1626 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2301 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2309 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2310 = (v_ifaceLocNorm ctx) in (let dtb_u_u2311 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u2309) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2301) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2310) name) in (match dtb_u_u2311 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2312) -> (let dtb_u_u2314 = (Base_dDiag.C_Check_ErrC (dtb_u_u2312)) in dtb_u_u2314)
  | Base_dDiag.C_Check_OkC (dtb_u_u2316) -> (let dtb_u_u2324 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2316) _u_ueffTok) in (let dtb_u_u2326 = (Base_dDiag.C_Check_OkC (dtb_u_u2316)) in dtb_u_u2326))
  | _ -> failwith "DT: impossible branch"
))))))

# 1960 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u2328 : string) (dtb_u_u2329 : string) (dtb_u_u2333 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u2338 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2341 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u2329) (dtb_u_u2333).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u2338) in (let dtb_u_u2347 = Obj.obj ((((fun dtb_u_u2351 dtb_u_u2352 -> (Obj.repr ((fun (dtb_u_u2353 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2354 = Obj.obj (dtb_u_u2352) in (dtb_u_u2351 (dtb_u_u2354 dtb_u_u2353))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u2328) dtb_u_u2341))) in (let dtb_u_u2355 = (dtb_u_u2347 dtb_u_u2338) in (let dtb_u_u2361 = Obj.obj ((((fun dtb_u_u2365 dtb_u_u2366 -> (Obj.repr ((fun (dtb_u_u2367 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2368 = Obj.obj (dtb_u_u2366) in (dtb_u_u2365 (dtb_u_u2368 dtb_u_u2367))))))) (fun (dtb_u_u2369 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2369))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u2328) dtb_u_u2341))) in (let dtb_u_u2370 = (dtb_u_u2361 dtb_u_u2338) in (let dtb_u_u2372 = { B_dData_dPair.f_Pair_first = (dtb_u_u2333).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2341; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u2333).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2355; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2370 } } in dtb_u_u2372))))))))))

# 1960 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u2341 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u2347 = Obj.obj ((((fun dtb_u_u2351 dtb_u_u2352 -> (Obj.repr ((fun (dtb_u_u2353 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2354 = Obj.obj (dtb_u_u2352) in (dtb_u_u2351 (dtb_u_u2354 dtb_u_u2353))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u2341))) in (let dtb_u_u2355 = (dtb_u_u2347 _u_ueffTok) in (let dtb_u_u2361 = Obj.obj ((((fun dtb_u_u2365 dtb_u_u2366 -> (Obj.repr ((fun (dtb_u_u2367 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2368 = Obj.obj (dtb_u_u2366) in (dtb_u_u2365 (dtb_u_u2368 dtb_u_u2367))))))) (fun (dtb_u_u2369 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2369))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u2341))) in (let dtb_u_u2370 = (dtb_u_u2361 _u_ueffTok) in (let dtb_u_u2372 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2341; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2355; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2370 } } in dtb_u_u2372)))))))

# 1957 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1957 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1970 "Vuna/Compiler/Driver/Compile.vuna"
let v_resyncCleanSources = (fun (sources : (string, Driver_dIface.t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (m : Driver_dIface.t_ModuleIface) -> (match ((B_dData_dList.v_lookupPair (Driver_dIface.v_miNameOf m)) sources) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> { Driver_dIface.f_ModuleIface_miName = (Driver_dIface.v_miNameOf m); Driver_dIface.f_ModuleIface_miPackage = (Driver_dIface.v_miPackageOf m); Driver_dIface.f_ModuleIface_miSource = dtb__418; Driver_dIface.f_ModuleIface_miIfaceHash = (Driver_dIface.v_miIfaceHashOf m); Driver_dIface.f_ModuleIface_miDepHashes = (Driver_dIface.v_miDepHashesOf m); Driver_dIface.f_ModuleIface_miImports = (Driver_dIface.v_miImportsOf m); Driver_dIface.f_ModuleIface_miImplicitImports = (Driver_dIface.v_miImplicitImportsOf m); Driver_dIface.f_ModuleIface_miExports = (Driver_dIface.v_miExportsOf m); Driver_dIface.f_ModuleIface_miFixities = (Driver_dIface.v_miFixitiesOf m); Driver_dIface.f_ModuleIface_miDecls = (Driver_dIface.v_miDeclsOf m); Driver_dIface.f_ModuleIface_miRecords = (Driver_dIface.v_miRecordsOf m); Driver_dIface.f_ModuleIface_miPrepared = (Driver_dIface.v_miPreparedOf m); Driver_dIface.f_ModuleIface_miCached = (Driver_dIface.v_miCachedOf m); Driver_dIface.f_ModuleIface_miDefLocs = (Driver_dIface.v_miDefLocsOf m) }
  | B_dData_dMaybe.C_Maybe_Nothing -> m
  | _ -> failwith "DT: impossible branch"
))) clean))

# 1986 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> true
  | _ -> failwith "DT: impossible branch"
))

# 923 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u2387 : string) (dtb_u_u2388 : string) (dtb_u_u2389 : string) (dtb_u_u2390 : string) (dtb_u_u2396 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2396) = "") then (let dtb_u_u2398 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2399 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2398)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2396)) then (let dtb_u_u2401 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2402 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2401)))) else (Obj.repr ((fun (dtb_u_u2407 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2410 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2387) dtb_u_u2388) dtb_u_u2389) dtb_u_u2390) dtb_u_u2396) dtb_u_u2407) in (let dtb_u_u2412 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2410)) in dtb_u_u2412))))))))

# 923 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2398 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2398) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2401 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2401) else (let dtb_u_u2410 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2412 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2410)) in dtb_u_u2412)))))

# 1993 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 1258 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__422) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__422)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 1222 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u2421 : string) (dtb_u_u2422 : string) (dtb_u_u2426 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2427 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2428 : string) -> (Obj.repr ((fun (dtb_u_u2433 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2436 = (((((v_probePairs_u_udirect dtb_u_u2421) dtb_u_u2422) dtb_u_u2426) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u2428)) dtb_u_u2427)) dtb_u_u2433) in (let dtb_u_u2437 = ((B_dData_dList.v_map (fun (dtb_u_u2442 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2442))))) dtb_u_u2436) in (let dtb_u_u2438 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u2426) dtb_u_u2428) dtb_u_u2427)) in (let dtb_u_u2440 = (if ((v_allNamesIn dtb_u_u2438) dtb_u_u2437) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2436))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2440))))))))

# 1222 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2436 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u2437 = ((B_dData_dList.v_map (fun (dtb_u_u2442 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2442))))) dtb_u_u2436) in (let dtb_u_u2438 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u2440 = (if ((v_allNamesIn dtb_u_u2438) dtb_u_u2437) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2436))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2440)))))

# 2002 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__425) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__425) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__426) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__426)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2016 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u2447 : string) -> (Obj.repr ((fun (dtb_u_u2454 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2457 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2447) "VUNA_IFACE_WRITE") dtb_u_u2454) in (let dtb_u_u2459 = (dtb_u_u2457 <> "0") in dtb_u_u2459))))))

# 2016 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2457 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u2459 = (dtb_u_u2457 <> "0") in dtb_u_u2459)))

# 2120 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__429, dtb__430) -> (if ((B_dData_dList.v_memName (dtb__429).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__430) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__429).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__430) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2137 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__431, dtb__432) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__431) in (let h2 = (Driver_dIface.v_hashOfIface dtb__431) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__431); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__432) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 2154 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u2472 : string) (dtb_u_u2473 : string) (dtb_u_u2474 : string) (dtb_u_u2479 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2480 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2481 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2481 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2482, dtb_u_u2483) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2482)) dtb_u_u2480) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u2472) dtb_u_u2473) dtb_u_u2474) dtb_u_u2479) dtb_u_u2480) dtb_u_u2483)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2484) -> (Obj.repr ((fun (dtb_u_u2489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2492 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2472) dtb_u_u2473) dtb_u_u2479) dtb_u_u2489) in (let dtb_u_u2500 = ((((v_readIfaceInEff_u_udirect dtb_u_u2472) dtb_u_u2492) (dtb_u_u2484).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u2489) in (let dtb_u_u2501 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2500) dtb_u_u2482) in (let dtb_u_u2509 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2472) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2492; "/"; (dtb_u_u2484).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2501))) dtb_u_u2489) in (let dtb_u_u2517 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2472) dtb_u_u2473) dtb_u_u2474) dtb_u_u2479) dtb_u_u2480) dtb_u_u2483) dtb_u_u2489) in (let dtb_u_u2519 = (if (dtb_u_u2509 > 0) then (dtb_u_u2517 + 1) else dtb_u_u2517) in dtb_u_u2519)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2522 = 0 in (Obj.repr ((fun (dtb_u_u2523 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2522))))
  | _ -> failwith "DT: impossible branch"
))
# 2154 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2482, dtb_u_u2483) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2482)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2483)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2484) -> (let dtb_u_u2492 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2500 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2492) (dtb_u_u2484).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2501 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2500) dtb_u_u2482) in (let dtb_u_u2509 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2492; "/"; (dtb_u_u2484).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2501))) _u_ueffTok) in (let dtb_u_u2517 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2483) _u_ueffTok) in (let dtb_u_u2519 = (if (dtb_u_u2509 > 0) then (dtb_u_u2517 + 1) else dtb_u_u2517) in dtb_u_u2519))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2522 = 0 in dtb_u_u2522)
  | _ -> failwith "DT: impossible branch"
))

# 2178 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2524 : string) -> (Obj.repr ((fun (dtb_u_u2531 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2534 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2524) "VUNA_IFACE_SELFTEST") dtb_u_u2531) in (let dtb_u_u2536 = (dtb_u_u2534 = "1") in dtb_u_u2536))))))

# 2178 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2534 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2536 = (dtb_u_u2534 = "1") in dtb_u_u2536)))

# 1921 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2538 : string) (dtb_u_u2541 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2549 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2538) dtb_u_u2546) in (let dtb_u_u2551 = (if dtb_u_u2549 then ((Driver_dIface.v_hashOfIface dtb_u_u2541) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2541)) else true) in dtb_u_u2551))))))

# 1921 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2549 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2551 = (if dtb_u_u2549 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2551)))

# 1539 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2553 : string) (dtb_u_u2554 : string) (dtb_u_u2558 : int) (dtb_u_u2559 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2560 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2559 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2561, dtb_u_u2562) -> (Obj.repr ((fun (dtb_u_u2567 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2570 = (((v_payloadSelfOk_u_udirect dtb_u_u2554) dtb_u_u2561) dtb_u_u2567) in (let dtb_u_u2571 = (if dtb_u_u2570 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2561))) else 0)) in (let dtb_u_u2579 = ((((v_sourceFresh_u_udirect dtb_u_u2553) dtb_u_u2558) (Driver_dIface.v_miSourceOf dtb_u_u2561)) dtb_u_u2567) in (let dtb_u_u2580 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2561)) in (let dtb_u_u2581 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2561)) in (let dtb_u_u2582 = (if (if (if dtb_u_u2579 then dtb_u_u2580 else false) then dtb_u_u2570 else false) then (B_dData_dBool.v_not dtb_u_u2581) else false) in (let dtb_u_u2583 = (if dtb_u_u2570 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2584 = (if dtb_u_u2579 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2585 = (if dtb_u_u2580 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2586 = (if dtb_u_u2581 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2553) dtb_u_u2554) dtb_u_u2558) dtb_u_u2562) (if dtb_u_u2582 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2561, dtb_u_u2560)) else dtb_u_u2560))) dtb_u_u2567))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2588 = (B_dData_dList.v_reverse dtb_u_u2560) in (Obj.repr ((fun (dtb_u_u2589 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2588))))
  | _ -> failwith "DT: impossible branch"
))
# 1539 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2561, dtb_u_u2562) -> (let dtb_u_u2570 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2561) _u_ueffTok) in (let dtb_u_u2571 = (if dtb_u_u2570 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2561))) else 0)) in (let dtb_u_u2579 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2561)) _u_ueffTok) in (let dtb_u_u2580 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2561)) in (let dtb_u_u2581 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2561)) in (let dtb_u_u2582 = (if (if (if dtb_u_u2579 then dtb_u_u2580 else false) then dtb_u_u2570 else false) then (B_dData_dBool.v_not dtb_u_u2581) else false) in (let dtb_u_u2583 = (if dtb_u_u2570 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2584 = (if dtb_u_u2579 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2585 = (if dtb_u_u2580 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2586 = (if dtb_u_u2581 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2562) (if dtb_u_u2582 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2561, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2588 = (B_dData_dList.v_reverse mc2) in dtb_u_u2588)
  | _ -> failwith "DT: impossible branch"
))

# 1533 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2590 : string) (dtb_u_u2591 : string) (dtb_u_u2595 : int) (dtb_u_u2596 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2597 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2598 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2603 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2606 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2590) dtb_u_u2591) dtb_u_u2595) dtb_u_u2597) B_dData_dList.C_List_Nil) dtb_u_u2603) in (let dtb_u_u2608 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2606) + 1)) dtb_u_u2596) dtb_u_u2606) dtb_u_u2598) in dtb_u_u2608))))))

# 1533 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2606 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2608 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2606) + 1)) depTbl) dtb_u_u2606) cleanRev) in dtb_u_u2608)))

# 1505 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2610 : string) (dtb_u_u2611 : string) (dtb_u_u2612 : string) (dtb_u_u2613 : string) (dtb_u_u2619 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2620 : t_ToolContext) (dtb_u_u2621 : int) (dtb_u_u2622 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2623 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2628 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2631 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2610) dtb_u_u2611) dtb_u_u2612) dtb_u_u2613) dtb_u_u2619) dtb_u_u2628) in (let dtb_u_u2632 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2623) dtb_u_u2622)) ((v_selfModsOf dtb_u_u2619) dtb_u_u2631)) in (let dtb_u_u2633 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2632)) in (let dtb_u_u2641 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2610) dtb_u_u2612) dtb_u_u2619) dtb_u_u2632) dtb_u_u2628) in (let dtb_u_u2642 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2641)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2610) dtb_u_u2612) dtb_u_u2621) (dtb_u_u2620).f_ToolContext_tcDepHashes) dtb_u_u2641) B_dData_dList.C_List_Nil)) dtb_u_u2628))))))))))

# 1505 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2631 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2632 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2631)) in (let dtb_u_u2633 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2632)) in (let dtb_u_u2641 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2632) _u_ueffTok) in (let dtb_u_u2642 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2641)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2641) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 2131 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2643 : string) (dtb_u_u2646 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2651 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2654 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2643) dtb_u_u2651) in (let dtb_u_u2656 = (if dtb_u_u2654 then (v_ifaceSelfCheckGo dtb_u_u2646) else true) in dtb_u_u2656))))))

# 2131 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2654 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2656 = (if dtb_u_u2654 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2656)))

# 2034 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2658 : string) (dtb_u_u2659 : string) (dtb_u_u2660 : string) (dtb_u_u2661 : string) (dtb_u_u2667 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2668 : Driver_dDt.t_CheckedPackage) (dtb_u_u2669 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2670 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2667) = "") then (let dtb_u_u2672 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2673 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2672)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2667)) then (let dtb_u_u2675 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2676 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2675)))) else (Obj.repr ((fun (dtb_u_u2681 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2684 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2658) dtb_u_u2660) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2667)) dtb_u_u2681) in (let dtb_u_u2685 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2693 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2659) dtb_u_u2681) in (let dtb_u_u2699 = Obj.obj ((match dtb_u_u2669 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2701) -> (let dtb_u_u2703 = dtb_u_u2701 in (Obj.repr ((fun (dtb_u_u2704 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2703))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2661) dtb_u_u2667)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2705 = (dtb_u_u2699 dtb_u_u2681) in (let dtb_u_u2713 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2659) dtb_u_u2681) in (let dtb_u_u2721 = (((((v_ownSourceInfos_u_udirect dtb_u_u2658) dtb_u_u2660) dtb_u_u2667) dtb_u_u2705) dtb_u_u2681) in (let dtb_u_u2729 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2659) dtb_u_u2681) in (let dtb_u_u2730 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2667) dtb_u_u2705)) in (let dtb_u_u2731 = ((v_selfModsOf dtb_u_u2667) dtb_u_u2705) in (let dtb_u_u2732 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2670) in (let dtb_u_u2733 = ((v_exportedOwnOf dtb_u_u2667) dtb_u_u2731) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2667)) dtb_u_u2721) dtb_u_u2730) (dtb_u_u2668).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2670) (dtb_u_u2668).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2668).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2668).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2667)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2734) -> (let dtb_u_u2735 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2734))) else 0) in (let dtb_u_u2737 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2737))
  | Base_dDiag.C_Check_OkC (dtb_u_u2739) -> (let dtb_u_u2747 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2659) dtb_u_u2681) in (let dtb_u_u2748 = ((v_missingNamesOf dtb_u_u2733) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2739)) in (let dtb_u_u2749 = ((B_dData_dList.v_filter (fun (dtb_u_u2794 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2794)) dtb_u_u2732)))) dtb_u_u2739) in (if ((B_dData_dList.v_length dtb_u_u2748) > 0) then (let dtb_u_u2750 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2731)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2733)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2739)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2748)])) else 0) in (let dtb_u_u2752 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2752)) else (let dtb_u_u2761 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2660) dtb_u_u2749) dtb_u_u2681) in (if (B_dData_dBool.v_not dtb_u_u2761) then (let dtb_u_u2762 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2749)))) else 0) in (let dtb_u_u2764 = (Base_dDiag.C_Check_OkC (dtb_u_u2739)) in dtb_u_u2764)) else (let dtb_u_u2773 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2681) in (let dtb_u_u2781 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2658) dtb_u_u2660) dtb_u_u2661) dtb_u_u2667) dtb_u_u2731) dtb_u_u2749) dtb_u_u2681) in (let dtb_u_u2789 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2659) dtb_u_u2681) in (let dtb_u_u2790 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2781); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2739)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2731)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2713 - dtb_u_u2693) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2729 - dtb_u_u2713) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2747 - dtb_u_u2729) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2789 - dtb_u_u2747) / 1000)); "ms"])) else 0) in (let dtb_u_u2792 = (Base_dDiag.C_Check_OkC (dtb_u_u2739)) in dtb_u_u2792)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 2034 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2672 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2672) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2675 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2675) else (let dtb_u_u2684 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2685 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2693 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2699 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2701) -> (let dtb_u_u2703 = dtb_u_u2701 in (Obj.repr ((fun (dtb_u_u2704 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2703))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2705 = (dtb_u_u2699 _u_ueffTok) in (let dtb_u_u2713 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2721 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2705) _u_ueffTok) in (let dtb_u_u2729 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2730 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2705)) in (let dtb_u_u2731 = ((v_selfModsOf ctx) dtb_u_u2705) in (let dtb_u_u2732 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2733 = ((v_exportedOwnOf ctx) dtb_u_u2731) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2721) dtb_u_u2730) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2734) -> (let dtb_u_u2735 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2734))) else 0) in (let dtb_u_u2737 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2737))
  | Base_dDiag.C_Check_OkC (dtb_u_u2739) -> (let dtb_u_u2747 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2748 = ((v_missingNamesOf dtb_u_u2733) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2739)) in (let dtb_u_u2749 = ((B_dData_dList.v_filter (fun (dtb_u_u2794 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2794)) dtb_u_u2732)))) dtb_u_u2739) in (if ((B_dData_dList.v_length dtb_u_u2748) > 0) then (let dtb_u_u2750 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2731)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2733)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2739)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2748)])) else 0) in (let dtb_u_u2752 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2752)) else (let dtb_u_u2761 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2749) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2761) then (let dtb_u_u2762 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2749)))) else 0) in (let dtb_u_u2764 = (Base_dDiag.C_Check_OkC (dtb_u_u2739)) in dtb_u_u2764)) else (let dtb_u_u2773 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2781 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2731) dtb_u_u2749) _u_ueffTok) in (let dtb_u_u2789 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2790 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2781); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2739)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2731)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2713 - dtb_u_u2693) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2729 - dtb_u_u2713) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2747 - dtb_u_u2729) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2789 - dtb_u_u2747) / 1000)); "ms"])) else 0) in (let dtb_u_u2792 = (Base_dDiag.C_Check_OkC (dtb_u_u2739)) in dtb_u_u2792)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 2028 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2795 : string) (dtb_u_u2796 : string) (dtb_u_u2797 : string) (dtb_u_u2798 : string) (dtb_u_u2804 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2805 : Driver_dDt.t_CheckedPackage) (dtb_u_u2806 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2807 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2812 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2815 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2797) dtb_u_u2812) in (if (B_dData_dBool.v_not dtb_u_u2815) then (let dtb_u_u2817 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2817) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2795) dtb_u_u2796) dtb_u_u2797) dtb_u_u2798) dtb_u_u2804) dtb_u_u2805) dtb_u_u2806) dtb_u_u2807)) dtb_u_u2812)))))))

# 2028 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2815 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2815) then (let dtb_u_u2817 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2817) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 217 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2819 : string) (dtb_u_u2820 : string) (dtb_u_u2821 : string) (dtb_u_u2822 : string) (dtb_u_u2823 : string) (dtb_u_u2830 : t_SplitInputs) (dtb_u_u2831 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2832 : string) (dtb_u_u2833 : bool) (dtb_u_u2834 : string) -> (Obj.repr ((fun (dtb_u_u2839 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2842 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u2819) dtb_u_u2822) dtb_u_u2823) dtb_u_u2831) (dtb_u_u2830).f_SplitInputs_siClosure) dtb_u_u2839) in (let dtb_u_u2843 = (match dtb_u_u2842 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2885) -> dtb_u_u2885
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2851 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2822) dtb_u_u2823) dtb_u_u2831) (dtb_u_u2830).f_SplitInputs_siDepIfaces) dtb_u_u2832) dtb_u_u2833) dtb_u_u2839) in (match dtb_u_u2851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2852) -> (let dtb_u_u2854 = (Base_dDiag.C_Check_ErrC (dtb_u_u2852)) in dtb_u_u2854)
  | Base_dDiag.C_Check_OkC (dtb_u_u2856) -> (let dtb_u_u2857 = (Driver_dSplit.v_canonicalTopo (B_dData_dPair.v_firstOf dtb_u_u2856)) in (let dtb_u_u2858 = (B_dData_dPair.v_secondOf dtb_u_u2856) in (let dtb_u_u2866 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2819) dtb_u_u2821) dtb_u_u2822) dtb_u_u2823) dtb_u_u2831) dtb_u_u2858) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2830).f_SplitInputs_siClosure))) dtb_u_u2843) dtb_u_u2839) in (match dtb_u_u2866 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2867) -> (let dtb_u_u2869 = (Base_dDiag.C_Check_ErrC (dtb_u_u2867)) in dtb_u_u2869)
  | Base_dDiag.C_Check_OkC (dtb_u_u2871) -> (let dtb_u_u2879 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2819) dtb_u_u2822) dtb_u_u2823) dtb_u_u2831) dtb_u_u2834) dtb_u_u2857) dtb_u_u2839) in (let dtb_u_u2881 = (match dtb_u_u2879 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2883) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2883))
  | Base_dDiag.C_Check_OkC (dtb_u_u2884) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2884; B_dData_dPair.f_Pair_second = (dtb_u_u2858).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2881))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 217 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2842 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u2843 = (match dtb_u_u2842 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2885) -> dtb_u_u2885
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2851 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (match dtb_u_u2851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2852) -> (let dtb_u_u2854 = (Base_dDiag.C_Check_ErrC (dtb_u_u2852)) in dtb_u_u2854)
  | Base_dDiag.C_Check_OkC (dtb_u_u2856) -> (let dtb_u_u2857 = (Driver_dSplit.v_canonicalTopo (B_dData_dPair.v_firstOf dtb_u_u2856)) in (let dtb_u_u2858 = (B_dData_dPair.v_secondOf dtb_u_u2856) in (let dtb_u_u2866 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2858) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2843) _u_ueffTok) in (match dtb_u_u2866 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2867) -> (let dtb_u_u2869 = (Base_dDiag.C_Check_ErrC (dtb_u_u2867)) in dtb_u_u2869)
  | Base_dDiag.C_Check_OkC (dtb_u_u2871) -> (let dtb_u_u2879 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) ctx) outDir) dtb_u_u2857) _u_ueffTok) in (let dtb_u_u2881 = (match dtb_u_u2879 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2883) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2883))
  | Base_dDiag.C_Check_OkC (dtb_u_u2884) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2884; B_dData_dPair.f_Pair_second = (dtb_u_u2858).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2881))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))

# 213 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 213 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 2024 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 2024 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 251 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2914 : string) (dtb_u_u2915 : string) (dtb_u_u2916 : string) (dtb_u_u2917 : string) (dtb_u_u2918 : string) (dtb_u_u2925 : t_SplitInputs) (dtb_u_u2926 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2927 : string) (dtb_u_u2928 : bool) (dtb_u_u2929 : string) -> (Obj.repr ((fun (dtb_u_u2934 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2937 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2914) dtb_u_u2915) dtb_u_u2916) dtb_u_u2917) dtb_u_u2918) dtb_u_u2926) (dtb_u_u2925).f_SplitInputs_siDepIfaces) dtb_u_u2927) dtb_u_u2928) dtb_u_u2934) in (let dtb_u_u2945 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2914) dtb_u_u2915) dtb_u_u2917) dtb_u_u2918) dtb_u_u2926) dtb_u_u2927) dtb_u_u2928) dtb_u_u2934) in (let dtb_u_u2946 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2927)) else 0) in (let dtb_u_u2952 = Obj.obj ((let dtb_u_u2955 = ((((v_auditCompare "compile") dtb_u_u2927) (v_splitSignatureOf dtb_u_u2937)) (v_splitSignatureOf dtb_u_u2945)) in (Obj.repr ((fun (dtb_u_u2956 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2955))))) in (let dtb_u_u2957 = (dtb_u_u2952 dtb_u_u2934) in (match dtb_u_u2957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2958) -> (let dtb_u_u2960 = (Base_dDiag.C_Check_ErrC (dtb_u_u2958)) in dtb_u_u2960)
  | Base_dDiag.C_Check_OkC (dtb_u_u2962) -> (match dtb_u_u2937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2963) -> (let dtb_u_u2965 = (Base_dDiag.C_Check_ErrC (dtb_u_u2963)) in dtb_u_u2965)
  | Base_dDiag.C_Check_OkC (dtb_u_u2967) -> (let dtb_u_u2968 = (B_dData_dPair.v_firstOf dtb_u_u2967) in (let dtb_u_u2969 = (B_dData_dPair.v_secondOf dtb_u_u2967) in (let dtb_u_u2970 = (Driver_dSplit.v_canonicalTopo dtb_u_u2968) in (let dtb_u_u2978 = ((((((((v_writeIfaceShadowWith_u_udirect dtb_u_u2914) dtb_u_u2916) dtb_u_u2917) dtb_u_u2918) dtb_u_u2926) dtb_u_u2969) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2925).f_SplitInputs_siClosure))) dtb_u_u2934) in (match dtb_u_u2978 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2979) -> (let dtb_u_u2981 = (Base_dDiag.C_Check_ErrC (dtb_u_u2979)) in dtb_u_u2981)
  | Base_dDiag.C_Check_OkC (dtb_u_u2983) -> (let dtb_u_u2991 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2914) dtb_u_u2917) dtb_u_u2918) dtb_u_u2926) dtb_u_u2929) dtb_u_u2970) dtb_u_u2934) in (let dtb_u_u2993 = (match dtb_u_u2991 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2995) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2995))
  | Base_dDiag.C_Check_OkC (dtb_u_u2996) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2996; B_dData_dPair.f_Pair_second = (dtb_u_u2969).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2993))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 251 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2937 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2945 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2946 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2952 = Obj.obj ((let dtb_u_u2955 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2937)) (v_splitSignatureOf dtb_u_u2945)) in (Obj.repr ((fun (dtb_u_u2956 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2955))))) in (let dtb_u_u2957 = (dtb_u_u2952 _u_ueffTok) in (match dtb_u_u2957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2958) -> (let dtb_u_u2960 = (Base_dDiag.C_Check_ErrC (dtb_u_u2958)) in dtb_u_u2960)
  | Base_dDiag.C_Check_OkC (dtb_u_u2962) -> (match dtb_u_u2937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2963) -> (let dtb_u_u2965 = (Base_dDiag.C_Check_ErrC (dtb_u_u2963)) in dtb_u_u2965)
  | Base_dDiag.C_Check_OkC (dtb_u_u2967) -> (let dtb_u_u2968 = (B_dData_dPair.v_firstOf dtb_u_u2967) in (let dtb_u_u2969 = (B_dData_dPair.v_secondOf dtb_u_u2967) in (let dtb_u_u2970 = (Driver_dSplit.v_canonicalTopo dtb_u_u2968) in (let dtb_u_u2978 = ((((((((v_writeIfaceShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2969) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) _u_ueffTok) in (match dtb_u_u2978 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2979) -> (let dtb_u_u2981 = (Base_dDiag.C_Check_ErrC (dtb_u_u2979)) in dtb_u_u2981)
  | Base_dDiag.C_Check_OkC (dtb_u_u2983) -> (let dtb_u_u2991 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) ctx) outDir) dtb_u_u2970) _u_ueffTok) in (let dtb_u_u2993 = (match dtb_u_u2991 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2995) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2995))
  | Base_dDiag.C_Check_OkC (dtb_u_u2996) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2996; B_dData_dPair.f_Pair_second = (dtb_u_u2969).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2993))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 182 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2997 : string) (dtb_u_u2998 : string) (dtb_u_u2999 : string) (dtb_u_u3000 : string) (dtb_u_u3001 : string) (dtb_u_u3008 : t_SplitInputs) (dtb_u_u3009 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3010 : string) (dtb_u_u3011 : bool) (dtb_u_u3012 : string) -> (Obj.repr ((fun (dtb_u_u3017 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3020 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3000) dtb_u_u3017) in (if dtb_u_u3020 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2997) dtb_u_u2998) dtb_u_u2999) dtb_u_u3000) dtb_u_u3001) dtb_u_u3008) dtb_u_u3009) dtb_u_u3010) dtb_u_u3011) dtb_u_u3012)) dtb_u_u3017) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2997) dtb_u_u2998) dtb_u_u2999) dtb_u_u3000) dtb_u_u3001) dtb_u_u3008) dtb_u_u3009) dtb_u_u3010) dtb_u_u3011) dtb_u_u3012)) dtb_u_u3017)))))))

# 182 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3020 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3020 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 2011 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 2011 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 2188 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (dtb_u_u3032 : string) (dtb_u_u3033 : string) (dtb_u_u3034 : string) (dtb_u_u3035 : string) (dtb_u_u3041 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3042 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u3043 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u3048 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3049 = Obj.obj (dtb_u_u3043) in (let dtb_u_u3051 = (dtb_u_u3049 dtb_u_u3048) in (match dtb_u_u3051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3052) -> (let dtb_u_u3054 = (Base_dDiag.C_Check_ErrC (dtb_u_u3052)) in dtb_u_u3054)
  | Base_dDiag.C_Check_OkC (dtb_u_u3056) -> (let dtb_u_u3064 = ((((((((v_writeIfaceShadowWith_u_udirect dtb_u_u3032) dtb_u_u3033) dtb_u_u3034) dtb_u_u3035) dtb_u_u3041) (B_dData_dPair.v_secondOf dtb_u_u3056)) dtb_u_u3042) dtb_u_u3048) in (match dtb_u_u3064 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3065) -> (let dtb_u_u3067 = (Base_dDiag.C_Check_ErrC (dtb_u_u3065)) in dtb_u_u3067)
  | Base_dDiag.C_Check_OkC (dtb_u_u3069) -> (let dtb_u_u3071 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u3056); B_dData_dPair.f_Pair_second = dtb_u_u3069 })) in dtb_u_u3071)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2188 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u3049 = Obj.obj (checked) in (let dtb_u_u3051 = (dtb_u_u3049 _u_ueffTok) in (match dtb_u_u3051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3052) -> (let dtb_u_u3054 = (Base_dDiag.C_Check_ErrC (dtb_u_u3052)) in dtb_u_u3054)
  | Base_dDiag.C_Check_OkC (dtb_u_u3056) -> (let dtb_u_u3064 = ((((((((v_writeIfaceShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u3056)) pre) _u_ueffTok) in (match dtb_u_u3064 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3065) -> (let dtb_u_u3067 = (Base_dDiag.C_Check_ErrC (dtb_u_u3065)) in dtb_u_u3067)
  | Base_dDiag.C_Check_OkC (dtb_u_u3069) -> (let dtb_u_u3071 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u3056); B_dData_dPair.f_Pair_second = dtb_u_u3069 })) in dtb_u_u3071)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1697 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u3073 : string) (dtb_u_u3074 : string) (dtb_u_u3075 : string) (dtb_u_u3076 : string) (dtb_u_u3082 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3083 : string) -> (let dtb_u_u3084 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u3089 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3092 = ((((((v_shadowClosureMods_u_udirect dtb_u_u3073) dtb_u_u3074) dtb_u_u3075) dtb_u_u3076) dtb_u_u3082) dtb_u_u3089) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3073) dtb_u_u3074) dtb_u_u3075) dtb_u_u3076) dtb_u_u3082) dtb_u_u3092) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3073) dtb_u_u3075) dtb_u_u3076) dtb_u_u3082) dtb_u_u3083))) dtb_u_u3089)))))))

# 1697 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3084 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u3092 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3092) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 2185 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 2185 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 2249 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u3104 : string) (dtb_u_u3105 : string) (dtb_u_u3106 : string) (dtb_u_u3107 : string) (dtb_u_u3113 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3114 : string B_dData_dList.t_List) -> (let dtb_u_u3115 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u3120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3123 = ((((((v_shadowClosureMods_u_udirect dtb_u_u3104) dtb_u_u3105) dtb_u_u3106) dtb_u_u3107) dtb_u_u3113) dtb_u_u3120) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3104) dtb_u_u3105) dtb_u_u3106) dtb_u_u3107) dtb_u_u3113) dtb_u_u3123) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3104) dtb_u_u3106) dtb_u_u3107) dtb_u_u3113) dtb_u_u3114))) dtb_u_u3120)))))))

# 2249 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3115 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u3123 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3123) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 96 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u3124 : string) (dtb_u_u3125 : string) (dtb_u_u3126 : string) (dtb_u_u3127 : string) (dtb_u_u3133 : int) (dtb_u_u3134 : bool) (dtb_u_u3135 : bool) (dtb_u_u3136 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u3137 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u3134) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u3136)) in (Obj.repr ((fun (dtb_u_u3142 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3145 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u3124) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3136)) dtb_u_u3142) in (if dtb_u_u3145 then (let dtb_u_u3153 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u3124) dtb_u_u3125) dtb_u_u3126) dtb_u_u3127) dtb_u_u3133) dtb_u_u3135) dtb_u_u3137) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3136)) dtb_u_u3142) in (let dtb_u_u3154 = dtb_u_u3153 in (match dtb_u_u3154 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3155) -> (match dtb_u_u3155 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3156; B_dData_dPair.f_Pair_second = dtb_u_u3157 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3136) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3159 = (Base_dDiag.C_Check_OkC (dtb_u_u3156)) in dtb_u_u3159)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3161) -> (let dtb_u_u3169 = ((v_elabFullRequested_u_udirect dtb_u_u3126) dtb_u_u3142) in (let dtb_u_u3170 = ((v_allNamesIn dtb_u_u3161) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3157)) in (if (if (B_dData_dBool.v_not dtb_u_u3169) then dtb_u_u3170 else false) then (let dtb_u_u3171 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3161)))) else 0) in (let dtb_u_u3173 = (Base_dDiag.C_Check_OkC (dtb_u_u3156)) in dtb_u_u3173)) else (let dtb_u_u3182 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3124) dtb_u_u3125) dtb_u_u3126) dtb_u_u3127) dtb_u_u3133) false) dtb_u_u3137) dtb_u_u3161) dtb_u_u3142) in (let dtb_u_u3183 = dtb_u_u3182 in (match dtb_u_u3183 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3184) -> (match dtb_u_u3184 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3185; B_dData_dPair.f_Pair_second = dtb_u_u3186 } -> (let dtb_u_u3188 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3156) dtb_u_u3185))) in dtb_u_u3188)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3190) -> (let dtb_u_u3192 = (Base_dDiag.C_Check_ErrC (dtb_u_u3190)) in dtb_u_u3192)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3194) -> (let dtb_u_u3196 = (Base_dDiag.C_Check_ErrC (dtb_u_u3194)) in dtb_u_u3196)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3136) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3199 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u3136) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u3136)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u3136)) in dtb_u_u3199)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3201) -> (let dtb_u_u3209 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3124) dtb_u_u3125) dtb_u_u3126) dtb_u_u3127) dtb_u_u3133) dtb_u_u3135) dtb_u_u3137) dtb_u_u3201) dtb_u_u3142) in (let dtb_u_u3210 = dtb_u_u3209 in (match dtb_u_u3210 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3211) -> (match dtb_u_u3211 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3212; B_dData_dPair.f_Pair_second = dtb_u_u3213 } -> (let dtb_u_u3215 = (Base_dDiag.C_Check_OkC (dtb_u_u3212)) in dtb_u_u3215)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3217) -> (let dtb_u_u3219 = (Base_dDiag.C_Check_ErrC (dtb_u_u3217)) in dtb_u_u3219)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 1125 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u3221 : string) (dtb_u_u3222 : string) (dtb_u_u3223 : string) (dtb_u_u3224 : string) (dtb_u_u3230 : int) (dtb_u_u3231 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3232 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u3231).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3234 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3235 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3234))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3236) -> (Obj.repr ((fun (dtb_u_u3241 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3244 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u3221) dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3230) dtb_u_u3231) dtb_u_u3232) dtb_u_u3241) in (match dtb_u_u3244 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3245 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3247 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3247))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3249) -> (let dtb_u_u3251 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3249))) in dtb_u_u3251)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 1193 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u3253 : string) (dtb_u_u3254 : string) (dtb_u_u3255 : string) (dtb_u_u3256 : string) (dtb_u_u3262 : int) (dtb_u_u3263 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3264 : string) -> (if (dtb_u_u3262 <= 0) then (let dtb_u_u3266 = false in (Obj.repr ((fun (dtb_u_u3267 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3266)))) else (match ((v_findDepPackage dtb_u_u3264) (v_depPackageList dtb_u_u3263)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3269 = false in (Obj.repr ((fun (dtb_u_u3270 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3269))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3271) -> (let dtb_u_u3272 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u3264)) else 0) in (Obj.repr ((fun (dtb_u_u3277 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3280 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u3277) in (let dtb_u_u3288 = (((((((((v_checkPackageAt_u_udirect dtb_u_u3253) dtb_u_u3254) dtb_u_u3255) dtb_u_u3256) (dtb_u_u3262 - 1)) false) false) dtb_u_u3271) dtb_u_u3277) in (let dtb_u_u3290 = (match dtb_u_u3288 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3292) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3293) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3290)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1211 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u3294 : string) (dtb_u_u3295 : string) (dtb_u_u3296 : string) (dtb_u_u3297 : string) (dtb_u_u3303 : int) (dtb_u_u3304 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3305 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3306 : string) -> (Obj.repr ((fun (dtb_u_u3311 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3314 = ((((((v_probeRequired_u_udirect dtb_u_u3294) dtb_u_u3296) dtb_u_u3304) dtb_u_u3305) dtb_u_u3306) dtb_u_u3311) in (match dtb_u_u3314 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3315) -> (let dtb_u_u3317 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3315)) in dtb_u_u3317)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3326 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u3294) dtb_u_u3295) dtb_u_u3296) dtb_u_u3297) dtb_u_u3303) dtb_u_u3304) dtb_u_u3306) dtb_u_u3311) in (if dtb_u_u3326 then ((Obj.magic (((((v_probeRequired dtb_u_u3294) dtb_u_u3296) dtb_u_u3304) dtb_u_u3305) dtb_u_u3306)) dtb_u_u3311) else (let dtb_u_u3328 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3328)))
  | _ -> failwith "DT: impossible branch"
))))))
# 1231 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u3330 : string) (dtb_u_u3331 : string) (dtb_u_u3332 : string) (dtb_u_u3333 : string) (dtb_u_u3339 : int) (dtb_u_u3340 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3341 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3342 : string B_dData_dList.t_List) (dtb_u_u3343 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u3342 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3344, dtb_u_u3345) -> (Obj.repr ((fun (dtb_u_u3350 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3353 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u3330) dtb_u_u3331) dtb_u_u3332) dtb_u_u3333) dtb_u_u3339) dtb_u_u3340) dtb_u_u3341) dtb_u_u3344) dtb_u_u3350) in (match dtb_u_u3353 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3355 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3355)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3357) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u3330) dtb_u_u3331) dtb_u_u3332) dtb_u_u3333) dtb_u_u3339) dtb_u_u3340) dtb_u_u3341) dtb_u_u3345) ((B_dData_dList.v_append dtb_u_u3343) dtb_u_u3357))) dtb_u_u3350)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u3343) then (let dtb_u_u3358 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3360 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3361 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3360))))) else (let dtb_u_u3363 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3343)) in (Obj.repr ((fun (dtb_u_u3364 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3363)))))
  | _ -> failwith "DT: impossible branch"
))
# 1272 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1646 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u3377 : string) (dtb_u_u3378 : string) (dtb_u_u3379 : string) (dtb_u_u3380 : string) (dtb_u_u3386 : int) (dtb_u_u3387 : bool) (dtb_u_u3388 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3389 : string) -> (Obj.repr ((fun (dtb_u_u3394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3397 = ((v_elabFullRequested_u_udirect dtb_u_u3379) dtb_u_u3394) in (if dtb_u_u3397 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u3377) dtb_u_u3378) dtb_u_u3379) dtb_u_u3380) dtb_u_u3388) dtb_u_u3389)) dtb_u_u3394) else (let dtb_u_u3405 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3377) dtb_u_u3378) dtb_u_u3379) dtb_u_u3380) dtb_u_u3388) dtb_u_u3394) in (let dtb_u_u3413 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3379) dtb_u_u3394) in (if dtb_u_u3413 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u3377) dtb_u_u3378) dtb_u_u3379) dtb_u_u3380) dtb_u_u3386) dtb_u_u3387) dtb_u_u3388) dtb_u_u3405) dtb_u_u3389)) dtb_u_u3394) else (let dtb_u_u3421 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3377) dtb_u_u3378) dtb_u_u3379) dtb_u_u3380) dtb_u_u3386) dtb_u_u3387) dtb_u_u3388) dtb_u_u3405) dtb_u_u3389) dtb_u_u3394) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3377) dtb_u_u3378) dtb_u_u3379) dtb_u_u3380) dtb_u_u3388) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3405))) (let dtb_u_u3423 = dtb_u_u3421 in (Obj.repr ((fun (dtb_u_u3424 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3423)))))) dtb_u_u3394)))))))))))
# 1665 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u3425 : string) (dtb_u_u3426 : string) (dtb_u_u3427 : string) (dtb_u_u3428 : string) (dtb_u_u3434 : int) (dtb_u_u3435 : bool) (dtb_u_u3436 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3437 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3438 : string) -> (Obj.repr ((fun (dtb_u_u3443 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3446 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3425) dtb_u_u3426) dtb_u_u3427) dtb_u_u3428) dtb_u_u3434) dtb_u_u3436) dtb_u_u3437) dtb_u_u3443) in (match dtb_u_u3446 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3447 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3425) dtb_u_u3427) dtb_u_u3428) dtb_u_u3436) dtb_u_u3438)) dtb_u_u3443))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3448) -> (let dtb_u_u3456 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3425) dtb_u_u3427) dtb_u_u3428) dtb_u_u3436) dtb_u_u3437) dtb_u_u3443) in (match dtb_u_u3456 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3457) -> (let dtb_u_u3458 = (if dtb_u_u3435 then B_dData_dList.C_List_Nil else dtb_u_u3457) in (let dtb_u_u3459 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3436)))) else 0) in (let dtb_u_u3460 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3458)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u3425) dtb_u_u3427) dtb_u_u3428) dtb_u_u3436) dtb_u_u3438) dtb_u_u3448) dtb_u_u3458)) dtb_u_u3443))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3461 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3436)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u3425) dtb_u_u3427) dtb_u_u3428) dtb_u_u3436) dtb_u_u3438) dtb_u_u3448)) dtb_u_u3443))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1707 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3462 : string) (dtb_u_u3463 : string) (dtb_u_u3464 : string) (dtb_u_u3465 : string) (dtb_u_u3471 : int) (dtb_u_u3472 : bool) (dtb_u_u3473 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3474 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3475 : string) -> (Obj.repr ((fun (dtb_u_u3480 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3483 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3462) dtb_u_u3463) dtb_u_u3464) dtb_u_u3465) dtb_u_u3471) dtb_u_u3472) dtb_u_u3473) dtb_u_u3474) dtb_u_u3475) dtb_u_u3480) in (let dtb_u_u3491 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3462) dtb_u_u3464) dtb_u_u3465) dtb_u_u3473) dtb_u_u3475) dtb_u_u3480) in (let dtb_u_u3492 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3475)) else 0) in (let dtb_u_u3498 = Obj.obj ((let dtb_u_u3501 = ((((v_auditCompare "check") dtb_u_u3475) (v_checkSignatureOf dtb_u_u3483)) (v_checkSignatureOf dtb_u_u3491)) in (Obj.repr ((fun (dtb_u_u3502 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3501))))) in (let dtb_u_u3503 = (dtb_u_u3498 dtb_u_u3480) in (match dtb_u_u3503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3504) -> (let dtb_u_u3506 = (Base_dDiag.C_Check_ErrC (dtb_u_u3504)) in dtb_u_u3506)
  | Base_dDiag.C_Check_OkC (dtb_u_u3508) -> ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3462) dtb_u_u3463) dtb_u_u3464) dtb_u_u3465) dtb_u_u3473) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3474))) (let dtb_u_u3510 = dtb_u_u3483 in (Obj.repr ((fun (dtb_u_u3511 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3510)))))) dtb_u_u3480)
  | _ -> failwith "DT: impossible branch"
))))))))))
# 2201 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3512 : string) (dtb_u_u3513 : string) (dtb_u_u3514 : string) (dtb_u_u3515 : string) (dtb_u_u3521 : int) (dtb_u_u3522 : bool) (dtb_u_u3523 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3524 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3532 = ((v_elabFullRequested_u_udirect dtb_u_u3514) dtb_u_u3529) in (if dtb_u_u3532 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3512) dtb_u_u3513) dtb_u_u3514) dtb_u_u3515) dtb_u_u3523) dtb_u_u3524)) dtb_u_u3529) else (let dtb_u_u3540 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3512) dtb_u_u3513) dtb_u_u3514) dtb_u_u3515) dtb_u_u3523) dtb_u_u3529) in (let dtb_u_u3548 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3514) dtb_u_u3529) in (if dtb_u_u3548 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3512) dtb_u_u3513) dtb_u_u3514) dtb_u_u3515) dtb_u_u3521) dtb_u_u3522) dtb_u_u3523) dtb_u_u3540) dtb_u_u3524)) dtb_u_u3529) else (let dtb_u_u3556 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3512) dtb_u_u3513) dtb_u_u3514) dtb_u_u3515) dtb_u_u3521) dtb_u_u3522) dtb_u_u3523) dtb_u_u3540) dtb_u_u3524) dtb_u_u3529) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3512) dtb_u_u3513) dtb_u_u3514) dtb_u_u3515) dtb_u_u3523) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3540))) (let dtb_u_u3558 = dtb_u_u3556 in (Obj.repr ((fun (dtb_u_u3559 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3558)))))) dtb_u_u3529)))))))))))
# 2218 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3560 : string) (dtb_u_u3561 : string) (dtb_u_u3562 : string) (dtb_u_u3563 : string) (dtb_u_u3569 : int) (dtb_u_u3570 : bool) (dtb_u_u3571 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3572 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3573 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3578 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3581 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3560) dtb_u_u3561) dtb_u_u3562) dtb_u_u3563) dtb_u_u3569) dtb_u_u3571) dtb_u_u3572) dtb_u_u3578) in (match dtb_u_u3581 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3582 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3560) dtb_u_u3562) dtb_u_u3563) dtb_u_u3571) dtb_u_u3573)) dtb_u_u3578))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3583) -> (let dtb_u_u3591 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3560) dtb_u_u3562) dtb_u_u3563) dtb_u_u3571) dtb_u_u3572) dtb_u_u3578) in (match dtb_u_u3591 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3592) -> (let dtb_u_u3593 = (if dtb_u_u3570 then B_dData_dList.C_List_Nil else dtb_u_u3592) in (let dtb_u_u3594 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3571)))) else 0) in (let dtb_u_u3595 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3593)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3560) dtb_u_u3562) dtb_u_u3563) dtb_u_u3571) dtb_u_u3573) dtb_u_u3583) dtb_u_u3593)) dtb_u_u3578))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3596 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3571)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3560) dtb_u_u3562) dtb_u_u3563) dtb_u_u3571) dtb_u_u3573) dtb_u_u3583)) dtb_u_u3578))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 2257 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3597 : string) (dtb_u_u3598 : string) (dtb_u_u3599 : string) (dtb_u_u3600 : string) (dtb_u_u3606 : int) (dtb_u_u3607 : bool) (dtb_u_u3608 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3609 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3610 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3615 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3618 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3597) dtb_u_u3598) dtb_u_u3599) dtb_u_u3600) dtb_u_u3606) dtb_u_u3607) dtb_u_u3608) dtb_u_u3609) dtb_u_u3610) dtb_u_u3615) in (let dtb_u_u3626 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3597) dtb_u_u3599) dtb_u_u3600) dtb_u_u3608) dtb_u_u3610) dtb_u_u3615) in (let dtb_u_u3627 = (v_joinLines dtb_u_u3610) in (let dtb_u_u3628 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3627)) else 0) in (let dtb_u_u3634 = Obj.obj ((let dtb_u_u3637 = ((((v_auditCompare "check-lib") dtb_u_u3627) (v_checkSignatureOf dtb_u_u3618)) (v_checkSignatureOf dtb_u_u3626)) in (Obj.repr ((fun (dtb_u_u3638 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3637))))) in (let dtb_u_u3639 = (dtb_u_u3634 dtb_u_u3615) in (match dtb_u_u3639 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3640) -> (let dtb_u_u3642 = (Base_dDiag.C_Check_ErrC (dtb_u_u3640)) in dtb_u_u3642)
  | Base_dDiag.C_Check_OkC (dtb_u_u3644) -> ((Obj.magic ((((((v_checkAndShadow dtb_u_u3597) dtb_u_u3598) dtb_u_u3599) dtb_u_u3600) dtb_u_u3608) (let dtb_u_u3646 = dtb_u_u3618 in (Obj.repr ((fun (dtb_u_u3647 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3646)))))) dtb_u_u3615)
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 96 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u3137 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u3145 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u3145 then (let dtb_u_u3153 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3137) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u3154 = dtb_u_u3153 in (match dtb_u_u3154 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3155) -> (match dtb_u_u3155 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3156; B_dData_dPair.f_Pair_second = dtb_u_u3157 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3159 = (Base_dDiag.C_Check_OkC (dtb_u_u3156)) in dtb_u_u3159)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3161) -> (let dtb_u_u3169 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u3170 = ((v_allNamesIn dtb_u_u3161) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3157)) in (if (if (B_dData_dBool.v_not dtb_u_u3169) then dtb_u_u3170 else false) then (let dtb_u_u3171 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3161)))) else 0) in (let dtb_u_u3173 = (Base_dDiag.C_Check_OkC (dtb_u_u3156)) in dtb_u_u3173)) else (let dtb_u_u3182 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u3137) dtb_u_u3161) _u_ueffTok) in (let dtb_u_u3183 = dtb_u_u3182 in (match dtb_u_u3183 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3184) -> (match dtb_u_u3184 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3185; B_dData_dPair.f_Pair_second = dtb_u_u3186 } -> (let dtb_u_u3188 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3156) dtb_u_u3185))) in dtb_u_u3188)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3190) -> (let dtb_u_u3192 = (Base_dDiag.C_Check_ErrC (dtb_u_u3190)) in dtb_u_u3192)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3194) -> (let dtb_u_u3196 = (Base_dDiag.C_Check_ErrC (dtb_u_u3194)) in dtb_u_u3196)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3199 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u3199)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3201) -> (let dtb_u_u3209 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3137) dtb_u_u3201) _u_ueffTok) in (let dtb_u_u3210 = dtb_u_u3209 in (match dtb_u_u3210 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3211) -> (match dtb_u_u3211 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3212; B_dData_dPair.f_Pair_second = dtb_u_u3213 } -> (let dtb_u_u3215 = (Base_dDiag.C_Check_OkC (dtb_u_u3212)) in dtb_u_u3215)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3217) -> (let dtb_u_u3219 = (Base_dDiag.C_Check_ErrC (dtb_u_u3217)) in dtb_u_u3219)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1125 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3234 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3234)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3236) -> (let dtb_u_u3244 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3244 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3245 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3247 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3247))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3249) -> (let dtb_u_u3251 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3249))) in dtb_u_u3251)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1193 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u3266 = false in dtb_u_u3266) else (match ((v_findDepPackage p) (v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3269 = false in dtb_u_u3269)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3271) -> (let dtb_u_u3272 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u3280 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u3288 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u3271) _u_ueffTok) in (let dtb_u_u3290 = (match dtb_u_u3288 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3292) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3293) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3290))))
  | _ -> failwith "DT: impossible branch"
)))
# 1211 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u3314 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u3314 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3315) -> (let dtb_u_u3317 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3315)) in dtb_u_u3317)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3326 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u3326 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u3328 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3328)))
  | _ -> failwith "DT: impossible branch"
)))
# 1231 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3344, dtb_u_u3345) -> (let dtb_u_u3353 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3344) _u_ueffTok) in (match dtb_u_u3353 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3355 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3355)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3357) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3345) ((B_dData_dList.v_append mc4) dtb_u_u3357))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u3358 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3360 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3360)) else (let dtb_u_u3363 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u3363))
  | _ -> failwith "DT: impossible branch"
))
# 1272 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1646 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3397 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3397 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u3405 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3413 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3413 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3405) entry)) _u_ueffTok) else (let dtb_u_u3421 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3405) entry) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3405))) (let dtb_u_u3423 = dtb_u_u3421 in (Obj.repr ((fun (dtb_u_u3424 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3423)))))) _u_ueffTok))))))))
# 1665 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3446 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3446 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3447 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3448) -> (let dtb_u_u3456 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3456 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3457) -> (let dtb_u_u3458 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3457) in (let dtb_u_u3459 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in (let dtb_u_u3460 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3458)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3448) dtb_u_u3458)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3461 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3448)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1707 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3483 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3491 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3492 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3498 = Obj.obj ((let dtb_u_u3501 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3483)) (v_checkSignatureOf dtb_u_u3491)) in (Obj.repr ((fun (dtb_u_u3502 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3501))))) in (let dtb_u_u3503 = (dtb_u_u3498 _u_ueffTok) in (match dtb_u_u3503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3504) -> (let dtb_u_u3506 = (Base_dDiag.C_Check_ErrC (dtb_u_u3504)) in dtb_u_u3506)
  | Base_dDiag.C_Check_OkC (dtb_u_u3508) -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) (let dtb_u_u3510 = dtb_u_u3483 in (Obj.repr ((fun (dtb_u_u3511 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3510)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))
# 2201 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3532 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3532 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3540 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3548 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3548 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3540) names)) _u_ueffTok) else (let dtb_u_u3556 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3540) names) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3540))) (let dtb_u_u3558 = dtb_u_u3556 in (Obj.repr ((fun (dtb_u_u3559 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3558)))))) _u_ueffTok))))))))
# 2218 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3581 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3581 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3582 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3583) -> (let dtb_u_u3591 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3591 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3592) -> (let dtb_u_u3593 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3592) in (let dtb_u_u3594 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in (let dtb_u_u3595 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3593)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3583) dtb_u_u3593)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3596 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3583)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2257 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3618 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3626 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3627 = (v_joinLines names) in (let dtb_u_u3628 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3627)) else 0) in (let dtb_u_u3634 = Obj.obj ((let dtb_u_u3637 = ((((v_auditCompare "check-lib") dtb_u_u3627) (v_checkSignatureOf dtb_u_u3618)) (v_checkSignatureOf dtb_u_u3626)) in (Obj.repr ((fun (dtb_u_u3638 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3637))))) in (let dtb_u_u3639 = (dtb_u_u3634 _u_ueffTok) in (match dtb_u_u3639 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3640) -> (let dtb_u_u3642 = (Base_dDiag.C_Check_ErrC (dtb_u_u3640)) in dtb_u_u3642)
  | Base_dDiag.C_Check_OkC (dtb_u_u3644) -> ((Obj.magic ((((((v_checkAndShadow nFs) nClock) nEnv) nProcess) ctx) (let dtb_u_u3646 = dtb_u_u3618 in (Obj.repr ((fun (dtb_u_u3647 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3646)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 92 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 92 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 1122 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 1122 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3666 : string) (dtb_u_u3667 : string) (dtb_u_u3668 : string) (dtb_u_u3669 : string) (dtb_u_u3675 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3683 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3666) dtb_u_u3667) dtb_u_u3668) dtb_u_u3669) dtb_u_u3675) dtb_u_u3680) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3666) dtb_u_u3667) dtb_u_u3668) dtb_u_u3669) dtb_u_u3675) dtb_u_u3683)) dtb_u_u3680))))))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3683 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3683)) _u_ueffTok)))

# 1277 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx))

# 1277 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok))

# 1361 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3694 : string) (dtb_u_u3695 : string) (dtb_u_u3696 : string) (dtb_u_u3697 : string) (dtb_u_u3703 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3708 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3711 = ((v_toolEnabled_u_udirect dtb_u_u3696) dtb_u_u3708) in (if dtb_u_u3711 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3694) dtb_u_u3695) dtb_u_u3696) dtb_u_u3697) dtb_u_u3703)) dtb_u_u3708) else (let dtb_u_u3713 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3713)))))))

# 1361 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3711 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3711 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3713 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3713))))

# 2276 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3715 : string) (dtb_u_u3716 : string) (dtb_u_u3717 : string) (dtb_u_u3718 : string) (dtb_u_u3724 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3729 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3732 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3715) dtb_u_u3716) dtb_u_u3717) dtb_u_u3718) dtb_u_u3724) dtb_u_u3729) in (let dtb_u_u3740 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3715) dtb_u_u3716) dtb_u_u3717) dtb_u_u3718) dtb_u_u3724) dtb_u_u3732) dtb_u_u3729) in (let dtb_u_u3742 = { f_SplitInputs_siClosure = dtb_u_u3732; f_SplitInputs_siDepIfaces = dtb_u_u3740 } in dtb_u_u3742)))))))

# 2276 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3732 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3740 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3732) _u_ueffTok) in (let dtb_u_u3742 = { f_SplitInputs_siClosure = dtb_u_u3732; f_SplitInputs_siDepIfaces = dtb_u_u3740 } in dtb_u_u3742))))

# 174 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3744 : string) (dtb_u_u3745 : string) (dtb_u_u3746 : string) (dtb_u_u3747 : string) (dtb_u_u3748 : string) (dtb_u_u3755 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3756 : string) (dtb_u_u3757 : bool) (dtb_u_u3758 : string) -> (Obj.repr ((fun (dtb_u_u3763 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3766 = ((((((v_splitInputsOf_u_udirect dtb_u_u3744) dtb_u_u3746) dtb_u_u3747) dtb_u_u3748) dtb_u_u3755) dtb_u_u3763) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3744) dtb_u_u3745) dtb_u_u3746) dtb_u_u3747) dtb_u_u3748) dtb_u_u3766) dtb_u_u3755) dtb_u_u3756) dtb_u_u3757) dtb_u_u3758)) dtb_u_u3763))))))

# 174 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3766 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3766) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 353 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildSplit = (fun (dtb_u_u3767 : string) (dtb_u_u3768 : string) (dtb_u_u3769 : string) (dtb_u_u3770 : string) (dtb_u_u3771 : string) (dtb_u_u3778 : string) (dtb_u_u3779 : string) -> (Obj.repr ((fun (dtb_u_u3784 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3787 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u3767) dtb_u_u3770) dtb_u_u3778) dtb_u_u3784) in (match dtb_u_u3787 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3788) -> (let dtb_u_u3790 = (Base_dDiag.C_Check_ErrC (dtb_u_u3788)) in dtb_u_u3790)
  | Base_dDiag.C_Check_OkC (dtb_u_u3792) -> (let dtb_u_u3800 = ((((((((((v_compileToDir_u_udirect dtb_u_u3767) dtb_u_u3768) dtb_u_u3769) dtb_u_u3770) dtb_u_u3771) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u3792)) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3792)) true) dtb_u_u3779) dtb_u_u3784) in (let dtb_u_u3802 = (match dtb_u_u3800 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3804) -> (Base_dDiag.C_Check_ErrC (dtb_u_u3804))
  | Base_dDiag.C_Check_OkC (dtb_u_u3805) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u3805)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3802))
  | _ -> failwith "DT: impossible branch"
))))))

# 353 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u3787 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u3787 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3788) -> (let dtb_u_u3790 = (Base_dDiag.C_Check_ErrC (dtb_u_u3788)) in dtb_u_u3790)
  | Base_dDiag.C_Check_OkC (dtb_u_u3792) -> (let dtb_u_u3800 = ((((((((((v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u3792)) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3792)) true) outDir) _u_ueffTok) in (let dtb_u_u3802 = (match dtb_u_u3800 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3804) -> (Base_dDiag.C_Check_ErrC (dtb_u_u3804))
  | Base_dDiag.C_Check_OkC (dtb_u_u3805) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u3805)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3802))
  | _ -> failwith "DT: impossible branch"
)))

# 1392 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__643; f_ToolContext_tcDepHashes = dtb__644; f_ToolContext_tcNeeded = dtb__645; f_ToolContext_tcOwnNames = dtb__646; f_ToolContext_tcStats = dtb__647 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 1393 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__648; f_ToolContext_tcDepHashes = dtb__649; f_ToolContext_tcNeeded = dtb__650; f_ToolContext_tcOwnNames = dtb__651; f_ToolContext_tcStats = dtb__652 } -> dtb__649
  | _ -> failwith "DT: impossible branch"
))

# 1394 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__653; f_ToolContext_tcDepHashes = dtb__654; f_ToolContext_tcNeeded = dtb__655; f_ToolContext_tcOwnNames = dtb__656; f_ToolContext_tcStats = dtb__657 } -> dtb__655
  | _ -> failwith "DT: impossible branch"
))

# 1397 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__658; f_ToolContext_tcDepHashes = dtb__659; f_ToolContext_tcNeeded = dtb__660; f_ToolContext_tcOwnNames = dtb__661; f_ToolContext_tcStats = dtb__662 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__663; f_ToolContext_tcDepHashes = dtb__664; f_ToolContext_tcNeeded = dtb__665; f_ToolContext_tcOwnNames = dtb__666; f_ToolContext_tcStats = dtb__667 } -> dtb__667
  | _ -> failwith "DT: impossible branch"
))

# 2272 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__668; f_SplitInputs_siDepIfaces = dtb__669 } -> dtb__668
  | _ -> failwith "DT: impossible branch"
))

# 2273 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__670; f_SplitInputs_siDepIfaces = dtb__671 } -> dtb__671
  | _ -> failwith "DT: impossible branch"
))
